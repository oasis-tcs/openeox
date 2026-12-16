### Relationship Type

Relationship (`relationship_t`) of value type `object` contains a relationship from the product that holds it (the source)
to another product (the target).
The properties `category` and `product_reference` are mandatory, the property `document_url` is optional.

```
    "properties": {
      "category": {
        // ...
      },
      "document_url": {
        // ...
      },
      "product_reference": {
        // ...
      }
    },
```

#### Relationship Property - Category

Relationship category (`category`) of value type `string` and `enum` defines the category of the relationship from the source to the target.
Valid values are:

```
  based_on
  default_component_of
  external_component_of
  installed_on
  installed_with
  optional_component_of
```

The value `based_on` indicates that the source is built on the target and therefore depends on the life cycle of the target.
An OpenEoX Shell Producer SHOULD NOT state a life cycle for the source that ends later than the life cycle of the target
(see [sec](#product-outlives-its-base)).

The other values have the semantics of the relationship categories of a product path in [cite](#CSAF-v2.1):

```
  /product_tree/product_paths[]/subpaths[]/category
```

with the source in the role of the previous product and the target in the role of the next product.

*Example 1:*

```
  "relationships": [
    {
      "category": "installed_on",
      "product_reference": "DOCK-D1"
    }
  ]
```

> The firmware holding this relationship is installed on the hardware with the product ID `DOCK-D1`.

#### Relationship Property - Document URL

Document URL (`document_url`) of value type `string` with format `uri` contains the URL of the OpenEoX Shell document that holds the target.
Without it, the target is a product of the current document.

An OpenEoX Shell Consumer MAY retrieve the referenced document.
An OpenEoX Shell Consumer MUST NOT treat a failed retrieval as an indication that the current document is invalid.

#### Relationship Property - Product Reference

Product reference (`product_reference`) of value type `product_id_t` holds the product ID of the target:
in the document given by `document_url`, or else in the current document.
