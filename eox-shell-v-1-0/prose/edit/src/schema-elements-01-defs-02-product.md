### Product Type

Product (`product_t`) of value type `object` contains the information to identify a product and how it relates to other products.
The properties `category`, `name`, `product_id`, `product_identification_helper`, and `vendor` are mandatory.
The properties `relationships` and `version` are optional.

```
    "properties": {
      "category": {
        // ...
      },
      "name": {
        // ...
      },
      "product_id": {
        // ...
      },
      "product_identification_helper": {
        // ...
      },
      "relationships": {
        // ...
      },
      "vendor": {
        // ...
      },
      "version": {
        // ...
      }
    },
```

#### Product Property - Category

Product category (`category`) of value type `string` and `enum` states whether the product is hardware or software.
Valid values are:

```
  hardware
  software
```

> A product delivered as hardware with software is represented as two products: the software relates to the hardware
> with the relationship category `installed_on` (see [sec](#relationship-type)).

#### Product Property - Name

Product name (`name`) of value type `string` with at least one character contains the name of the product without its version.

*Examples 1:*

```
  Example Platform
  Example Docking Station D1
```

#### Product Property - Product ID

Product ID (`product_id`) of value type `product_id_t` holds the reference token of the product.

#### Product Property - Product Identification Helper

Product identification helper (`product_identification_helper`) of value type `object` contains at least one identifier
that lets a consumer match the product against an inventory.
It reuses the CSAF definition:

```
  /$defs/full_product_name_t/properties/product_identification_helper
```

and requires at least one of its properties: `cpe`, `hashes`, `model_numbers`, `purls`, `sbom_urls`, `serial_numbers`,
`skus`, or `x_generic_uris`.

An OpenEoX Shell Producer SHOULD provide the most specific identifiers available for the product.

> Identifiers such as CPE [cite](#CPE-2.3) and PURL [cite](#PURL) let a consumer map a component found in an inventory or a bill of materials to the
> product and thus to its life cycle.

*Example 1:*

```
  "product_identification_helper": {
    "cpe": "cpe:2.3:a:example:example_platform:4.14:*:*:*:*:*:*:*",
    "purls": [
      "pkg:generic/example/platform@4.14"
    ]
  }
```

#### Product Property - Relationships

List of relationships (`relationships`) of value type `array` with at least one unique item of type `relationship_t`
contains the relationships from this product to other products (see [sec](#relationship-type)).

#### Product Property - Vendor

Vendor name (`vendor`) of value type `string` with at least one character contains the name of the vendor or service provider of the product.

> The vendor of a product can differ from the publisher of the document (see [sec](#document-property)),
> for example when a service provider publishes life cycle information on behalf of vendors.

#### Product Property - Version

Product version (`version`) of value type `string` with at least one character contains the version or release of the product.

A product without version is the product as such, in all its versions.
A statement for it states the life cycle of the product as such, for example an end of sales that does not depend on the version.
Statements for versions of the same product state the life cycle of these versions.

*Examples 1:*

```
  4.14
  A07
```
