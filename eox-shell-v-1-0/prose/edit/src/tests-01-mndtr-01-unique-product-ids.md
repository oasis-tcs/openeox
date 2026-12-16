### Unique Product IDs

It MUST be tested that each product ID is defined only once in the document.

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
      "product_id": "A",
      // ...
    }
  ]
```

> The product ID `A` is defined twice.
