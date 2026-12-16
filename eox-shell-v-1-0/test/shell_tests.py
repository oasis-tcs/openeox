#! /usr/bin/env python3
"""Run the proposed tests of OpenEoX Shell on documents that are valid against the Shell schema.

These are the tests the schema cannot express: references between the parts of a document, and the lifecycle
dates of related products. The tests of OpenEoX Core apply to each `core` object as well; they are not repeated here.

Usage:
    python3 shell_tests.py DOCUMENT.json [DOCUMENT.json ...]   # report what each document fails
    python3 shell_tests.py --testcases validator/data/testcases.json   # check the test documents against their expectations

A document that fails a mandatory test is invalid (exit code 1); recommended tests report warnings, informative
tests information (exit code 0 for both). Only the standard library is used.
"""

from __future__ import annotations

import argparse
import datetime as dt
import json
import pathlib
import sys
from collections.abc import Callable, Iterator
from typing import Any

Finding = tuple[str, str]  # (test id, message)
TESTS: dict[str, tuple[str, str, Callable[[dict[str, Any]], Iterator[str]]]] = {}  # id -> (group, title, test)


def test(test_id: str, group: str, title: str) -> Callable[[Callable[[dict[str, Any]], Iterator[str]]], Callable[[dict[str, Any]], Iterator[str]]]:
    def register(fn: Callable[[dict[str, Any]], Iterator[str]]) -> Callable[[dict[str, Any]], Iterator[str]]:
        TESTS[test_id] = (group, title, fn)
        return fn

    return register


def when(value: Any) -> dt.datetime | None:
    """The point in time of an EoX timestamp, or None for 'tba' (and anything that is not a timestamp)."""
    if not isinstance(value, str) or value == 'tba':
        return None
    try:
        return dt.datetime.fromisoformat(value.replace('z', 'Z'))
    except ValueError:
        return None


def products(doc: dict[str, Any]) -> dict[str, dict[str, Any]]:
    return {p['product_id']: p for p in doc.get('products', [])}


def statement_of(doc: dict[str, Any]) -> dict[str, dict[str, Any]]:
    """{product_id: the (first) statement that names it}."""
    out: dict[str, dict[str, Any]] = {}
    for statement in doc.get('statements', []):
        for pid in statement.get('product_ids', []):
            out.setdefault(pid, statement)
    return out


def local_relationships(doc: dict[str, Any]) -> Iterator[tuple[str, str, str]]:
    """(product_id, category, referenced product_id) of every relationship within this document."""
    for product in doc.get('products', []):
        for rel in product.get('relationships', []):
            if 'document_url' not in rel:
                yield product['product_id'], rel['category'], rel['product_reference']


def notes(doc: dict[str, Any]) -> Iterator[tuple[str, dict[str, Any]]]:
    yield from ((f'/document/notes/{i}', n) for i, n in enumerate(doc.get('document', {}).get('notes', [])))
    for si, statement in enumerate(doc.get('statements', [])):
        yield from ((f'/statements/{si}/notes/{i}', n) for i, n in enumerate(statement.get('notes', [])))


@test('7.1.1', 'mandatory', 'Unique Product IDs')
def unique_product_ids(doc: dict[str, Any]) -> Iterator[str]:
    seen: set[str] = set()
    for i, product in enumerate(doc.get('products', [])):
        if product['product_id'] in seen:
            yield f'/products/{i}/product_id: {product["product_id"]!r} is defined more than once'
        seen.add(product['product_id'])


@test('7.1.2', 'mandatory', 'Undefined Product References')
def undefined_references(doc: dict[str, Any]) -> Iterator[str]:
    known = products(doc)
    for si, statement in enumerate(doc.get('statements', [])):
        for pi, pid in enumerate(statement.get('product_ids', [])):
            if pid not in known:
                yield f'/statements/{si}/product_ids/{pi}: {pid!r} is not a product of this document'
    for i, product in enumerate(doc.get('products', [])):
        for ri, rel in enumerate(product.get('relationships', [])):
            if 'document_url' not in rel and rel['product_reference'] not in known:
                yield f'/products/{i}/relationships/{ri}/product_reference: {rel["product_reference"]!r} is not a product of this document'
    for path, note in notes(doc):
        for pi, pid in enumerate(note.get('product_ids', [])):
            if pid not in known:
                yield f'{path}/product_ids/{pi}: {pid!r} is not a product of this document'
        if note.get('group_ids'):
            yield f'{path}/group_ids: a Shell document has no product groups'


@test('7.1.3', 'mandatory', 'Multiple Statements for a Product')
def multiple_statements(doc: dict[str, Any]) -> Iterator[str]:
    first: dict[str, int] = {}
    for si, statement in enumerate(doc.get('statements', [])):
        for pi, pid in enumerate(statement.get('product_ids', [])):
            if pid in first and first[pid] != si:
                yield f'/statements/{si}/product_ids/{pi}: {pid!r} already has the lifecycle of /statements/{first[pid]}'
            first.setdefault(pid, si)


@test('7.1.4', 'mandatory', 'Circular Relationships')
def circular_relationships(doc: dict[str, Any]) -> Iterator[str]:
    edges: dict[str, set[str]] = {}
    for source, _, target in local_relationships(doc):
        edges.setdefault(source, set()).add(target)

    def reaches(start: str, goal: str) -> bool:
        stack, seen = [start], set()
        while stack:
            node = stack.pop()
            if node == goal:
                return True
            if node not in seen:
                seen.add(node)
                stack.extend(edges.get(node, ()))
        return False

    for i, product in enumerate(doc.get('products', [])):
        pid = product['product_id']
        if any(reaches(target, pid) for target in edges.get(pid, ())):
            yield f'/products/{i}: {pid!r} is related to itself through its relationships'


