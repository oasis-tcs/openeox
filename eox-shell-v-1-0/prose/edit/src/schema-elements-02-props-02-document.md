### Document Property

Document level meta-data (`document`) of value type `object` captures who states the life cycle information, which
revision of it the document is, and where the policies behind it are found.
The properties `publisher`, `title`, and `tracking` are mandatory.
The properties `lang`, `notes`, and `references` are optional.

```
    "document": {
      "lang": {
        // ...
      },
      "notes": {
        // ...
      },
      "publisher": {
        // ...
      },
      "references": {
        // ...
      },
      "title": {
        // ...
      },
      "tracking": {
        // ...
      }
    },
```

#### Document Property - Language

Document language (`lang`) of value type `string` identifies the language used by the document.
The property reuses the CSAF definition:

```
  /$defs/lang_t
```

#### Document Property - Notes

Document notes (`notes`) of value type `array` contain notes about the document as a whole, for example a summary of
the support policy or a legal disclaimer.
The property reuses the CSAF definition:

```
  /$defs/notes_t
```

The requirements for the product IDs and group IDs of a note given in [sec](#statement-property---notes) apply.

#### Document Property - Publisher

Publisher (`publisher`) of value type `object` provides information about the publisher of the document:
its category, name, and namespace, and optionally its contact details and issuing authority.
The property reuses the CSAF definition:

```
  /properties/document/properties/publisher
```

*Example 1:*

```
  "publisher": {
    "category": "vendor",
    "name": "Example Company",
    "namespace": "https://example.com"
  }
```

#### Document Property - References

Document references (`references`) of value type `array` contain references to further information, for example the
life cycle policy the document is based on.
The property reuses the CSAF definition:

```
  /$defs/references_t
```

#### Document Property - Title

Title of this document (`title`) of value type `string` with at least one character SHOULD be a canonical name for the
document, and sufficiently unique to distinguish it from similar documents.

*Example 1:*

```
  Lifecycle of Example Platform 4
```

#### Document Property - Tracking

Tracking (`tracking`) of value type `object` contains the information needed to track the document: its ID, version,
status, initial and current release date, and revision history.
The property reuses the CSAF definition:

```
  /properties/document/properties/tracking
```

The ID of the tracking together with the namespace of the publisher identifies the document.
Whenever an OpenEoX Shell Producer publishes a changed document, it MUST increase the version and add an item for that
version to the revision history.
The version MUST equal the latest version in the revision history, and the current release date MUST NOT be earlier
than the initial release date (see [sec](#inconsistent-tracking)).

> The tracking lets a consumer tell which revision of the life cycle information it holds, and which document a newer
> revision replaces.
