### Statement Type

Statement (`statement_t`) of value type `object` contains the life cycle information of the referenced products.
The properties `core` and `product_ids` are mandatory, the properties `notes` and `references` are optional.

```
    "properties": {
      "core": {
        // ...
      },
      "notes": {
        // ...
      },
      "product_ids": {
        // ...
      },
      "references": {
        // ...
      }
    },
```

#### Statement Property - Core

Core (`core`) of value type `object` contains the life cycle information of the referenced products as OpenEoX Core information.
It MUST be valid against the OpenEoX Core schema [cite](#OpenEoX-Core-v1.0):

```
  https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/core.json
```

The semantics of its properties, including the value `tba`, are defined in [cite](#OpenEoX-Core-v1.0).

#### Statement Property - Notes

Notes (`notes`) of value type `array` contain notes about the life cycle of the referenced products, for example the
support phases a product passes through before its end of security support.
The property reuses the CSAF definition:

```
  /$defs/notes_t
```

The product IDs of a note (`product_ids`) MUST refer to products of the current document (see [sec](#undefined-product-references)).
A note MUST NOT use group IDs (`group_ids`), as an OpenEoX Shell document has no product groups.

#### Statement Property - Product IDs

List of product IDs (`product_ids`) of value type `array` with at least one unique item of type `product_id_t`
specifies the products the life cycle information applies to.
Each product ID MUST refer to a product of the current document (see [sec](#undefined-product-references)).
A product MUST NOT be referenced by more than one statement (see [sec](#multiple-statements-for-a-product)).

> One statement for several products states that they share their life cycle, for example several versions of a
> product, or hardware and the firmware installed on it.

#### Statement Property - References

References (`references`) of value type `array` contain references to further information on the life cycle of the
referenced products, for example a product specific support policy.
The property reuses the CSAF definition:

```
  /$defs/references_t
```
