#! /usr/bin/env python
"""Given a target date, bump the version in all relevant places for the next editor revision.

The places are the footer of the typst layout (the publication date and the copyright year) and the frontmatter
(the date heading, the date line of the citation format, and the copyright year).
Without --commit only the diffs are shown.
"""

import datetime as dti
import difflib
import os
import pathlib
import re
import sys
from collections.abc import Callable

ENCODING = 'utf-8'
NL = '\n'

MONTHS_EN = (
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
)

TYP_LAYOUT = pathlib.Path('etc/openeox.typ')
SRC_FRONTMATTER = pathlib.Path('src/frontmatter.md')

USAGE = f'usage: {pathlib.Path(__file__).name} [--commit] [--debug] "DD Month YYYY"'

DATE = r'\d{2} (?:' + '|'.join(MONTHS_EN) + r') \d{4}'
YEAR = r'\d{4}'


class Publication:
    """The publication date in the forms the targets use."""

    def __init__(self, day: int, month: int, year: int) -> None:
        self.date = f'{day:02d} {MONTHS_EN[month - 1]} {year}'
        self.year = str(year)


# A rule matches a whole line; its two groups keep the text around the value, the callable makes the new value.
Rule = tuple[re.Pattern[str], Callable[[Publication], str]]


def rules() -> dict[pathlib.Path, list[Rule]]:
    """The lines to bump per target file."""

    def line(prefix: str, value: str, postfix: str) -> re.Pattern[str]:
        return re.compile('^(' + re.escape(prefix) + ')' + value + '(' + re.escape(postfix) + ')$')

    def date(pub: Publication) -> str:
        return pub.date

    def year(pub: Publication) -> str:
        return pub.year

    return {
        TYP_LAYOUT: [
            (line('    text(size: 8pt)[Copyright © OASIS Open ', YEAR, '. All Rights Reserved.],'), year),
            (line('    text(size: 8pt)[', DATE, ' — Page #counter(page).display()'), date),
        ],
        SRC_FRONTMATTER: [
            (line('## ', DATE, ''), date),
            (line('', DATE, '.'), date),
            (line('Copyright &copy; OASIS Open ', YEAR, '. All Rights Reserved.'), year),
        ],
    }


def parse_date(text: str) -> Publication:
    """Parse DD Month YYYY (two-digit day, English month name) into a publication; raise ValueError if invalid."""
    if not re.fullmatch(r'\d{2} [A-Za-z]+ \d{4}', text):
        raise ValueError(f'date-spec ({text}) must be of the form DD Month YYYY, as in 09 November 2026')
    day_str, month_name, year_str = text.split(' ')
    if month_name.title() not in MONTHS_EN:
        raise ValueError(f'English month part must be in ({", ".join(MONTHS_EN)})')
    month = MONTHS_EN.index(month_name.title()) + 1
    day, year = int(day_str), int(year_str)
    this_year = dti.datetime.now(dti.UTC).year
    if year < this_year - 1:
        raise ValueError(f'Year part must be an integral number >= {this_year - 1}')
    dti.date(year, month, day)  # raises ValueError for a day outside the month
    return Publication(day, month, year)


def bump(lines: list[str], target_rules: list[Rule], pub: Publication, debug: bool = False) -> list[str]:
    """The lines with every value the rules match replaced by its bumped form."""
    bumped = []
    for text in lines:
        for pattern, value in target_rules:
            if match := pattern.match(text):
                new = match.group(1) + value(pub) + match.group(2)
                if debug:
                    print(f'DEBUG: {text!r} -> {new!r}')
                text = new
                break
        bumped.append(text)
    return bumped


def main(argv: list[str]) -> int:
    """Show the diffs of the bump for the date given, and write them with --commit."""
    flags = {arg.lower() for arg in argv if arg.startswith('--')}
    args = [arg for arg in argv if not arg.startswith('--')]
    if not argv:
        print(USAGE)
        return 0
    if flags - {'--commit', '--debug'} or len(args) != 1:
        print(USAGE)
        return 2
    commit = '--commit' in flags
    debug = '--debug' in flags or bool(os.getenv('BUMP_DEBUG', ''))
    try:
        pub = parse_date(args[0].strip())
    except ValueError as err:
        print(USAGE)
        print(f'ERROR: {err}')
        return 2

    print('INFO: Commit mode - the files will be bumped.' if commit else 'INFO: Dry-run only - no files changed.')
    any_changes = False
    for target, target_rules in rules().items():
        lines = target.read_text(encoding=ENCODING).split(NL)
        bumped = bump(lines, target_rules, pub, debug)
        if bumped == lines:
            print(f'INFO: No changes to {target}')
            continue
        any_changes = True
        print(f'\n# - - - 8< - -(( {target} )) - - - - - - - - - - - - - - - - - - >\n')
        sys.stdout.writelines(
            difflib.unified_diff(
                [text + NL for text in lines],
                [text + NL for text in bumped],
                fromfile=f'{target}(old)',
                tofile=f'{target}(new)',
            )
        )
        if commit:
            target.write_text(NL.join(bumped), encoding=ENCODING)

    print()
    if any_changes:
        print('INFO: Bumped - OK' if commit else 'INFO: Dry-Bumped - OK')
    else:
        print('INFO: No changes - nothing to commit - OK')
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
