### Product without Life Cycle

It MUST be tested that each product is referenced by a statement or is the target of a relationship within the document.

The relevant path for this test is:

```
  /products[]/product_id
```

*Example 1 (which fails the test):*

```
  "products": [
    {
      // ...
      "product_id": "A",
      // ...
    },
    {
      // ...
      "product_id": "B",
      // ...
    }
  ],
  "statements": [
    {
      // ...
      "product_ids": [
        "A"
      ]
    }
  ]
```

> The product `B` has no life cycle in the document and no other product relates to it.
