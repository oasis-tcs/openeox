### Product ID Type

Product ID (`product_id_t`) of value type `string` with at least one character is a reference token for a product.
It identifies a product within the document, so that statements, notes, and relationships can refer to it.
The type reuses the CSAF definition:

```
  /$defs/product_id_t
```

There is no predefined or required format for a product ID as long as it uniquely identifies a product in the context
of the current document (see [sec](#unique-product-ids)).

*Examples 1:*

```
  OS-9
  PLATFORM-4.14
  DOCK-D1-FW-A07
```
