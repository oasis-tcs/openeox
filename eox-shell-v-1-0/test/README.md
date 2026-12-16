# Tests of EoX-SHELL v1.0

- `validator.py` (as in OpenEoX Core) validates a document against a schema; `validator/run_tests.sh <group>`
  validates the test documents of a group (`mandatory`, `recommended`, `informative`) or the `examples` against the
  Shell schema with the schemas it references.
- `shell_tests.py` runs the proposed tests that the schema cannot express on any Shell document (standard library
  only): `python3 shell_tests.py my-document.json`. With `--testcases validator/data/testcases.json` it checks that
  every failure document fails its test and every valid document passes it.

| Test | Group | A document fails it when |
|---|---|---|
| 7.1.1 Unique product IDs | mandatory | a `product_id` is defined more than once |
| 7.1.2 Undefined product references | mandatory | a statement, note or relationship refers to a product the document does not define, or a note uses `group_ids` |
| 7.1.3 Multiple statements for a product | mandatory | a product is in more than one statement |
| 7.1.4 Circular relationships | mandatory | a product is related to itself through its relationships |
| 7.1.5 Inconsistent tracking | mandatory | the version is not the latest revision, or the current release date precedes the initial one |
| 7.2.1 Product outlives its base | recommended | a product ends security support or life later than the product it is `based_on` |
| 7.2.2 Product without lifecycle | recommended | a product is in no statement and no relationship refers to it |
| 7.2.3 Statement updated after the document | recommended | a `last_updated` is later than the current release date |
| 7.3.1 Component without security support | informative | a component ends security support before the product it is a component of |
| 7.3.2 End-of-Life reached | informative | an end of life is reached by the current release date |

The tests of OpenEoX Core apply to every `core` object as well. The section numbers assume the outline of OpenEoX Core.
