### Statements Property

List of statements (`statements`) of value type `array` with at least one item of type `statement_t` contains the
statements of the document (see [sec](#statement-type)).

*Example 1:*

```
  "statements": [
    {
      "core": {
        "$schema": "https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/core.json",
        "end_of_life": "2028-01-31T23:59:59Z",
        "end_of_security_support": "2027-07-31T23:59:59Z",
        "general_availability": "2026-06-15T00:00:00Z",
        "last_updated": "2026-06-15T00:00:00Z"
      },
      "product_ids": [
        "PLATFORM-4.15"
      ]
    }
  ]
```
