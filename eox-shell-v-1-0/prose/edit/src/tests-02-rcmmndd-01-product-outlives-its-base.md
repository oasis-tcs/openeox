### Product Outlives its Base

For each relationship of the category `based_on` to a product of the document, where both products are referenced by
a statement, it MUST be tested that the end of security support and the end of life of the source are not later than
those of the target.
As the timestamps might use different timezones, the sorting MUST take timezones into account.
A comparison with the value `tba` on either side MUST be skipped.

The relevant paths for this test are:

```
  /statements[]/core/end_of_life
  /statements[]/core/end_of_security_support
```

*Example 1 (which fails the test):*

```
  "products": [
    {
      // ...
      "product_id": "BASE",
      // ...
    },
    {
      // ...
      "product_id": "APP",
      "relationships": [
        {
          "category": "based_on",
          "product_reference": "BASE"
        }
      ],
      // ...
    }
  ],
  "statements": [
    {
      "core": {
        // ...
        "end_of_life": "2030-12-31T23:59:59Z",
        // ...
      },
      "product_ids": [
        "BASE"
      ]
    },
    {
      "core": {
        // ...
        "end_of_life": "2031-12-31T23:59:59Z",
        // ...
      },
      "product_ids": [
        "APP"
      ]
    }
  ]
```

> The product `APP` reaches its end of life a year after the product `BASE` it is based on.