def version_key(number: str) -> tuple[int, ...]:
    core = number.split('-')[0].split('+')[0]
    return tuple(int(part) for part in core.split('.') if part.isdigit())


@test('7.1.5', 'mandatory', 'Inconsistent Tracking')
def inconsistent_tracking(doc: dict[str, Any]) -> Iterator[str]:
    tracking = doc.get('document', {}).get('tracking', {})
    initial, current = when(tracking.get('initial_release_date')), when(tracking.get('current_release_date'))
    if initial and current and current < initial:
        yield '/document/tracking/current_release_date: earlier than the initial_release_date'
    history = tracking.get('revision_history', [])
    if history:
        latest = max(history, key=lambda r: version_key(r['number']))
        if version_key(latest['number']) != version_key(tracking.get('version', '')):
            yield f'/document/tracking/version: {tracking.get("version")!r}, but the latest revision is {latest["number"]!r}'


@test('7.2.1', 'recommended', 'Product Outlives its Base')
def outlives_base(doc: dict[str, Any]) -> Iterator[str]:
    lifecycle = statement_of(doc)
    for source, category, target in local_relationships(doc):
        if category != 'based_on' or source not in lifecycle or target not in lifecycle:
            continue
        for field in ('end_of_security_support', 'end_of_life'):
            mine, base = when(lifecycle[source]['core'].get(field)), when(lifecycle[target]['core'].get(field))
            if mine and base and mine > base:
                yield f'{source!r}: its {field} is later than that of {target!r}, which it is based on'


@test('7.2.2', 'recommended', 'Product without Life Cycle')
def without_lifecycle(doc: dict[str, Any]) -> Iterator[str]:
    covered = set(statement_of(doc)) | {target for _, _, target in local_relationships(doc)}
    for i, product in enumerate(doc.get('products', [])):
        if product['product_id'] not in covered:
            yield f'/products/{i}: {product["product_id"]!r} is in no statement and no relationship refers to it'


@test('7.2.3', 'recommended', 'Statement Updated after the Document')
def updated_after_document(doc: dict[str, Any]) -> Iterator[str]:
    current = when(doc.get('document', {}).get('tracking', {}).get('current_release_date'))
    for si, statement in enumerate(doc.get('statements', [])):
        updated = when(statement['core'].get('last_updated'))
        if current and updated and updated > current:
            yield f'/statements/{si}/core/last_updated: later than the current_release_date of the document'


@test('7.3.1', 'informative', 'Component without Security Support')
def component_without_security_support(doc: dict[str, Any]) -> Iterator[str]:
    lifecycle = statement_of(doc)
    for source, category, target in local_relationships(doc):
        if category != 'default_component_of' or source not in lifecycle or target not in lifecycle:
            continue
        part, whole = when(lifecycle[source]['core'].get('end_of_security_support')), when(lifecycle[target]['core'].get('end_of_security_support'))
        if part and whole and part < whole:
            yield f'{source!r}: its security support ends before that of {target!r}, which it is a component of'


@test('7.3.2', 'informative', 'End-of-Life Reached')
def end_of_life_reached(doc: dict[str, Any]) -> Iterator[str]:
    current = when(doc.get('document', {}).get('tracking', {}).get('current_release_date'))
    for si, statement in enumerate(doc.get('statements', [])):
        eol = when(statement['core'].get('end_of_life'))
        if current and eol and eol <= current:
            yield f'/statements/{si}/core/end_of_life: reached by the current_release_date of the document'


def run(doc: dict[str, Any]) -> list[Finding]:
    return [(test_id, message) for test_id, (_, _, fn) in TESTS.items() for message in fn(doc)]


def report(paths: list[pathlib.Path]) -> int:
    invalid = False
    for path in paths:
        for test_id, message in run(json.loads(path.read_text(encoding='utf-8'))):
            group, title, _ = TESTS[test_id]
            invalid |= group == 'mandatory'
            print(f'{path}: {test_id} {title} ({group}): {message}')
    return 1 if invalid else 0


def check_testcases(testcases: pathlib.Path) -> int:
    """Each failure document fails its test, each valid document passes it."""
    failed = False
    for case in json.loads(testcases.read_text(encoding='utf-8'))['tests']:
        for expected, entries in ((True, case.get('failures', [])), (False, case.get('valid', []))):
            for entry in entries:
                path = testcases.parent / entry['name']
                hit = any(test_id == case['id'] for test_id, _ in run(json.loads(path.read_text(encoding='utf-8'))))
                ok = hit == expected
                failed |= not ok
                print(f'Testing file {path} against test {case["id"]} ... {"SUCCESS" if ok else "FAILED"}')
    return 1 if failed else 0


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=(__doc__ or '').splitlines()[0])
    parser.add_argument('documents', nargs='*', type=pathlib.Path, help='Shell documents to test')
    parser.add_argument('--testcases', type=pathlib.Path, help='a testcases.json: check its documents against their expectations')
    args = parser.parse_args(argv)
    if args.testcases:
        return check_testcases(args.testcases)
    if not args.documents:
        parser.print_help()
        return 0
    return report(args.documents)


if __name__ == '__main__':
    sys.exit(main())
