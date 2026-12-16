### Circular Relationships

It MUST be tested that no product is related to itself, directly or through the relationships of other products of the document.
Relationships with a document URL MUST be skipped.

The relevant path for this test is:

```
  /products[]/relationships[]/product_reference
```

*Example 1 (which fails the test):*

```
  "products": [
    {
      // ...
      "product_id": "A",
      "relationships": [
        {
          "category": "based_on",
          "product_reference": "B"
        }
      ],
      // ...
    },
    {
      // ...
      "product_id": "B",
      "relationships": [
        {
          "category": "installed_on",
          "product_reference": "A"
        }
      ],
      // ...
    }
  ]
```

> The product `A` is based on `B`, which is installed on `A`.
