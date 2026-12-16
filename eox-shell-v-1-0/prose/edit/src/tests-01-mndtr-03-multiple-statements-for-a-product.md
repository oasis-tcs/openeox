### Multiple Statements for a Product

It MUST be tested that each product is referenced by at most one statement.

The relevant path for this test is:

```
  /statements[]/product_ids[]
```

*Example 1 (which fails the test):*

```
  "statements": [
    {
      // ...
      "product_ids": [
        "A",
        "B"
      ]
    },
    {
      // ...
      "product_ids": [
        "B"
      ]
    }
  ]
```

> The product `B` is referenced by two statements, so the document states two life cycles for it.
