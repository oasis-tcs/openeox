# Schema Elements

The OpenEoX Shell schema describes how to represent OpenEoX Shell information as a JSON document.

The OpenEoX Shell schema Version 1.0 builds on the JSON Schema draft 2020-12 rules extended by the format validation
enforcement (see [sec](#format-validation)), as defined by the meta schema of OpenEoX Core:

```
  "$schema": "https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/meta.json",
```

The schema identifier is:

```
  "$id": "https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/shell.json",
```

The schema references the OpenEoX Core schema [cite](#OpenEoX-Core-v1.0) for the life cycle information of a statement:

```
  https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/core.json
```

The schema reuses definitions of the CSAF 2.1 JSON schema [cite](#CSAF-v2.1) instead of defining them anew:

```
  https://docs.oasis-open.org/csaf/csaf/v2.1/schema/csaf.json
```

A reused definition has the syntax and semantics given for it in [cite](#CSAF-v2.1).
Each subsection that documents a reused definition names its JSON path in the CSAF schema.
Requirements of [cite](#CSAF-v2.1) that relate a reused definition to other parts of a CSAF document, for example
to the product tree or to the vulnerabilities, do not apply.
This document states the corresponding requirements for OpenEoX Shell where they are needed.

The further documentation of the schema is organized via Definitions and Properties.

- Definitions provide types that extend the JSON schema model
- Properties use these types to support assembling OpenEoX Shell information

Types and properties together provide the vocabulary for the domain specific language supporting OpenEoX information.
