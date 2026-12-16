
![](https://docs.oasis-open.org/templates/OASISLogo-v3.0.png)

---

# OpenEoX Shell Schema Version 1.0<a id='openeox-shell-schema-version-1-0'></a>

## Committee Specification Draft 01<a id='committee-specification-draft-01'></a>

## 15 March 2026<a id='15-march-2026'></a>

### This Stage<a id='this-stage'></a>

https://docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/eox-shell-v1.0-csd01.md (Authoritative) \
https://docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/eox-shell-v1.0-csd01.html \
https://docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/eox-shell-v1.0-csd01.pdf

### Previous Stage<a id='previous-stage'></a>

N/A

### Latest Stage<a id='latest-stage'></a>

https://docs.oasis-open.org/openeox/eox-shell/v1.0/eox-shell-v1.0.md (Authoritative) \
https://docs.oasis-open.org/openeox/eox-shell/v1.0/eox-shell-v1.0.html \
https://docs.oasis-open.org/openeox/eox-shell/v1.0/eox-shell-v1.0.pdf

### Technical Committee<a id='technical-committee'></a>

[OASIS OpenEoX TC](https://www.oasis-open.org/tc-openeox/)

### Chairs<a id='chairs'></a>

Justin Murphy (justin.murphy@cisa.dhs.gov), [DHS Cybersecurity and Infrastructure Security Agency (CISA)](https://www.cisa.gov) \
Omar Santos (osantos@cisco.com), [Cisco Systems](https://cisco.com/)

### Secretaries<a id='secretaries'></a>

Stefan Hagen (stefan@hagen.link), [Individual](https://stefan-hagen.website/)

### Editors<a id='editors'></a>

Jautau White (jaywhite@microsoft.com), [Microsoft Corporation](https://microsoft.com/) \
Stefan Hagen (stefan@hagen.link), [Individual](https://stefan-hagen.website/) \
Thomas Schmidt (thomas.schmidt@bsi.bund.de), [Federal Office for Information Security (BSI) Germany](https://www.bsi.bund.de/)

### Additional Artifacts<a id='additional-artifacts'></a>

This prose specification is one component of a Work Product that also includes:

- OpenEoX Shell JSON schema: https://docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/schema/shell.json. \
Latest stage: https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/shell.json.
- OpenEoX Meta JSON schema: https://docs.oasis-open.org/openeox/eox-core/v1.0/csd02/schema/meta.json. \
Latest stage: https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/meta.json.

### Declared JSON namespaces<a id='declared-json-namespaces'></a>

- <https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/shell.json>

### Abstract<a id='abstract'></a>

The OpenEoX Shell Schema defines a machine-readable format for standalone statements of product life cycle information:
it binds OpenEoX Core information to identified products, relates these products to each other, and states who publishes
the information and which revision of it a document is.

### Citation Format<a id='citation-format'></a>

When referencing this document, the following citation format should be used:

**\[EoX-Shell-v1.0]**

_OpenEoX Shell Schema Version 1.0_.
Edited by Jautau White, Stefan Hagen, and Thomas Schmidt.
15 March 2026.
OASIS Committee Specification Draft 01.
https://docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/eox-shell-v1.0-csd01.html. \
Latest stage: https://docs.oasis-open.org/openeox/eox-shell/v1.0/eox-shell-v1.0.html

### Related Work<a id='related-work'></a>

This document replaces or supersedes:

N/A

This document is related to:

N/A

## License, Document Status, and Notices<a id='license-document-status-and-notices'></a>

Copyright &copy; OASIS Open 2026. All Rights Reserved.

For license and copyright information, and complete status, please see [Annex A](#annex-a)
which contains the License, Document Status and Notices.

-------

# Table of Contents

1. [Scope](#scope)  
2. [Definitions and Acronyms](#definitions-and-acronyms)  
	2.1 [Abbreviations and Acronyms](#abbreviations-and-acronyms)  
	2.2 [Definitions](#definitions)  
		2.2.1 [Terms Defined Elsewhere](#terms-defined-elsewhere)  
		2.2.2 [Terms Defined in this Document](#terms-defined-in-this-document)  
3. [Document Conventions](#document-conventions)  
	3.1 [Key Words](#key-words)  
	3.2 [Typographical Conventions](#typographical-conventions)  
4. [Introduction](#introduction)  
	4.1 [Design Considerations](#design-considerations)  
		4.1.1 [OpenEoX Architecture](#openeox-architecture)  
			4.1.1.1 [OpenEoX Core](#openeox-core)  
			4.1.1.2 [OpenEoX Shell (this specification)](#openeox-shell-this-specification)  
			4.1.1.3 [OpenEoX API](#openeox-api)  
		4.1.2 [Design Principles](#design-principles)  
			4.1.2.1 [Standardization and Interoperability](#standardization-and-interoperability)  
			4.1.2.2 [Security-First Approach](#security-first-approach)  
		4.1.3 [Industry Applications](#industry-applications)  
			4.1.3.1 [Vendor Perspectives](#vendor-perspectives)  
			4.1.3.2 [Consumer Perspectives](#consumer-perspectives)  
		4.1.4 [Construction Principles](#construction-principles)  
		4.1.5 [Format Validation](#format-validation)  
		4.1.6 [Date and Time](#date-and-time)  
	4.2 [Changes From the Previous Version](#changes-from-the-previous-version)  
5. [Taxonomy](#taxonomy)  
	5.1 [End-of-Life](#end-of-life)  
	5.2 [End-of-Sales](#end-of-sales)  
	5.3 [End-of-Security-Support](#end-of-security-support)  
	5.4 [General Availability](#general-availability)  
	5.5 [Product](#product)  
	5.6 [Product Life Cycle](#product-life-cycle)  
	5.7 [Vendor](#vendor)  
6. [Schema Elements](#schema-elements)  
	6.1 [Definitions](#schema-elements---definitions)  
		6.1.1 [Product ID Type](#product-id-type)  
		6.1.2 [Product Type](#product-type)  
			6.1.2.1 [Product Property - Category](#product-property---category)  
			6.1.2.2 [Product Property - Name](#product-property---name)  
			6.1.2.3 [Product Property - Product ID](#product-property---product-id)  
			6.1.2.4 [Product Property - Product Identification Helper](#product-property---product-identification-helper)  
			6.1.2.5 [Product Property - Relationships](#product-property---relationships)  
			6.1.2.6 [Product Property - Vendor](#product-property---vendor)  
			6.1.2.7 [Product Property - Version](#product-property---version)  
		6.1.3 [Relationship Type](#relationship-type)  
			6.1.3.1 [Relationship Property - Category](#relationship-property---category)  
			6.1.3.2 [Relationship Property - Document URL](#relationship-property---document-url)  
			6.1.3.3 [Relationship Property - Product Reference](#relationship-property---product-reference)  
		6.1.4 [Statement Type](#statement-type)  
			6.1.4.1 [Statement Property - Core](#statement-property---core)  
			6.1.4.2 [Statement Property - Notes](#statement-property---notes)  
			6.1.4.3 [Statement Property - Product IDs](#statement-property---product-ids)  
			6.1.4.4 [Statement Property - References](#statement-property---references)  
	6.2 [Properties](#properties)  
		6.2.1 [Schema Property](#schema-property)  
		6.2.2 [Document Property](#document-property)  
			6.2.2.1 [Document Property - Language](#document-property---language)  
			6.2.2.2 [Document Property - Notes](#document-property---notes)  
			6.2.2.3 [Document Property - Publisher](#document-property---publisher)  
			6.2.2.4 [Document Property - References](#document-property---references)  
			6.2.2.5 [Document Property - Title](#document-property---title)  
			6.2.2.6 [Document Property - Tracking](#document-property---tracking)  
		6.2.3 [Products Property](#products-property)  
		6.2.4 [Statements Property](#statements-property)  
7. [Tests](#tests)  
	7.1 [Mandatory Tests](#mandatory-tests)  
		7.1.1 [Unique Product IDs](#unique-product-ids)  
		7.1.2 [Undefined Product References](#undefined-product-references)  
		7.1.3 [Multiple Statements for a Product](#multiple-statements-for-a-product)  
		7.1.4 [Circular Relationships](#circular-relationships)  
		7.1.5 [Inconsistent Tracking](#inconsistent-tracking)  
	7.2 [Recommended Tests](#recommended-tests)  
		7.2.1 [Product Outlives its Base](#product-outlives-its-base)  
		7.2.2 [Product without Life Cycle](#product-without-life-cycle)  
		7.2.3 [Statement Updated after the Document](#statement-updated-after-the-document)  
	7.3 [Informative Tests](#informative-tests)  
		7.3.1 [Component without Security Support](#component-without-security-support)  
		7.3.2 [End-of-Life Reached](#end-of-life-reached)  
8. [Safety, Security and Data Protection](#safety-security-and-data-protection)  
9. [Conformance](#conformance)  
	9.1 [Conformance Targets](#conformance-targets)  
		9.1.1 [Conformance Clause 1: Shell Information](#conformance-clause-1-shell-information)  
		9.1.2 [Conformance Clause 2: Producer](#conformance-clause-2-producer)  
		9.1.3 [Conformance Clause 3: Consumer](#conformance-clause-3-consumer)  
		9.1.4 [Conformance Clause 4: Viewer](#conformance-clause-4-viewer)  
		9.1.5 [Conformance Clause 5: Matcher](#conformance-clause-5-matcher)  
		9.1.6 [Conformance Clause 6: Validator Basic](#conformance-clause-6-validator-basic)  
		9.1.7 [Conformance Clause 7: Validator Extended](#conformance-clause-7-validator-extended)  
		9.1.8 [Conformance Clause 8: Validator Full](#conformance-clause-8-validator-full)  
		9.1.9 [Conformance Clause 9: Library](#conformance-clause-9-library)  
		9.1.10 [Conformance Clause 10: Library with Basic Validation](#conformance-clause-10-library-with-basic-validation)  
		9.1.11 [Conformance Clause 11: Library with Extended Validation](#conformance-clause-11-library-with-extended-validation)  
		9.1.12 [Conformance Clause 12: Library with Full Validation](#conformance-clause-12-library-with-full-validation)  
		9.1.13 [Conformance Clause 13: Differ](#conformance-clause-13-differ)  
		9.1.14 [Conformance Clause 14: Comparator](#conformance-clause-14-comparator)  
		9.1.15 [Conformance Clause 15: Sorter](#conformance-clause-15-sorter)  

Annex A. [License, Document Status and Notices](#annex-a)  
	A.1 [Document Status](#document-status)  
	A.2 [License and Notices](#license-and-notices)  
Annex B. [References](#references)  
	B.1 [Normative References](#normative-references)  
	B.2 [Informative References](#informative-references)  
Appendix 1. [Acknowledgments](#acknowledgments)  
	 [Leadership](#leadership)  
	 [Special Thanks](#special-thanks)  
	 [Participants](#participants)  
Appendix 2. [Changes From Previous Version](#changes-from-previous-version)  
	 [Revision History](#revision-history)  


-------

# 1. Scope<a id='scope'></a>

This specification defines the OpenEoX Shell Schema - a machine-readable JSON format for standalone statements of
product life cycle information.
An OpenEoX Shell document binds OpenEoX Core information \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\] to the products it applies to.
It identifies these products so that they can be matched against an inventory, relates them to other products,
and states who publishes the information, which revision of it the document is, and where the policies behind it are found.

The document level meta-data, the notes, the references, and the product identification reuse definitions of
CSAF 2.1 \[[CSAF-v2.1](#CSAF-v2.1)\], so that producers and consumers of security advisories find familiar terms.

The following topics are out of scope of this document:

- The life cycle milestones and their semantics: OpenEoX Core defines them.
- The distribution, discovery, and retrieval of OpenEoX information, including subscriptions: OpenEoX API addresses them.
- The embedding of OpenEoX information into documents of other formats: the respective formats address it.

---

# 2. Definitions and Acronyms<a id='definitions-and-acronyms'></a>

## 2.1 Abbreviations and Acronyms<a id='abbreviations-and-acronyms'></a>

This document uses the following abbreviations and acronyms:

- CPE: Common Platform Enumeration.
- CSAF: Common Security Advisory Framework.
- EoL: End-of-Life.  
- EoS: End-of-Sales.  
- EoSSec: End-of-Security-Support.
- EoX: End-of-X.
- GA: General Availability.
- PURL: Package URL.
- SKU: Stock Keeping Unit.

---

## 2.2 Definitions<a id='definitions'></a>

### 2.2.1 Terms Defined Elsewhere<a id='terms-defined-elsewhere'></a>

This document uses the following terms defined elsewhere:

Embedded Link [CSAF-v2.1]
:    syntactic construct which enables a message string to refer to a location mentioned in the document.  

Empty Array: [CSAF-v2.1]
:    array that contains no elements, and so has a length of zero.

Empty Object [CSAF-v2.1]
:    object that contains no properties.

Empty String [CSAF-v2.1]
:    string that contains no characters, and so has a length of zero.

(End) User [CSAF-v2.1]
:    person who uses the information in a document to investigate, triage, or resolve results.

Product [CSAF-v2.1]
:    is any deliverable (e.g. software, hardware, specification, or service) which can be referred to with a name.
This applies regardless of the origin, the license model, or the mode of distribution of the deliverable.

Property [CSAF-v2.1]
:    attribute of an object consisting of a name and a value associated with the name.

Triage [CSAF-v2.1]
:    decide whether a result indicates a problem that needs to be corrected.

User [CSAF-v2.1]
:    see end user.

Vendor [CSAF-v2.1]
:    the community, individual, or organization that created or maintains a product (including open source software and hardware providers).

White Space [CSAF-v2.1]
:    code point used to improve text readability or token separation as defined in section 12.2 of \[[ECMA-262](#ECMA-262)\].

### 2.2.2 Terms Defined in this Document<a id='terms-defined-in-this-document'></a>

This document defines the following terms:

End-of-Life (EoL)
:    indicates the last day when the particular product (or the product version/release) is officially supported in any way by the vendor.

End-of-Sales (EoS)
:    indicates the last day when a particular product (or the product version/release) may be ordered by customers from vendor sales channels.

End-of-Security-Support (EoSSec)
:    indicates the last day when the vendor has committed to providing security remediations for the particular product (or the product version/release).

General Availability (GA)
:    indicates the first day when the particular product (or the product version/release) is officially launched and made accessible to the general public or through its intended distribution channels.

Product Life Cycle
:    describes for a product type (software, hardware, managed service and other deliverables) the model it can be associated with.
It can contain definitions of various support models (different levels of maintenance) in association to the product versioning convention.

OpenEoX Shell Basic Validator
:    A program that reads a JSON object and checks it against the JSON schema and performs mandatory tests.

OpenEoX Shell Comparator
:    A program that compares two revisions of OpenEoX Shell Information and returns the newer one.

OpenEoX Shell Consumer
:    A program that reads and interprets OpenEoX Shell Information.

OpenEoX Shell Differ
:    A program that compares OpenEoX Shell Information and calculates the changes.

OpenEoX Shell Extended Validator
:    An OpenEoX Shell Basic Validator that additionally performs recommended tests.

OpenEoX Shell Full Validator
:    An OpenEoX Shell Extended Validator that additionally performs informative tests.

OpenEoX Shell Information
:    Statements of life cycle information for identified products in the format defined by this document.

OpenEoX Shell Library
:    A library that implements OpenEoX Shell data capabilities.

OpenEoX Shell Library with Basic Validation
:    An OpenEoX Shell Library that also satisfies the conformance target "OpenEoX Shell Basic Validator".

OpenEoX Shell Library with Extended Validation
:    An OpenEoX Shell Library that also satisfies the conformance target "OpenEoX Shell Extended Validator".

OpenEoX Shell Library with Full Validation
:    An OpenEoX Shell Library that also satisfies the conformance target "OpenEoX Shell Full Validator".

OpenEoX Shell Matcher
:    A program that finds the statements of OpenEoX Shell Information for a product given by one of its identifiers.

OpenEoX Shell Producer
:    A program which emits output in the OpenEoX Shell format.

OpenEoX Shell Sorter
:    A program that sorts OpenEoX Shell Information from newest to oldest or vice versa.

OpenEoX Shell Viewer
:    A program that reads OpenEoX Shell Information and displays its statements with the products they apply to.

OpenEoX Statement
:    The life cycle information of one or more identified products, as OpenEoX Core information bound to these products.

Redactable Property
:    property that potentially contains sensitive information that a OpenEoX Producer might wish to redact.

Taxonomy
:    classification of product life cycle stages into a set of categories.

# 3. Document Conventions<a id='document-conventions'></a>

## 3.1 Key Words<a id='key-words'></a>

The key words "**MUST**", "**MUST NOT**", "**REQUIRED**", "**SHALL**", "**SHALL NOT**", "**SHOULD**", "**SHOULD NOT**", "**RECOMMENDED**", "**NOT RECOMMENDED**", "**MAY**", and "**OPTIONAL**" in this document are to be interpreted as described in BCP 14 \[[RFC2119](#RFC2119)\] \[[RFC8174](#RFC8174)\] when,
and only when, they appear in all capitals, as shown here.

## 3.2 Typographical Conventions<a id='typographical-conventions'></a>

Keywords defined by this specification use this `monospaced` font.

```
    Normative source code uses this paragraph style.
```

Some sections of this specification are illustrated with non-normative examples introduced with "Example" or "Examples" like so:

*Example 1:*<a id='typographical-conventions-eg-1'></a><a id='sec-3-2-eg-1'></a><a id='example-4321'></a>

```
    Informative examples also use this paragraph style but preceded by the text "Example(s)".
```

All examples in this document are informative only.

All other text is normative unless otherwise labeled e.g. like the following informative comment:

> This is a pure informative comment that may be present, because the information conveyed is deemed useful advice or
> common pitfalls learned from implementer or operator experience and often given including the rationale.

---

# 4. Introduction<a id='introduction'></a>

## 4.1 Design Considerations<a id='design-considerations'></a>

The OpenEoX provides the vocabulary for exchanging standardized End-of-X (EoX) life cycle data for any product.
This includes, but is not limited to hardware, software and specifications, as well as all supplier-consumer
relationships, services and offerings.

### 4.1.1 OpenEoX Architecture<a id='openeox-architecture'></a>

The OpenEoX standard is architected as a modular three-layer framework:

#### 4.1.1.1 OpenEoX Core<a id='openeox-core'></a>

The OpenEoX Core specification contains the fundamental EoX life cycle information elements and is
designed to be imported by other standards or integrated directly into product responses.
The Core schema establishes one part of the essential data elements required for any EoX statement:

**Required fields:**

- `end_of_life`: The definitive timestamp when all vendor support ceases
- `end_of_security_support`: The critical timestamp when security remediation commitments end
- `last_updated`: The timestamp tracking for data freshness and change management

Optionally, the standard also conveys additional life cycle events.

The core information can be provided independently when the product context is available through
other means, such as SNMP responses, HTTPS API responses.

#### 4.1.1.2 OpenEoX Shell (this specification)<a id='openeox-shell-this-specification'></a>

The OpenEoX Shell specification provides the binding mechanism that combines OpenEoX Core life cycle
information to specific product identifications.
This combination is called an "OpenEoX statement" - a complete, standalone representation of life cycle
information for a specific product.
The Shell forms the standalone mode in OpenEoX, enabling complete life cycle statements that can be
processed independently without external context.

#### 4.1.1.3 OpenEoX API<a id='openeox-api'></a>

The OpenEoX API specification addresses the distribution, discovery, and consumption of OpenEoX Core
and Shell data across vendor ecosystems and consumer applications.
The API specification defines standardized endpoints, query mechanisms, and data exchange patterns
that enable automated integration.

### 4.1.2 Design Principles<a id='design-principles'></a>

#### 4.1.2.1 Standardization and Interoperability<a id='standardization-and-interoperability'></a>

OpenEoX addresses the current industry challenge where vendors use proprietary, inconsistent formats
for communicating life cycle information.
By establishing a common JSON-based format, OpenEoX enables:

- Automated processing and integration across vendor ecosystems
- Consistent interpretation of life cycle stages regardless of vendor
- Reduced operational overhead in managing multi-vendor environments
- Enhanced accuracy in infrastructure life cycle planning

#### 4.1.2.2 Security-First Approach<a id='security-first-approach'></a>

Recognition that End-of-Security-Support represents a critical inflection point for infrastructure
security has influenced the OpenEoX design.
The mandatory `end_of_security_support` field ensures that security life cycle information is
always available, supporting:

- Proactive vulnerability management planning
- Compliance with security frameworks requiring current support status
- Risk assessment for critical infrastructure components
- Automated alerting when security support approaches termination

### 4.1.3 Industry Applications<a id='industry-applications'></a>

#### 4.1.3.1 Vendor Perspectives<a id='vendor-perspectives'></a>

**OpenEoX enables vendors to:**

- Standardize EoX communication across all product lines and channels
- Reduce support inquiries related to life cycle confusion
- Demonstrate proactive customer stewardship through clear life cycle communication
- Support automated customer notification systems
- Facilitate integration with partner and reseller systems

#### 4.1.3.2 Consumer Perspectives<a id='consumer-perspectives'></a>

**Organizations consuming OpenEoX information benefit through:**

- Automated discovery of life cycle status across multi-vendor environments
- Proactive planning for product refreshes and migrations
- Enhanced compliance reporting for security and regulatory frameworks
- Reduced operational risk from unexpected support terminations
- Streamlined asset management and inventory tracking

The OpenEoX architecture ensures that organizations can adopt OpenEoX in a manner
that aligns with their existing infrastructure and operational models while preserving
the ability to enhance integration over time.

### 4.1.4 Construction Principles<a id='construction-principles'></a>

The OpenEoX Core specification describes a map for well-known named transition events (like end-of-life) to dates.
Producers use this mapping to bind products to this minimal set of life cycle events.

Other schemata provide models to add the data needed for product identification.
Examples for such schemata are:

- OpenEoX Shell
- OpenEoX API
- integration into the product itself (for example via SNMP calls or HTTPS requests)
- integration into other standards (for example CSAF)

This separation provides consistent, interoperable, actionable, structured, and validated life cycle information
with the goal to offer complete automation.

The chosen data format and version "JSON Schema Draft 2020-12" \[[JSON-Schema-Core](#JSON-Schema-Core)\] allows
validation and delegation to providers of referenced schemata.
The latter enables separation of concerns as it allows other standards, specifications,
and product-specific implementations to import and reference the OpenEoX Core schema.
This enables consistency and interoperability across different implementations.

The OpenEoX Core schema is defined at <https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/core.json>

The schema elements and their expected usage patterns are detailed in subsequent sections.

Linking and integration of the OpenEoX Core schema with product identification schema information may lead to inconsistencies.
The producers of OpenEoX information items have to ensure the intended semantics.
For example, that life cycle dates are ordered logically.
Semantic validation is out of scope for this OpenEoX Core specification.

The OpenEoX Core schema is designed to be self-contained with minimal external dependencies, utilizing only:

\[[RFC3339](#RFC3339)\]
:    Date and time format specification for timestamp representation

\[[JSON-Schema-Core](#JSON-Schema-Core)\]
:    Schema validation and structure definition

OpenEoX information items SHOULD only contain members where the value is an OpenEoX life cycle date.
The use of placeholders or `null` values is discouraged and any compliant OpenEoX implementation SHOULD ignore such members.

> In combination, these two preceding requirements maximize clarity and simplify automation.

OpenEoX information items SHOULD NOT contain additional properties in themselves or as part of
referenced schema instances.
Suggestions for new fields or values SHOULD be made through issues in the TC's GitHub.
The JSON schemas defined in this standard do not allow the use of additional properties and custom keywords.

> The standardized fields allow for scalability across different issuing parties and dramatically reduce the human effort and
> need for dedicated parsers as well as other tools on the side of the consuming parties.

### 4.1.5 Format Validation<a id='format-validation'></a>

The JSON schema 2020-12 dialect per default uses the `format` keyword just as annotation.
To be able to ensure that the format constraints are validated as intended, the following metaschema is defined.

```
  {
    "$schema": "https://json-schema.org/draft/2020-12/schema",
    "$id": "https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/meta.json",
    "$dynamicAnchor": "meta",
    "$vocabulary": {
      "https://json-schema.org/draft/2020-12/vocab/core": true,
      "https://json-schema.org/draft/2020-12/vocab/applicator": true,
      "https://json-schema.org/draft/2020-12/vocab/unevaluated": true,
      "https://json-schema.org/draft/2020-12/vocab/validation": true,
      "https://json-schema.org/draft/2020-12/vocab/meta-data": true,
      "https://json-schema.org/draft/2020-12/vocab/format-assertion": true,
      "https://json-schema.org/draft/2020-12/vocab/content": true
    },
    "allOf": [
      { "$ref": "https://json-schema.org/draft/2020-12/meta/core" },
      { "$ref": "https://json-schema.org/draft/2020-12/meta/applicator" },
      { "$ref": "https://json-schema.org/draft/2020-12/meta/unevaluated" },
      { "$ref": "https://json-schema.org/draft/2020-12/meta/validation" },
      { "$ref": "https://json-schema.org/draft/2020-12/meta/meta-data" },
      { "$ref": "https://json-schema.org/draft/2020-12/meta/format-assertion" },
      { "$ref": "https://json-schema.org/draft/2020-12/meta/content" }
    ]
  }
```

> All vocabularies that can be used are defined in this metaschema as JSON schema 2020-12 dialect has the rule of
> non-inheritability of vocabularies.

It is then consequently used in all JSON schemas defined in this standard and replaces the reference to the JSON schema 2020-12.

```
  {
    "$schema": "https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/meta.json",
    // ...
  }
```

The format validation is enforced by setting the corresponding vocabulary as required.

> If a library used to parse, modify or create OpenEoX content is unable to deal with this meta schema, it could reach the objective by
> interpreting the schema as JSON schema 2020-12 dialect and enforcing the format validation via its implementation.

### 4.1.6 Date and Time<a id='date-and-time'></a>

This standard uses the `date-time` format as defined in JSON Schema Draft 2020-12 Section 7.3.1.
In accordance with \[[RFC3339](#RFC3339)\] and \[[ISO8601-1](#ISO8601-1)\], the following rules apply:

- The letter `T` separating the date and time SHALL be upper case.
- The separator between date and time MUST be the letter `T`.
- The letter `Z` indicating the timezone UTC SHALL be upper case.
- Fractions of seconds are allowed as specified in the standards mentioned above with the full stop (`.`) as separator.
- Empty timezones MUST NOT be used.
- The ABNF of \[[RFC3339](#RFC3339)\], section 5.6 applies.

In contrast to the aforementioned standards, leap seconds MUST NOT be used.

  > While a full support of \[[RFC3339](#RFC3339)\] would be preferred, significant challenges have been mentioned by implementers
  > as most libraries are lacking the support for leap seconds.
  > To ensure interoperability, the decision was made to prohibit leap seconds.

## 4.2 Changes From the Previous Version<a id='changes-from-the-previous-version'></a>

The list of changes from the previous version and any revision history can be found in [Appendix 2](#revision-history).

---

# 5. Taxonomy<a id='taxonomy'></a>

The following subsections describe the taxonomy defining and explaining all terms the standard is built upon.

## 5.1 End-of-Life<a id='end-of-life'></a>

The End-of-Life (EoL) indicates the last day when the particular product (or the product version/release) is officially
supported in any way by the vendor.
After this date there shouldn’t be more development, updates or any type of support expected from the vendor.
The existing customers are also impacted by this product life cycle stage and should consider migration to the
still supported product version or release.

## 5.2 End-of-Sales<a id='end-of-sales'></a>

The End-of-Sales (EoS) indicates the last day when a particular product (or the product version/release) may be ordered
by customers from vendor sales channels.
After this date, the product is no longer for sale.
However, there might be other sources where the product is still available.
Once the product reaches the EoS life cycle stage, it may still be supported by the vendor, based on the official or
dedicated vendor life cycle model for this product, for existing customers.
The implications for existing customers regarding license renewals, updates, upgrades to newer versions or ongoing
technical support can vary depending on the vendor's specific policies.

## 5.3 End-of-Security-Support<a id='end-of-security-support'></a>

The End-of-Security-Support (EoSSec) indicates the last day when the vendor has committed to providing
security remediations for the particular product (or the product version/release).

## 5.4 General Availability<a id='general-availability'></a>

The General Availability (GA) indicates the first day when the particular product (or the product version/release)
is officially launched and made accessible to the general public or through its intended distribution channels.

## 5.5 Product<a id='product'></a>

Product is any deliverable (e.g. software, hardware, specification, or service) which can be referred to with a name.
This applies regardless of the origin, the license model, or the mode of distribution of the deliverable.

## 5.6 Product Life Cycle<a id='product-life-cycle'></a>

Every product type (software, hardware, managed service and other deliverables) can be associated with a life cycle model.
It can contain definitions of various support models (different levels of maintenance) in association to the product versioning convention.
The life cycle support model can be dynamic and may change over time, from the product's initial release (General Availability)
to its discontinuation (End-of-Life).
During the product life cycle, support models may switch from one state to another and may even run in parallel to meet individual requirements.
Those requirements may depend on the product type, the vendor offerings, as well as geographical related regulations.

## 5.7 Vendor<a id='vendor'></a>

Vendor refers to the community, individual, or organization that created or maintains a product (software, hardware,
managed service and other deliverables).
This includes, but is not limited to, open-source software and hardware providers.

# 6. Schema Elements<a id='schema-elements'></a>

The OpenEoX Shell schema describes how to represent OpenEoX Shell information as a JSON document.

The OpenEoX Shell schema Version 1.0 builds on the JSON Schema draft 2020-12 rules extended by the format validation
enforcement (see [4.1.5](#format-validation)), as defined by the meta schema of OpenEoX Core:

```
  "$schema": "https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/meta.json",
```

The schema identifier is:

```
  "$id": "https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/shell.json",
```

The schema references the OpenEoX Core schema \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\] for the life cycle information of a statement:

```
  https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/core.json
```

The schema reuses definitions of the CSAF 2.1 JSON schema \[[CSAF-v2.1](#CSAF-v2.1)\] instead of defining them anew:

```
  https://docs.oasis-open.org/csaf/csaf/v2.1/schema/csaf.json
```

A reused definition has the syntax and semantics given for it in \[[CSAF-v2.1](#CSAF-v2.1)\].
Each subsection that documents a reused definition names its JSON path in the CSAF schema.
Requirements of \[[CSAF-v2.1](#CSAF-v2.1)\] that relate a reused definition to other parts of a CSAF document, for example
to the product tree or to the vulnerabilities, do not apply.
This document states the corresponding requirements for OpenEoX Shell where they are needed.

The further documentation of the schema is organized via Definitions and Properties.

- Definitions provide types that extend the JSON schema model
- Properties use these types to support assembling OpenEoX Shell information

Types and properties together provide the vocabulary for the domain specific language supporting OpenEoX information.

## 6.1 Definitions<a id='schema-elements---definitions'></a>

The definitions (`$defs`) introduce the following domain specific types into the OpenEoX Shell language:
Product ID (`product_id_t`), Product (`product_t`), Relationship (`relationship_t`), and Statement (`statement_t`).
The definition `schema_t` holds the value of the schema property (see [6.2.1](#schema-property)).

```
  "$defs": {
    "product_id_t": {
      // ...
    },
    "product_t": {
      // ...
    },
    "relationship_t": {
      // ...
    },
    "schema_t": {
      // ...
    },
    "statement_t": {
      // ...
    }
  },
```

### 6.1.1 Product ID Type<a id='product-id-type'></a>

Product ID (`product_id_t`) of value type `string` with at least one character is a reference token for a product.
It identifies a product within the document, so that statements, notes, and relationships can refer to it.
The type reuses the CSAF definition:

```
  /$defs/product_id_t
```

There is no predefined or required format for a product ID as long as it uniquely identifies a product in the context
of the current document (see [7.1.1](#unique-product-ids)).

*Examples 1:*<a id='product-id-type-eg-1'></a><a id='sec-6-1-1-eg-1'></a><a id='example-1'></a>

```
  OS-9
  PLATFORM-4.14
  DOCK-D1-FW-A07
```

### 6.1.2 Product Type<a id='product-type'></a>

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

#### 6.1.2.1 Product Property - Category<a id='product-property---category'></a>

Product category (`category`) of value type `string` and `enum` states whether the product is hardware or software.
Valid values are:

```
  hardware
  software
```

> A product delivered as hardware with software is represented as two products: the software relates to the hardware
> with the relationship category `installed_on` (see [6.1.3](#relationship-type)).

#### 6.1.2.2 Product Property - Name<a id='product-property---name'></a>

Product name (`name`) of value type `string` with at least one character contains the name of the product without its version.

*Examples 1:*<a id='product-property---name-eg-1'></a><a id='sec-6-1-2-2-eg-1'></a><a id='example-2'></a>

```
  Example Platform
  Example Docking Station D1
```

#### 6.1.2.3 Product Property - Product ID<a id='product-property---product-id'></a>

Product ID (`product_id`) of value type `product_id_t` holds the reference token of the product.

#### 6.1.2.4 Product Property - Product Identification Helper<a id='product-property---product-identification-helper'></a>

Product identification helper (`product_identification_helper`) of value type `object` contains at least one identifier
that lets a consumer match the product against an inventory.
It reuses the CSAF definition:

```
  /$defs/full_product_name_t/properties/product_identification_helper
```

and requires at least one of its properties: `cpe`, `hashes`, `model_numbers`, `purls`, `sbom_urls`, `serial_numbers`,
`skus`, or `x_generic_uris`.

An OpenEoX Shell Producer SHOULD provide the most specific identifiers available for the product.

> Identifiers such as CPE \[[CPE-2.3](#CPE-2.3)\] and PURL \[[PURL](#PURL)\] let a consumer map a component found in an inventory or a bill of materials to the
> product and thus to its life cycle.

*Example 1:*<a id='product-property---product-identification-helper-eg-1'></a><a id='sec-6-1-2-4-eg-1'></a><a id='example-3'></a>

```
  "product_identification_helper": {
    "cpe": "cpe:2.3:a:example:example_platform:4.14:*:*:*:*:*:*:*",
    "purls": [
      "pkg:generic/example/platform@4.14"
    ]
  }
```

#### 6.1.2.5 Product Property - Relationships<a id='product-property---relationships'></a>

List of relationships (`relationships`) of value type `array` with at least one unique item of type `relationship_t`
contains the relationships from this product to other products (see [6.1.3](#relationship-type)).

#### 6.1.2.6 Product Property - Vendor<a id='product-property---vendor'></a>

Vendor name (`vendor`) of value type `string` with at least one character contains the name of the vendor or service provider of the product.

> The vendor of a product can differ from the publisher of the document (see [6.2.2](#document-property)),
> for example when a service provider publishes life cycle information on behalf of vendors.

#### 6.1.2.7 Product Property - Version<a id='product-property---version'></a>

Product version (`version`) of value type `string` with at least one character contains the version or release of the product.

A product without version is the product as such, in all its versions.
A statement for it states the life cycle of the product as such, for example an end of sales that does not depend on the version.
Statements for versions of the same product state the life cycle of these versions.

*Examples 1:*<a id='product-property---version-eg-1'></a><a id='sec-6-1-2-7-eg-1'></a><a id='example-4'></a>

```
  4.14
  A07
```

### 6.1.3 Relationship Type<a id='relationship-type'></a>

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

#### 6.1.3.1 Relationship Property - Category<a id='relationship-property---category'></a>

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
(see [7.2.1](#product-outlives-its-base)).

The other values have the semantics of the relationship categories of a product path in \[[CSAF-v2.1](#CSAF-v2.1)\]:

```
  /product_tree/product_paths[]/subpaths[]/category
```

with the source in the role of the previous product and the target in the role of the next product.

*Example 1:*<a id='relationship-property---category-eg-1'></a><a id='sec-6-1-3-1-eg-1'></a><a id='example-5'></a>

```
  "relationships": [
    {
      "category": "installed_on",
      "product_reference": "DOCK-D1"
    }
  ]
```

> The firmware holding this relationship is installed on the hardware with the product ID `DOCK-D1`.

#### 6.1.3.2 Relationship Property - Document URL<a id='relationship-property---document-url'></a>

Document URL (`document_url`) of value type `string` with format `uri` contains the URL of the OpenEoX Shell document that holds the target.
Without it, the target is a product of the current document.

An OpenEoX Shell Consumer MAY retrieve the referenced document.
An OpenEoX Shell Consumer MUST NOT treat a failed retrieval as an indication that the current document is invalid.

#### 6.1.3.3 Relationship Property - Product Reference<a id='relationship-property---product-reference'></a>

Product reference (`product_reference`) of value type `product_id_t` holds the product ID of the target:
in the document given by `document_url`, or else in the current document.

### 6.1.4 Statement Type<a id='statement-type'></a>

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

#### 6.1.4.1 Statement Property - Core<a id='statement-property---core'></a>

Core (`core`) of value type `object` contains the life cycle information of the referenced products as OpenEoX Core information.
It MUST be valid against the OpenEoX Core schema \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\]:

```
  https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/core.json
```

The semantics of its properties, including the value `tba`, are defined in \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\].

#### 6.1.4.2 Statement Property - Notes<a id='statement-property---notes'></a>

Notes (`notes`) of value type `array` contain notes about the life cycle of the referenced products, for example the
support phases a product passes through before its end of security support.
The property reuses the CSAF definition:

```
  /$defs/notes_t
```

The product IDs of a note (`product_ids`) MUST refer to products of the current document (see [7.1.2](#undefined-product-references)).
A note MUST NOT use group IDs (`group_ids`), as an OpenEoX Shell document has no product groups.

#### 6.1.4.3 Statement Property - Product IDs<a id='statement-property---product-ids'></a>

List of product IDs (`product_ids`) of value type `array` with at least one unique item of type `product_id_t`
specifies the products the life cycle information applies to.
Each product ID MUST refer to a product of the current document (see [7.1.2](#undefined-product-references)).
A product MUST NOT be referenced by more than one statement (see [7.1.3](#multiple-statements-for-a-product)).

> One statement for several products states that they share their life cycle, for example several versions of a
> product, or hardware and the firmware installed on it.

#### 6.1.4.4 Statement Property - References<a id='statement-property---references'></a>

References (`references`) of value type `array` contain references to further information on the life cycle of the
referenced products, for example a product specific support policy.
The property reuses the CSAF definition:

```
  /$defs/references_t
```

## 6.2 Properties<a id='properties'></a>

The following subsections document the properties of an OpenEoX Shell JSON document.
The properties `$schema`, `document`, `products`, and `statements` are mandatory.

```
  "properties": {
    "$schema": {
      // ...
    },
    "document": {
      // ...
    },
    "products": {
      // ...
    },
    "statements": {
      // ...
    }
  },
```

### 6.2.1 Schema Property<a id='schema-property'></a>

The OpenEoX Shell Schema (`$schema`) of value type `string` and `const` specifies the schema the JSON object must be valid against.
The single valid value for this `const` is:

```
  https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/shell.json
```

> This value allows for tools to identify that a JSON document is meant to be valid against this schema.
> Tools can use that to support users by automatically checking whether the OpenEoX Shell document adheres to the JSON schema identified by this URL.

### 6.2.2 Document Property<a id='document-property'></a>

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

#### 6.2.2.1 Document Property - Language<a id='document-property---language'></a>

Document language (`lang`) of value type `string` identifies the language used by the document.
The property reuses the CSAF definition:

```
  /$defs/lang_t
```

#### 6.2.2.2 Document Property - Notes<a id='document-property---notes'></a>

Document notes (`notes`) of value type `array` contain notes about the document as a whole, for example a summary of
the support policy or a legal disclaimer.
The property reuses the CSAF definition:

```
  /$defs/notes_t
```

The requirements for the product IDs and group IDs of a note given in [6.1.4.2](#statement-property---notes) apply.

#### 6.2.2.3 Document Property - Publisher<a id='document-property---publisher'></a>

Publisher (`publisher`) of value type `object` provides information about the publisher of the document:
its category, name, and namespace, and optionally its contact details and issuing authority.
The property reuses the CSAF definition:

```
  /properties/document/properties/publisher
```

*Example 1:*<a id='document-property---publisher-eg-1'></a><a id='sec-6-2-2-3-eg-1'></a><a id='example-6'></a>

```
  "publisher": {
    "category": "vendor",
    "name": "Example Company",
    "namespace": "https://example.com"
  }
```

#### 6.2.2.4 Document Property - References<a id='document-property---references'></a>

Document references (`references`) of value type `array` contain references to further information, for example the
life cycle policy the document is based on.
The property reuses the CSAF definition:

```
  /$defs/references_t
```

#### 6.2.2.5 Document Property - Title<a id='document-property---title'></a>

Title of this document (`title`) of value type `string` with at least one character SHOULD be a canonical name for the
document, and sufficiently unique to distinguish it from similar documents.

*Example 1:*<a id='document-property---title-eg-1'></a><a id='sec-6-2-2-5-eg-1'></a><a id='example-7'></a>

```
  Lifecycle of Example Platform 4
```

#### 6.2.2.6 Document Property - Tracking<a id='document-property---tracking'></a>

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
than the initial release date (see [7.1.5](#inconsistent-tracking)).

> The tracking lets a consumer tell which revision of the life cycle information it holds, and which document a newer
> revision replaces.

### 6.2.3 Products Property<a id='products-property'></a>

List of products (`products`) of value type `array` with at least one item of type `product_t` contains the products of the document.
A product SHOULD be referenced by a statement or be the target of a relationship (see [7.2.2](#product-without-life-cycle)).
The product IDs of the products MUST be unique (see [7.1.1](#unique-product-ids)).

### 6.2.4 Statements Property<a id='statements-property'></a>

List of statements (`statements`) of value type `array` with at least one item of type `statement_t` contains the
statements of the document (see [6.1.4](#statement-type)).

*Example 1:*<a id='statements-property-eg-1'></a><a id='sec-6-2-4-eg-1'></a><a id='example-8'></a>

```
  "statements": [
    {
      "core": {
        "$schema": "https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/core.json",
        "end_of_life": "2028-01-31T23:59:59Z",
        "end_of_security_support": "2027-07-31T23:59:59Z",
        "general_availability": "2026-06-15T00:00:00Z",
        "last_updated": "2026-06-15T00:00:00Z"
      },
      "product_ids": [
        "PLATFORM-4.15"
      ]
    }
  ]
```

# 7. Tests<a id='tests'></a>

The following subsections list a number of tests which all will have a short description and an excerpt of an example which fails the test.

The tests of OpenEoX Core \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\] apply to the OpenEoX Core information of each statement in addition:
a failed mandatory, recommended, or informative test of OpenEoX Core is handled as a failed test of the same group of this document.
The relevant path for these tests is:

```
  /statements[]/core
```

## 7.1 Mandatory Tests<a id='mandatory-tests'></a>

Mandatory tests MUST NOT fail at a valid OpenEoX Shell Information.
A program MUST handle a test failure as an error.

### 7.1.1 Unique Product IDs<a id='unique-product-ids'></a>

It MUST be tested that each product ID is defined only once in the document.

The relevant path for this test is:

```
  /products[]/product_id
```

*Example 1 (which fails the test):*<a id='unique-product-ids-eg-1'></a><a id='sec-7-1-1-eg-1'></a><a id='example-9'></a>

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

### 7.1.2 Undefined Product References<a id='undefined-product-references'></a>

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

*Example 1 (which fails the test):*<a id='undefined-product-references-eg-1'></a><a id='sec-7-1-2-eg-1'></a><a id='example-10'></a>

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

### 7.1.3 Multiple Statements for a Product<a id='multiple-statements-for-a-product'></a>

It MUST be tested that each product is referenced by at most one statement.

The relevant path for this test is:

```
  /statements[]/product_ids[]
```

*Example 1 (which fails the test):*<a id='multiple-statements-for-a-product-eg-1'></a><a id='sec-7-1-3-eg-1'></a><a id='example-11'></a>

```
  "statements": [
    {
      // ...
      "product_ids": [
        "A",
        "B"
      ]
    },
    {
      // ...
      "product_ids": [
        "B"
      ]
    }
  ]
```

> The product `B` is referenced by two statements, so the document states two life cycles for it.

### 7.1.4 Circular Relationships<a id='circular-relationships'></a>

It MUST be tested that no product is related to itself, directly or through the relationships of other products of the document.
Relationships with a document URL MUST be skipped.

The relevant path for this test is:

```
  /products[]/relationships[]/product_reference
```

*Example 1 (which fails the test):*<a id='circular-relationships-eg-1'></a><a id='sec-7-1-4-eg-1'></a><a id='example-12'></a>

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

### 7.1.5 Inconsistent Tracking<a id='inconsistent-tracking'></a>

It MUST be tested that the version of the document equals the latest version in its revision history, and that the
current release date is not earlier than the initial release date.
The versions MUST be compared as defined for the version type (`version_t`) in \[[CSAF-v2.1](#CSAF-v2.1)\].
As the timestamps might use different timezones, the sorting MUST take timezones into account.

The relevant paths for this test are:

```
  /document/tracking/current_release_date
  /document/tracking/version
```

*Example 1 (which fails the test):*<a id='inconsistent-tracking-eg-1'></a><a id='sec-7-1-5-eg-1'></a><a id='example-13'></a>

```
  "tracking": {
    // ...
    "revision_history": [
      {
        "date": "2026-11-01T00:00:00Z",
        "number": "1",
        "summary": "Initial version."
      },
      {
        "date": "2026-12-16T00:00:00Z",
        "number": "2",
        "summary": "Dates corrected."
      }
    ],
    // ...
    "version": "1"
  }
```

> The latest version in the revision history is `2`, but the document states the version `1`.

## 7.2 Recommended Tests<a id='recommended-tests'></a>

Recommended tests SHOULD NOT fail at a valid OpenEoX Shell Information without a good reason.
Failing such a test does not make the OpenEoX Shell Information invalid.
These tests may include information about features which are still supported but expected to be deprecated in a future version of OpenEoX.
A program MUST handle a test failure as a warning.

### 7.2.1 Product Outlives its Base<a id='product-outlives-its-base'></a>

For each relationship of the category `based_on` to a product of the document, where both products are referenced by
a statement, it MUST be tested that the end of security support and the end of life of the source are not later than
those of the target.
As the timestamps might use different timezones, the sorting MUST take timezones into account.
A comparison with the value `tba` on either side MUST be skipped.

The relevant paths for this test are:

```
  /statements[]/core/end_of_life
  /statements[]/core/end_of_security_support
```

*Example 1 (which fails the test):*<a id='product-outlives-its-base-eg-1'></a><a id='sec-7-2-1-eg-1'></a><a id='example-14'></a>

```
  "products": [
    {
      // ...
      "product_id": "BASE",
      // ...
    },
    {
      // ...
      "product_id": "APP",
      "relationships": [
        {
          "category": "based_on",
          "product_reference": "BASE"
        }
      ],
      // ...
    }
  ],
  "statements": [
    {
      "core": {
        // ...
        "end_of_life": "2030-12-31T23:59:59Z",
        // ...
      },
      "product_ids": [
        "BASE"
      ]
    },
    {
      "core": {
        // ...
        "end_of_life": "2031-12-31T23:59:59Z",
        // ...
      },
      "product_ids": [
        "APP"
      ]
    }
  ]
```

> The product `APP` reaches its end of life a year after the product `BASE` it is based on.

### 7.2.2 Product without Life Cycle<a id='product-without-life-cycle'></a>

It MUST be tested that each product is referenced by a statement or is the target of a relationship within the document.

The relevant path for this test is:

```
  /products[]/product_id
```

*Example 1 (which fails the test):*<a id='product-without-life-cycle-eg-1'></a><a id='sec-7-2-2-eg-1'></a><a id='example-15'></a>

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

### 7.2.3 Statement Updated after the Document<a id='statement-updated-after-the-document'></a>

For each statement, it MUST be tested that its timestamp of last change is not later than the current release date of the document.
As the timestamps might use different timezones, the sorting MUST take timezones into account.

The relevant path for this test is:

```
  /statements[]/core/last_updated
```

*Example 1 (which fails the test):*<a id='statement-updated-after-the-document-eg-1'></a><a id='sec-7-2-3-eg-1'></a><a id='example-16'></a>

```
  "document": {
    // ...
    "tracking": {
      "current_release_date": "2026-12-16T00:00:00Z",
      // ...
    }
  },
  // ...
  "statements": [
    {
      "core": {
        // ...
        "last_updated": "2026-12-17T00:00:00Z"
      },
      // ...
    }
  ]
```

> The life cycle information was updated a day after the release of the document that contains it.

## 7.3 Informative Tests<a id='informative-tests'></a>

Informative tests provide insights in common mistakes and bad practices.
They MAY fail at a valid OpenEoX Shell Information.
It is up to the issuing party to decide whether this was an intended behavior and can be ignored or should be treated.
These tests MAY include information about recommended usage.
A program MUST handle a test failure as an information.

### 7.3.1 Component without Security Support<a id='component-without-security-support'></a>

For each relationship of the category `default_component_of` to a product of the document, where both products are
referenced by a statement, it MUST be tested that the end of security support of the source is not earlier than that of the target.
As the timestamps might use different timezones, the sorting MUST take timezones into account.
A comparison with the value `tba` on either side MUST be skipped.

The relevant path for this test is:

```
  /statements[]/core/end_of_security_support
```

*Example 1 (which fails the test):*<a id='component-without-security-support-eg-1'></a><a id='sec-7-3-1-eg-1'></a><a id='example-17'></a>

```
  "products": [
    {
      "category": "hardware",
      // ...
      "product_id": "BOX",
      // ...
    },
    {
      "category": "hardware",
      // ...
      "product_id": "PART",
      "relationships": [
        {
          "category": "default_component_of",
          "product_reference": "BOX"
        }
      ],
      // ...
    }
  ],
  "statements": [
    {
      "core": {
        // ...
        "end_of_security_support": "2030-06-30T23:59:59Z",
        // ...
      },
      "product_ids": [
        "BOX"
      ]
    },
    {
      "core": {
        // ...
        "end_of_security_support": "2028-06-30T23:59:59Z",
        // ...
      },
      "product_ids": [
        "PART"
      ]
    }
  ]
```

> The part `PART` of the product `BOX` loses its security support two years before the product does.

### 7.3.2 End-of-Life Reached<a id='end-of-life-reached'></a>

For each statement, it MUST be tested that its end of life is later than the current release date of the document.
As the timestamps might use different timezones, the sorting MUST take timezones into account.
The test MUST be skipped if the end of life is `tba`.

The relevant path for this test is:

```
  /statements[]/core/end_of_life
```

*Example 1 (which fails the test):*<a id='end-of-life-reached-eg-1'></a><a id='sec-7-3-2-eg-1'></a><a id='example-18'></a>

```
  "document": {
    // ...
    "tracking": {
      "current_release_date": "2026-12-16T00:00:00Z",
      // ...
    }
  },
  // ...
  "statements": [
    {
      "core": {
        // ...
        "end_of_life": "2026-06-30T23:59:59Z",
        // ...
      },
      // ...
    }
  ]
```

> The product had reached its end of life when the document was released.
> Such a statement is valid and useful, for example to list all products of a vendor that reached their End-of-Life.

# 8. Safety, Security and Data Protection<a id='safety-security-and-data-protection'></a>

All safety, security, and data protection requirements relevant to the context in which OpenEoX information items are used MUST
be translated into, and consistently enforced through, OpenEoX implementations and processes.

OpenEoX information items are based on JSON, thus the security considerations of \[[RFC8259](#RFC8259)\] apply and
are repeated here as service for the reader:

> Generally, there are security issues with scripting languages.  JSON is a subset of JavaScript but excludes assignment and invocation.
>
> Since JSON's syntax is borrowed from JavaScript, it is possible to use that language's `eval()` function to parse most JSON texts
> (but not all; certain characters such as `U+2028 LINE SEPARATOR` and `U+2029 PARAGRAPH SEPARATOR` are legal in JSON but not JavaScript).
> This generally constitutes an unacceptable security risk, since the text could contain executable code along with data declarations.
> The same consideration applies to the use of eval()-like functions in any other programming language in which JSON texts conform to that language's syntax.

OpenEoX Shell adds the following considerations.

**Retrieval of referenced documents:**
A relationship can carry the URL of another OpenEoX Shell document (see [6.1.3.2](#relationship-property---document-url)).
An OpenEoX Shell Consumer that retrieves such a document fetches a URL chosen by the producer of the current document.
It SHOULD restrict the retrieval to the schemes and destinations its deployment permits, for example to `https` and to
hosts outside of internal networks.
It SHOULD limit the size of and the time for a retrieval.
It MUST limit the number of references it follows from one document to the next.

**Trust in the publisher:**
The publisher property states who publishes the document, but does not prove it.
An OpenEoX Shell Consumer SHOULD establish the authenticity and integrity of a document, through the channel it
retrieved the document from or through a signature, before it relies on the life cycle information,
for example for a compliance decision.

**Sensitive identifiers:**
Identifiers such as serial numbers can reveal which devices an organization operates.
An OpenEoX Shell Producer SHOULD NOT publish serial numbers of individual devices in a document meant for a wider
audience than the owner of these devices.
An OpenEoX Shell Consumer that matches an inventory against OpenEoX Shell information SHOULD NOT disclose the
inventory, for example by sending its identifiers to a remote service, without the consent of the owner of the inventory.

---

# 9. Conformance<a id='conformance'></a>

The single subsection of this section lists the conformance targets and clauses.
The clauses directly corresponding to the targets are listed in separate sub-subsections of the target list subsection.

> The order in which targets, and their corresponding clauses appear is somewhat arbitrary as there is
> no natural order on such diverse roles participating in the EoX exchanging ecosystem.

## 9.1 Conformance Targets<a id='conformance-targets'></a>

This document defines requirements for the file format and for certain software components that interact with it.
The entities ("conformance targets") for which this document defines requirements are:

- **Shell Information**: Statements of life cycle information for identified products in the format defined by this document.
- **Producer**: A program which emits output in the OpenEoX Shell format.
- **Consumer**: A program that reads and interprets Shell Information.
- **Viewer**: A Consumer that reads Shell Information and displays its statements with the products they apply to.
- **Matcher**: A Consumer that finds the statements for a product given by one of its identifiers.
- **Validator Basic**: A program that reads a JSON object and checks it against the JSON schema and performs mandatory tests.
- **Validator Extended**: A Validator Basic that additionally performs recommended tests.
- **Validator Full**: A Validator Extended that additionally performs informative tests.
- **Library**: A library that implements OpenEoX Shell data capabilities.
- **Library with Basic Validation**: A Library that also satisfies the conformance target "Validator Basic".
- **Library with Extended Validation**: A Library that also satisfies the conformance target "Validator Extended".
- **Library with Full Validation**: A Library that also satisfies the conformance target "Validator Full".
- **Differ**: A program that compares Shell Information and calculates the changes.
- **Comparator**: A program that compares two revisions of Shell Information and returns the newer one.
- **Sorter**: A program that sorts Shell Information from newest to oldest or vice versa.

When advertising or mentioning the conformance targets, they SHOULD be prefixed with "OpenEoX Shell" to avoid ambiguity
as other parts of the OpenEoX specification define similar conformance targets.
For example, a "Viewer" from this specification SHALL be called "OpenEoX Shell Viewer".

### 9.1.1 Conformance Clause 1: Shell Information<a id='conformance-clause-1-shell-information'></a>

A text file or data stream satisfies the "Shell Information" conformance profile if it:

- conforms to the syntax and semantics defined in section [4.1.5](#format-validation).
- conforms to the syntax and semantics defined in section [4.1.6](#date-and-time).
- conforms to the syntax and semantics defined in section [6](#schema-elements).
- does not fail any mandatory test defined in section [7.1](#mandatory-tests).
- contains in each statement OpenEoX Core information that satisfies the "EoX Core Information" conformance profile
  of \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\].

### 9.1.2 Conformance Clause 2: Producer<a id='conformance-clause-2-producer'></a>

A program satisfies the "Producer" conformance profile if the program:

- produces output in the OpenEoX Shell format, according to the conformance profile "Shell Information".
- satisfies those normative requirements in section [6](#schema-elements) and
  [8](#safety-security-and-data-protection) that are designated as applying to OpenEoX Shell Producers.
- satisfies the "Producer" conformance profile of \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\] for the OpenEoX Core information it emits.

### 9.1.3 Conformance Clause 3: Consumer<a id='conformance-clause-3-consumer'></a>

A processor satisfies the "Consumer" conformance profile if the processor:

- reads Shell Information and interprets it according to the semantics defined in section [6](#schema-elements).
- satisfies those normative requirements in section [6](#schema-elements) and
  [8](#safety-security-and-data-protection) that are designated as applying to OpenEoX Shell Consumers.
- satisfies the "Consumer" conformance profile of \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\] for the OpenEoX Core information it reads.

### 9.1.4 Conformance Clause 4: Viewer<a id='conformance-clause-4-viewer'></a>

A viewer satisfies the "Viewer" conformance profile if the viewer fulfills the following two groups of requirements:

The viewer:

- satisfies the "Consumer" conformance profile.
- satisfies the "Viewer" conformance profile of \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\] for the OpenEoX Core information of each statement.
- satisfies the normative requirements given below.

The viewer:

- MUST display the title, the publisher name, the version, and the current release date of the document.
- MUST display for each statement the name, vendor, and version of each product it applies to.
- MUST indicate for a product without version that the statement applies to the product as such, in all its versions.
- SHOULD display the relationships of a product, and for a relationship with a document URL that the target is a product of another document.

> A tool MAY provide an option to display the identifiers of a product.

### 9.1.5 Conformance Clause 5: Matcher<a id='conformance-clause-5-matcher'></a>

A program satisfies the "Matcher" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- provides a function that takes one or more identifiers of the kinds of the product identification helper (see
  [6.1.2.4](#product-property---product-identification-helper)) and returns each statement that applies to a product with
  an identical identifier, together with that product.
- reports which identifiers matched no product.

A Matcher MAY provide further matching algorithms, for example CPE name matching or the matching of PURLs without
qualifiers, if it indicates for each result which algorithm produced it.

### 9.1.6 Conformance Clause 6: Validator Basic<a id='conformance-clause-6-validator-basic'></a>

A program satisfies the "Validator Basic" conformance profile if the program:

- reads JSON objects and performs a check against the JSON schema.
- performs all mandatory tests as given in section [7.1](#mandatory-tests).
- performs all mandatory tests of \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\] on the OpenEoX Core information of each statement.
- does not change the Shell Information.

A Validator Basic MAY provide one or more additional functions:

- Only run one or more selected mandatory tests.
- Apply quick fixes as specified in the standard.
- Apply additional quick fixes as implemented by the vendor.

### 9.1.7 Conformance Clause 7: Validator Extended<a id='conformance-clause-7-validator-extended'></a>

A Validator Basic satisfies the "Validator Extended" conformance profile if the Validator Basic:

- satisfies the "Validator Basic" conformance profile.
- additionally performs all recommended tests as given in section [7.2](#recommended-tests).
- additionally performs all recommended tests of \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\] on the OpenEoX Core information of each statement.
- provides a function that allows to specify tests for which test results of warning are reported as error.

A Validator Extended MAY provide an additional function to only run one or more selected recommended tests.

### 9.1.8 Conformance Clause 8: Validator Full<a id='conformance-clause-8-validator-full'></a>

A Validator Extended satisfies the "Validator Full" conformance profile if the Validator Extended:

- satisfies the "Validator Extended" conformance profile.
- additionally performs all informative tests as given in section [7.3](#informative-tests).
- additionally performs all informative tests of \[[OpenEoX-Core-v1.0](#OpenEoX-Core-v1.0)\] on the OpenEoX Core information of each statement.
- provides a function that allows to specify tests for which test results of information are reported as warning.
- provides a function that allows to specify tests for which test results of information are reported as error.

A Validator Full MAY provide an additional function to only run one or more selected informative tests.

### 9.1.9 Conformance Clause 9: Library<a id='conformance-clause-9-library'></a>

A library satisfies the "Library" conformance profile if the library:

- implements all elements as data structures conforming to the syntax and semantics defined in sections
  [4.1.5](#format-validation), [4.1.6](#date-and-time) and [6](#schema-elements).
- checks all elements according to the patterns provided in the JSON schema.
- has a function that reads Shell Information into the data structure from a
  - file system.
  - URL.
  - data stream.
- provides function for sorting the keys and sorts the keys automatically on output.
- has a function that outputs the data structure as Shell Information
  - on the file system.
  - as string.
  - into a data stream.
- provides a function that returns the statement that applies to a given product ID.

The library MAY implement an option to retrieve the keys unsorted.

### 9.1.10 Conformance Clause 10: Library with Basic Validation<a id='conformance-clause-10-library-with-basic-validation'></a>

A Library satisfies the "Library with Basic Validation" conformance profile if the Library:

- satisfies the "Library" conformance profile.
- satisfies the "Validator Basic" conformance profile.
- validates the Shell Information before output according to the "Validator Basic" and
  presents the validation result accordingly.
- provides a function to validate the data structure in its current state according to the "Validator Basic"
  and presents the validation result accordingly.

A Library does not satisfy the "Library with Basic Validation" conformance profile if the Library uses an external
library or program for the "Validator Basic" part and does not enforce its presence.

### 9.1.11 Conformance Clause 11: Library with Extended Validation<a id='conformance-clause-11-library-with-extended-validation'></a>

A Library satisfies the "Library with Extended Validation" conformance profile if the Library:

- satisfies the "Library" conformance profile.
- satisfies the "Validator Extended" conformance profile.
- validates the Shell Information before output according to the "Validator Extended" and
  presents the validation result accordingly.
- provides a function to validate the data structure in its current state according to the "Validator Extended"
  and presents the validation result accordingly.

A Library does not satisfy the "Library with Extended Validation" conformance profile if the Library uses an external
library or program for the "Validator Extended" part and does not enforce its presence.

### 9.1.12 Conformance Clause 12: Library with Full Validation<a id='conformance-clause-12-library-with-full-validation'></a>

A Library satisfies the "Library with Full Validation" conformance profile if the Library:

- satisfies the "Library" conformance profile.
- satisfies the "Validator Full" conformance profile.
- validates the Shell Information before output according to the "Validator Full" and
  presents the validation result accordingly.
- provides a function to validate the data structure in its current state according to the "Validator Full" and
  presents the validation result accordingly.

A Library does not satisfy the "Library with Full Validation" conformance profile if the Library uses an external
library or program for the "Validator Full" part and does not enforce its presence.

### 9.1.13 Conformance Clause 13: Differ<a id='conformance-clause-13-differ'></a>

A program satisfies the "Differ" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- calculates the difference between two Shell Information JSON objects and presents it as JSON Diff.

A Differ MAY choose to make that information also available in other data formats.

> A Differ that matches products and statements by their product IDs presents the changes of life cycles per product
> rather than per position in a list.

### 9.1.14 Conformance Clause 14: Comparator<a id='conformance-clause-14-comparator'></a>

A program satisfies the "Comparator" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- provides a function to compare two revisions `a` and `b` of the same document, identified by the namespace of the
  publisher and the ID of the tracking, based on their version `/document/tracking/version` and returns:
  - `-1` if the version of `a` is lower than the version of `b`
  - `0` if the versions are equal
  - `1` if the version of `a` is higher than the version of `b`
- provides a function to compare two such revisions `a` and `b` and returns:
  - `b` if the version of `a` is lower than the version of `b`
  - `a` otherwise
- compares the versions as defined for the version type (`version_t`) in \[[CSAF-v2.1](#CSAF-v2.1)\].
- reports an error instead of a result if `a` and `b` are not revisions of the same document.

A Comparator MAY choose to make that information also available in other data formats.

### 9.1.15 Conformance Clause 15: Sorter<a id='conformance-clause-15-sorter'></a>

A program satisfies the "Sorter" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- provides a function to sort an arbitrary number of Shell Information objects by their current release date
  `/document/tracking/current_release_date` descending (default).
- provides a function to sort an arbitrary number of Shell Information objects by their current release date ascending.
- takes timezones into account.

A Sorter MAY choose to make that information also available in other data formats.

---

# Annex A. License, Document Status and Notices<a id='annex-a'></a>

(This annex forms an integral part of this Specification.)

## A.1 Document Status<a id='document-status'></a>

This document was last revised or approved by the OASIS OpenEoX TC on the above date. The level of approval is also listed above. Check the "Latest version" location noted above for possible later revisions of this document. Any other numbered Versions and other technical work produced by the Technical Committee (TC) are listed at <https://groups.oasis-open.org/communities/tc-community-home2?CommunityKey=26350f39-9c7b-4bf2-a422-018dc7d3f5aa>.

TC members should send comments on this document to the TC's email list. Others should send comments to the TC's public comment list, after subscribing to it by following the instructions at the "Send A Comment" button on the TC's web page at <https://www.oasis-open.org/committees/openeox/>.

NOTE: any machine-readable content (Computer Language Definitions) declared Normative for this Work Product is provided in separate plain text files. In the event of a discrepancy between any such plain text file and display content in the Work Product's prose narrative document(s), the content in the separate plain text file prevails.

## A.2 License and Notices<a id='license-and-notices'></a>

<!-- Required section. Do not modify. -->

Copyright &copy; OASIS Open 2026. All Rights Reserved.

All capitalized terms in the following text have the meanings assigned to them in the OASIS Intellectual Property Rights Policy (the "OASIS IPR Policy"). The full Policy, which governs the licensure of this document, may be found at the OASIS website: [[https://www.oasis-open.org/policies-guidelines/ipr/](https://www.oasis-open.org/policies-guidelines/ipr/)]

This document and translations of it may be copied and furnished to others, and derivative works that comment on or otherwise explain it or assist in its implementation may be prepared, copied, published, and distributed, in whole or in part, without restriction of any kind, provided that the above copyright notice and this section are included on all such copies and derivative works. However, this document itself may not be modified in any way, including by removing the copyright notice or references to OASIS, except as needed for the purpose of developing any document or deliverable produced by an OASIS Technical Committee (in which case the rules applicable to copyrights, as set forth in the OASIS IPR Policy, must be followed) or as required to translate it into languages other than English.

The limited permissions granted above are perpetual and will not be revoked by OASIS or its successors or assigns, as provided in the OASIS IPR Policy.

This document is provided under the “Non-Assertion” IPR mode that was chosen when the project was established, as defined in the IPR Policy. For information on whether any patents have been disclosed that may be essential to implementing this document, and any offers of patent licensing terms, please refer to the Intellectual Property Rights section of the project’s web page ([https://www.oasis-open.org/committees/openeox/ipr.php](https://www.oasis-open.org/committees/openeox/ipr.php)).

This document and the information contained herein is provided on an "AS IS" basis and OASIS DISCLAIMS ALL WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO ANY WARRANTY THAT THE USE OF THE INFORMATION HEREIN WILL NOT INFRINGE ANY OWNERSHIP RIGHTS OR ANY IMPLIED WARRANTIES OF MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE. OASIS AND ITS MEMBERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPECIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THIS DOCUMENT OR ANY PART THEREOF.

As stated in the OASIS IPR Policy, the following three paragraphs in brackets apply to OASIS Standards Final Deliverable documents (Committee Specifications, OASIS Standards, or Approved Errata).

OASIS requests that any OASIS Party or any other party that believes it has patent claims that would necessarily be infringed by implementations of this OASIS Standards Final Deliverable, to notify OASIS TC Administrator and provide an indication of its willingness to grant patent licenses to such patent claims in a manner consistent with the IPR Mode of the OASIS Technical Committee that produced this deliverable.

OASIS invites any party to contact the OASIS TC Administrator if it is aware of a claim of ownership of any patent claims that would necessarily be infringed by implementations of this OASIS Standards Final Deliverable by a patent holder that is not willing to provide a license to such patent claims in a manner consistent with the IPR Mode of the OASIS Technical Committee that produced this OASIS Standards Final Deliverable. OASIS may include such claims on its website, but disclaims any obligation to do so.

OASIS takes no position regarding the validity or scope of any intellectual property or other rights that might be claimed to pertain to the implementation or use of the technology described in this OASIS Standards Final Deliverable or the extent to which any license under such rights might or might not be available; neither does it represent that it has made any effort to identify any such rights. Information on OASIS' procedures with respect to rights in any document or deliverable produced by an OASIS Technical Committee can be found on the OASIS website. Copies of claims of rights made available for publication and any assurances of licenses to be made available, or the result of an attempt made to obtain a general license or permission for the use of such proprietary rights by implementers or users of this OASIS Standards Final Deliverable, can be obtained from the OASIS TC Administrator. OASIS makes no representation that any information or list of intellectual property rights will at any time be complete, or that any claims in such list are, in fact, Essential Claims.

The name "OASIS" is a trademark of OASIS, the owner and developer of this document, and should be used only to refer to the organization and its official outputs. OASIS welcomes reference to, and implementation and use of, its documents, while reserving the right to enforce its marks against misleading uses. Please see [https://www.oasis-open.org/policies-guidelines/trademark/](https://www.oasis-open.org/policies-guidelines/trademark/) for guidance.

---

# Annex B. References<a id='references'></a>

(This annex forms an integral part of this Specification.)

This section contains the normative and informative references that are used in this document.

Normative references are specific (identified by date of publication and/or edition number or version number) and Informative references are either specific or non-specific. For specific references, only the cited version applies. For non-specific references, the latest version of the reference document (including any amendments) applies. While any hyperlinks included in this section were valid at the time of publication, OASIS cannot guarantee their long term validity.

## B.1 Normative References<a id='normative-references'></a>

The following documents are referenced in such a way that some or all of their content constitutes requirements of this document.

**\[**<span id="CSAF-v2.1" class="anchor"></span>**CSAF-v2.1\]** _Common Security Advisory Framework Version 2.1_. Edited by Stefan Hagen and Thomas Schmidt. 09 November 2026. OASIS Committee Specification 01. https://docs.oasis-open.org/csaf/csaf/v2.1/cs01/csaf-v2.1-cs01.html. Latest stage: https://docs.oasis-open.org/csaf/csaf/v2.1/csaf-v2.1.html.

**\[**<span id="ECMA-262" class="anchor"></span>**ECMA-262\]** _ECMAScript® 2024 Language Specification_, ECMA-262, 15th edition, June 2024, <https://262.ecma-international.org/15.0/>

**\[**<span id="ISO8601-1" class="anchor"></span>**ISO8601-1\]** _Date and time — Representations for information interchangePart 1: Basic rules_, International Standard, ISO 8601-1:2019(E), February 25, 2019, <https://www.iso.org/standard/70907.html>.

**\[**<span id="JSON-Schema-Core" class="anchor"></span>**JSON-Schema-Core\]** _JSON Schema: A Media Type for Describing JSON Documents_, draft-bhutton-json-schema-00, December 2020, <https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-00>.

**\[**<span id="JSON-Schema-Validation" class="anchor"></span>**JSON-Schema-Validation\]** _JSON Schema Validation: A Vocabulary for Structural Validation of JSON_, draft-bhutton-json-schema-validation-00, December 2020, <https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00>.

**\[**<span id="JSON-Hyper-Schema" class="anchor"></span>**JSON-Hyper-Schema\]** _JSON Hyper-Schema: A Vocabulary for Hypermedia Annotation of JSON_, draft-handrews-json-schema-hyperschema-02, September 2019, <https://json-schema.org/draft/2019-09/json-schema-hypermedia.html>.

**\[**<span id="Relative-JSON-Pointers" class="anchor"></span>**Relative-JSON-Pointers\]** _Relative JSON Pointers_, draft-bhutton-relative-json-pointer-00, December 2020, <https://datatracker.ietf.org/doc/html/draft-bhutton-relative-json-pointer-00>.

**\[**<span id="OpenEoX-Core-v1.0" class="anchor"></span>**OpenEoX-Core-v1.0\]** _OpenEoX Core Schema Version 1.0_. Edited by Jautau White, Stefan Hagen, and Thomas Schmidt. 16 December 2026. OASIS Committee Specification Draft 02. https://docs.oasis-open.org/openeox/eox-core/v1.0/csd02/eox-core-v1.0-csd02.html. Latest stage: https://docs.oasis-open.org/openeox/eox-core/v1.0/eox-core-v1.0.html.

**\[**<span id="RFC2119" class="anchor"></span>**RFC2119\]** Bradner, S., "Key words for use in RFCs to Indicate Requirement Levels", BCP 14, RFC 2119, DOI 10.17487/RFC2119, March 1997, <https://www.rfc-editor.org/info/rfc2119>.

**\[**<span id="RFC3339" class="anchor"></span>**RFC3339\]** Klyne, G. and C. Newman, "Date and Time on the Internet: Timestamps", RFC 3339, DOI 10.17487/RFC3339, July 2002, <https://www.rfc-editor.org/info/rfc3339>.

**\[**<span id="RFC4180" class="anchor"></span>**RFC4180\]** Shafranovich, Y., "Common Format and MIME Type for Comma-Separated Values (CSV) Files", RFC 4180, DOI 10.17487/RFC4180, October 2005, <https://www.rfc-editor.org/info/rfc4180>.

**\[**<span id="RFC7230" class="anchor"></span>**RFC7230\]** Roy T. Fielding and Julian Reschke, "Hypertext Transfer Protocol (HTTP/1.1): Message Syntax and Routing", RFC 7230, DOI 10.17487/RFC7230, June 2014, <https://www.rfc-editor.org/info/rfc7230>.

**\[**<span id="RFC7464" class="anchor"></span>**RFC7464\]** Williams, N., "JavaScript Object Notation (JSON) Text Sequences", RFC 7464, DOI 10.17487/RFC7464, February 2015, <https://www.rfc-editor.org/info/rfc7464>.

**\[**<span id="RFC8174" class="anchor"></span>**RFC8174\]** Leiba, B., "Ambiguity of Uppercase vs Lowercase in RFC 2119 Key Words", BCP 14, RFC 8174, DOI 10.17487/RFC8174, May 2017, <https://www.rfc-editor.org/info/rfc8174>.

**\[**<span id="RFC8259" class="anchor"></span>**RFC8259\]** T. Bray, Ed., "The JavaScript Object Notation (JSON) Data Interchange Format", RFC 8259, DOI 10.17487/RFC8259, December 2017, <https://www.rfc-editor.org/info/rfc8259>.

**\[**<span id="RFC9562" class="anchor"></span>**RFC9562\]** Davis, K., Peabody, B., and P. Leach, "Universally Unique IDentifiers (UUIDs)", RFC 9562, DOI 10.17487/RFC9562, May 2024, <https://www.rfc-editor.org/info/rfc9562>.

**\[**<span id="SPDX301" class="anchor"></span>**SPDX301\]** _The System Package Data Exchange® (SPDX®) Specification Version 3.0.1_, Linux Foundation and its Contributors, 2024, <https://spdx.github.io/spdx-spec/>.

## B.2 Informative References<a id='informative-references'></a>

The following referenced documents are not required for the application of this document but may assist the reader with regard to a particular subject area.

**\[**<span id="CPE-2.3" class="anchor"></span>**CPE-2.3\]** Cheikes, B., Waltermire, D., and K. Scarfone, _Common Platform Enumeration: Naming Specification Version 2.3_, NIST Interagency Report 7695, August 2011, <https://doi.org/10.6028/NIST.IR.7695>.

**\[**<span id="PURL" class="anchor"></span>**PURL\]** _Package URL (PURL) specification_, <https://github.com/package-url/purl-spec>.


# Appendix 1. Acknowledgments<a id='acknowledgments'></a>

(This appendix does not form an integral part of this Specification and is informational.)

The following individuals were members of the OASIS OpenEoX Technical Committee during the creation of this specification and their contributions are gratefully acknowledged:

## Leadership<a id='leadership'></a>

The following individuals have had significant leadership positions during the development of this document, not just this version of the document, and they are gratefully acknowledged:

- Chairs:
  - Co-Chair, Justin Murphy (justin.murphy@cisa.dhs.gov), [DHS Cybersecurity and Infrastructure Security Agency (CISA)](https://www.cisa.gov)
  - Co-Chair, Omar Santos (osantos@cisco.com), [Cisco Systems](https://cisco.com/)

- Secretaries:
  - Secretary, Stefan Hagen (stefan@hagen.link), [Individual](https://stefan-hagen.website/)

- Editors
  - Editor, Jautau White (jaywhite@microsoft.com), [Microsoft Corporation](https://microsoft.com/)
  - Editor, Stefan Hagen (stefan@hagen.link), [Individual](https://stefan-hagen.website/)
  - Editor, Thomas Schmidt (thomas.schmidt@bsi.bund.de), [Federal Office for Information Security (BSI) Germany](https://www.bsi.bund.de/)

## Special Thanks<a id='special-thanks'></a>

The following individuals have made substantial contributions to this document, not just this version of the document, and their contributions are gratefully acknowledged:

- \< Will be filled in at CS01 \>

## Participants<a id='participants'></a>

The following individuals were members of this committee during the creation of this document, not just this version of the document, and their contributions are gratefully acknowledged:

- \< Will be filled in at CS01 \>

---

# Appendix 2. Changes From Previous Version<a id='changes-from-previous-version'></a>

(This appendix does not form an integral part of this Specification and is informational.)

N/A.


## Revision History<a id='revision-history'></a>

Revision tracking is publicly available in the [version control system](https://github.com/oasis-tcs/openeox/commits/main).

---
