### Component without Security Support

For each relationship of the category `default_component_of` to a product of the document, where both products are
referenced by a statement, it MUST be tested that the end of security support of the source is not earlier than that of the target.
As the timestamps might use different timezones, the sorting MUST take timezones into account.
A comparison with the value `tba` on either side MUST be skipped.

The relevant path for this test is:

```
  /statements[]/core/end_of_security_support
```

*Example 1 (which fails the test):*

```
  "products": [
    {
      "category": "hardware",
      // ...
      "product_id": "BOX",
      // ...
    },
    {
      "category": "hardware",
      // ...
      "product_id": "PART",
      "relationships": [
        {
          "category": "default_component_of",
          "product_reference": "BOX"
        }
      ],
      // ...
    }
  ],
  "statements": [
    {
      "core": {
        // ...
        "end_of_security_support": "2030-06-30T23:59:59Z",
        // ...
      },
      "product_ids": [
        "BOX"
      ]
    },
    {
      "core": {
        // ...
        "end_of_security_support": "2028-06-30T23:59:59Z",
        // ...
      },
      "product_ids": [
        "PART"
      ]
    }
  ]
```

> The part `PART` of the product `BOX` loses its security support two years before the product does.
