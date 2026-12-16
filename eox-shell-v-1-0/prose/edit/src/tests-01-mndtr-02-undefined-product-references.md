### Undefined Product References

For each reference to a product within the document, it MUST be tested that the product is defined in the document.
A relationship with a document URL refers to a product of another document and MUST be skipped.
It MUST be tested as well that no note uses group IDs, as an OpenEoX Shell document has no product groups.

The relevant paths for this test are:

```
  /document/notes[]/group_ids
  /document/notes[]/product_ids[]
  /products[]/relationships[]/product_reference
  /statements[]/notes[]/group_ids
  /statements[]/notes[]/product_ids[]
  /statements[]/product_ids[]
```

*Example 1 (which fails the test):*

```
  "products": [
    {
      // ...
      "product_id": "A",
      // ...
    }
  ],
  "statements": [
    {
      // ...
      "product_ids": [
        "A",
        "B"
      ]
    }
  ]
```

> The statement refers to the product ID `B`, which the document does not define.
