
// Passthrough conf: this template owns all layout; pandoc keyword args are accepted
// but ignored — the positional arg (doc body) is what we use.
#let conf(..args) = args.pos().first()


// ── Shared OASIS brand (typography, code, headings, tables, …) ────────────────

#import "../etc/oasis.typ": oasis-setup

// ── Page layout (per-spec) ────────────────────────────────────────────────────

#set page(
  paper: "a4",
  margin: (top: 2cm, bottom: 2cm, left: 1cm, right: 1cm),
  header: align(center, text(size: 10pt)[Standards Track Work Product]),
  footer: context grid(
    inset: (top: 0.4em),
    stroke: (top: 0.5pt),
    columns: (1fr, 2fr, 1fr),
    align: (left + horizon, center + horizon, right + horizon),
    text(size: 8pt)[eox-shell-v1.0-csd01],
    text(size: 8pt)[Copyright © OASIS Open 2026. All Rights Reserved.],
    text(size: 8pt)[15 March 2026 — Page #counter(page).display()
      of #counter(page).final().first()],
  ),
)

// Language (font and base size come from oasis-setup)
#set text(lang: "en")

// ── Apply OASIS brand + pandoc passthrough ────────────────────────────────────

#show: oasis-setup
#show: doc => conf(
  sectionnumbering: none,
  pagenumbering: none,
  cols: 1,
  doc,
)

#set heading(numbering: (..nums) => {
  let n = nums.pos()
  let base = numbering("1.1", ..n)
  if n.len() == 1 { base + "." } else { base }
})
#show raw: set text(size: 0.85em)
#box(image("images/OASISLogo-v3.0.png"))

#heading(level: 1, outlined: false, numbering: none)[OpenEoX Shell
Schema Version 1.0]
<openeox-shell-schema-version-1-0>
#heading(level: 2, outlined: false, numbering: none)[Committee
Specification Draft 01]
<committee-specification-draft-01>
#heading(level: 2, outlined: false, numbering: none)[15 March 2026]
<15-march-2026>
#heading(level: 3, outlined: false, numbering: none)[This Stage]
<this-stage>
https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/eox-shell-v1.0-csd01.md
(Authoritative) \
https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/eox-shell-v1.0-csd01.html
\
https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/eox-shell-v1.0-csd01.pdf

#heading(level: 3, outlined: false, numbering: none)[Previous Stage]
<previous-stage>
N/A

#heading(level: 3, outlined: false, numbering: none)[Latest Stage]
<latest-stage>
https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/eox-shell-v1.0.md
(Authoritative) \
https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/eox-shell-v1.0.html
\ https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/eox-shell-v1.0.pdf

#heading(level: 3, outlined: false, numbering: none)[Technical
Committee]
<technical-committee>
#link("https://www.oasis-open.org/tc-openeox/")[OASIS OpenEoX TC]

#heading(level: 3, outlined: false, numbering: none)[Chairs]
<chairs>
Justin Murphy (justin.murphy\@cisa.dhs.gov),
#link("https://www.cisa.gov")[DHS Cybersecurity and Infrastructure Security Agency (CISA)]
\ Omar Santos (osantos\@cisco.com),
#link("https://cisco.com/")[Cisco Systems]

#heading(level: 3, outlined: false, numbering: none)[Secretaries]
<secretaries>
Stefan Hagen (stefan\@hagen.link),
#link("https://stefan-hagen.website/")[Individual]

#heading(level: 3, outlined: false, numbering: none)[Editors]
<editors>
Jautau White (jaywhite\@microsoft.com),
#link("https://microsoft.com/")[Microsoft Corporation] \ Stefan Hagen
(stefan\@hagen.link), #link("https://stefan-hagen.website/")[Individual]
\ Thomas Schmidt (thomas.schmidt\@bsi.bund.de),
#link("https://www.bsi.bund.de/")[Federal Office for Information Security (BSI) Germany]

#heading(level: 3, outlined: false, numbering: none)[Additional
Artifacts]
<additional-artifacts>
This prose specification is one component of a Work Product that also
includes:

- OpenEoX Shell JSON schema:
  https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/schema/eox-shell.json.
  \ Latest stage:
  https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/schema/eox-shell.json.
- OpenEoX Meta JSON schema:
  https:/\/docs.oasis-open.org/openeox/eox-core/v1.0/csd01/schema/meta.json.
  \ Latest stage:
  https:/\/docs.oasis-open.org/openeox/eox-core/v1.0/schema/meta.json.

#heading(level: 3, outlined: false, numbering: none)[Declared JSON
namespaces]
<declared-json-namespaces>
- #link("https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/eox-shell.json")
- #link("https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/meta.json")

#heading(level: 3, outlined: false, numbering: none)[Abstract]
<abstract>
The OpenEoX Shell Schema defines the shell schemata for the OpenEoX
unified machine-readable approach to managing and sharing General
Availability (GA), End-of-Sales (EoS), End-of-Life (EoL), and
End-of-Security-Support (EoSSec) information for commercial and open
source software and hardware.

#heading(level: 3, outlined: false, numbering: none)[Citation Format]
<citation-format>
When referencing this document, the following citation format should be
used:

#strong[\[EoX-Shell-v1.0\]]

#emph[OpenEoX Shell Schema Version 1.0]. Edited by Jautau White, Stefan
Hagen, and Thomas Schmidt. 15 March 2026. OASIS Committee Specification
Draft 01.
https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/eox-shell-v1.0-csd01.html.
\ Latest stage:
https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/eox-shell-v1.0.html

#heading(level: 3, outlined: false, numbering: none)[Related Work]
<related-work>
This document replaces or supersedes:

N/A

This document is related to:

N/A

#heading(level: 2, outlined: false, numbering: none)[License, Document
Status, and Notices]
<license-document-status-and-notices>
Copyright © OASIS Open 2026. All Rights Reserved.

For license and copyright information, and complete status, please see
#link(<annex-a>)[Annex A] which contains the License, Document Status
and Notices.

#pagebreak(weak: true)
// set channels.typst.toc-dots: true in nide.yaml to add dot leaders
#show outline.entry: set outline.entry(fill: none)
#outline(title: "Table of Contents", depth: 2)
#pagebreak(weak: true)
= Scope
<scope>
TBC

#pagebreak(weak: true)
= Definitions and Acronyms
<definitions-and-acronyms>
== Abbreviations and Acronyms
<abbreviations-and-acronyms>
This document uses the following abbreviations and acronyms:

- EoL: End-of-Life. \
- EoS: End-of-Sales. \
- EoSSec: End-of-Security-Support.
- EoX: End-of-X.
- GA: General Availability.

== Definitions
<definitions>
=== Terms Defined Elsewhere
<terms-defined-elsewhere>
This document uses the following terms defined elsewhere:

/ ​Embedded Link \[CSAF-v2.1\]<def:embedded-link-csaf-v2-1>: syntactic
    construct which enables a message string to refer to a location
    mentioned in the document.
/ ​Empty Array\: \[CSAF-v2.1\]<def:empty-array-csaf-v2-1>: array that
    contains no elements, and so has a length of zero.
/ ​Empty Object \[CSAF-v2.1\]<def:empty-object-csaf-v2-1>: object that
    contains no properties.
/ ​Empty String \[CSAF-v2.1\]<def:empty-string-csaf-v2-1>: string that
    contains no characters, and so has a length of zero.
/ ​\(End) User \[CSAF-v2.1\]<def:end-user-csaf-v2-1>: person who uses the
    information in a document to investigate, triage, or resolve
    results.
/ ​Product \[CSAF-v2.1\]<def:product-csaf-v2-1>: is any deliverable
    (e.g.~software, hardware, specification, or service) which can be
    referred to with a name. This applies regardless of the origin, the
    license model, or the mode of distribution of the deliverable.
/ ​Property \[CSAF-v2.1\]<def:property-csaf-v2-1>: attribute of an object
    consisting of a name and a value associated with the name.
/ ​Triage \[CSAF-v2.1\]<def:triage-csaf-v2-1>: decide whether a result
    indicates a problem that needs to be corrected.
/ ​User \[CSAF-v2.1\]<def:user-csaf-v2-1>: see end user.
/ ​Vendor \[CSAF-v2.1\]<def:vendor-csaf-v2-1>: the community, individual,
    or organization that created or maintains a product (including open
    source software and hardware providers).
/ ​White Space \[CSAF-v2.1\]<def:white-space-csaf-v2-1>: code point used
    to improve text readability or token separation as defined in
    section 12.2 of \[#link(<ECMA-262>)[ECMA-262]\].

=== Terms Defined in this Document
<terms-defined-in-this-document>
This document defines the following terms:

/ ​End-of-Life (EoL)<def:end-of-life-eol>: indicates the last day when
    the particular product (or the product version/release) is
    officially supported in any way by the vendor.
/ ​End-of-Sales (EoS)<def:end-of-sales-eos>: indicates the last day when
    a particular product (or the product version/release) may be ordered
    by customers from vendor sales channels.
/ ​End-of-Security-Support (EoSSec)<def:end-of-security-support-eossec>: indicates
    the last day when the vendor has committed to providing security
    remediations for the particular product (or the product
    version/release).
/ ​General Availability (GA)<def:general-availability-ga>: indicates the
    first day when the particular product (or the product
    version/release) is officially launched and made accessible to the
    general public or through its intended distribution channels.
/ ​Product Life Cycle<def:product-life-cycle>: describes for a product
    type (software, hardware, managed service and other deliverables)
    the model it can be associated with. It can contain definitions of
    various support models (different levels of maintenance) in
    association to the product versioning convention.
/ ​OpenEoX Core Basic Validator<def:openeox-core-basic-validator>: A
    program that reads a JSON object and checks it against the JSON
    schema and performs mandatory tests.
/ ​OpenEoX Core Comparator<def:openeox-core-comparator>: A program that
    compares OpenEoX Core Information and returns the newer one.
/ ​OpenEoX Core Consumer<def:openeox-core-consumer>: A program that reads
    and interprets OpenEoX Core Information.
/ ​OpenEoX Core Differ<def:openeox-core-differ>: A program that compares
    OpenEoX Core Information and calculates the changes.
/ ​OpenEoX Core Extended Validator<def:openeox-core-extended-validator>: A
    OpenEoX Core Basic Validator that additionally performs recommended
    tests.
/ ​OpenEoX Core Full Validator<def:openeox-core-full-validator>: A
    OpenEoX Core Extended Validator that additionally performs guidance
    tests.
/ ​OpenEoX Core Information<def:openeox-core-information>: An EoX
    information in the format defined by this document.
/ ​OpenEoX Core Library<def:openeox-core-library>: A library that
    implements OpenEoX Core data capabilities.
/ ​OpenEoX Core Library with Basic Validation<def:openeox-core-library-with-basic-validation>: A
    OpenEoX Core Library that also satisfies the conformance target
    "OpenEoX Core Basic Validator".
/ ​OpenEoX Core Library with Extended Validation<def:openeox-core-library-with-extended-validation>: A
    OpenEoX Core Library that also satisfies the conformance target
    "OpenEoX Core Extended Validator".
/ ​OpenEoX Core Library with Full Validation<def:openeox-core-library-with-full-validation>: A
    OpenEoX Core Library that also satisfies the conformance target
    "OpenEoX Core Full Validator".
/ ​OpenEoX Core Merger<def:openeox-core-merger>: A program that combines
    OpenEoX Core Information.
/ ​OpenEoX Core Producer<def:openeox-core-producer>: A program which
    emits output in the OpenEoX Core format.
/ ​OpenEoX Core Sorter<def:openeox-core-sorter>: A program that sorts
    OpenEoX Core Information from newest to oldest or vice versa.
/ ​Redactable Property<def:redactable-property>: property that
    potentially contains sensitive information that a OpenEoX Producer
    might wish to redact.
/ ​Taxonomy<def:taxonomy>: classification of product life cycle stages
    into a set of categories.

#pagebreak(weak: true)
= Document Conventions
<document-conventions>
== Key Words
<key-words>
The key words "#strong[MUST]", "#strong[MUST NOT]", "#strong[REQUIRED]",
"#strong[SHALL]", "#strong[SHALL NOT]", "#strong[SHOULD]",
"#strong[SHOULD NOT]", "#strong[RECOMMENDED]", "#strong[NOT
RECOMMENDED]", "#strong[MAY]", and "#strong[OPTIONAL]" in this document
are to be interpreted as described in BCP 14
\[#link(<RFC2119>)[RFC2119]\] \[#link(<RFC8174>)[RFC8174]\] when, and
only when, they appear in all capitals, as shown here.

== Typographical Conventions
<typographical-conventions>
Keywords defined by this specification use this `monospaced` font.

```
    Normative source code uses this paragraph style.
```

Some sections of this specification are illustrated with non-normative
examples introduced with "Example" or "Examples" like so:

#emph[Example 1:]#box()<typographical-conventions-eg-1>

```
    Informative examples also use this paragraph style but preceded by the text "Example(s)".
```

All examples in this document are informative only.

All other text is normative unless otherwise labeled e.g.~like the
following informative comment:

#quote(block: true)[
This is a pure informative comment that may be present, because the
information conveyed is deemed useful advice or common pitfalls learned
from implementer or operator experience and often given including the
rationale.
]

#pagebreak(weak: true)
= Introduction
<introduction>
== Design Considerations
<design-considerations>
The OpenEoX provides the vocabulary for exchanging standardized End-of-X
(EoX) life cycle data for any product. This includes, but is not limited
to hardware, software and specifications, as well as all
supplier-consumer relationships, services and offerings.

=== OpenEoX Architecture
<openeox-architecture>
The OpenEoX standard is architected as a modular three-layer framework:

==== OpenEoX Core
<openeox-core>
The OpenEoX Core specification contains the fundamental EoX life cycle
information elements and is designed to be imported by other standards
or integrated directly into product responses. The Core schema
establishes one part of the essential data elements required for any EoX
statement:

#strong[Required fields:]

- `end_of_life`: The definitive timestamp when all vendor support ceases
- `end_of_security_support`: The critical timestamp when security
  remediation commitments end
- `last_updated`: The timestamp tracking for data freshness and change
  management

Optionally, the standard also conveys additional life cycle events.

The core information can be provided independently when the product
context is available through other means, such as SNMP responses, HTTPS
API responses.

==== OpenEoX Shell (this specification)
<openeox-shell-this-specification>
The OpenEoX Shell specification provides the binding mechanism that
combines OpenEoX Core life cycle information to specific product
identifications. This combination is called an "OpenEoX statement" - a
complete, standalone representation of life cycle information for a
specific product. The Shell forms the standalone mode in OpenEoX,
enabling complete life cycle statements that can be processed
independently without external context.

==== OpenEoX API
<openeox-api>
The OpenEoX API specification addresses the distribution, discovery, and
consumption of OpenEoX Core and Shell data across vendor ecosystems and
consumer applications. The API specification defines standardized
endpoints, query mechanisms, and data exchange patterns that enable
automated integration.

=== Design Principles
<design-principles>
==== Standardization and Interoperability
<standardization-and-interoperability>
OpenEoX addresses the current industry challenge where vendors use
proprietary, inconsistent formats for communicating life cycle
information. By establishing a common JSON-based format, OpenEoX
enables:

- Automated processing and integration across vendor ecosystems
- Consistent interpretation of life cycle stages regardless of vendor
- Reduced operational overhead in managing multi-vendor environments
- Enhanced accuracy in infrastructure life cycle planning

==== Security-First Approach
<security-first-approach>
Recognition that End-of-Security-Support represents a critical
inflection point for infrastructure security has influenced the OpenEoX
design. The mandatory `end_of_security_support` field ensures that
security life cycle information is always available, supporting:

- Proactive vulnerability management planning
- Compliance with security frameworks requiring current support status
- Risk assessment for critical infrastructure components
- Automated alerting when security support approaches termination

=== Industry Applications
<industry-applications>
==== Vendor Perspectives
<vendor-perspectives>
#strong[OpenEoX enables vendors to:]

- Standardize EoX communication across all product lines and channels
- Reduce support inquiries related to life cycle confusion
- Demonstrate proactive customer stewardship through clear life cycle
  communication
- Support automated customer notification systems
- Facilitate integration with partner and reseller systems

==== Consumer Perspectives
<consumer-perspectives>
#strong[Organizations consuming OpenEoX information benefit through:]

- Automated discovery of life cycle status across multi-vendor
  environments
- Proactive planning for product refreshes and migrations
- Enhanced compliance reporting for security and regulatory frameworks
- Reduced operational risk from unexpected support terminations
- Streamlined asset management and inventory tracking

The OpenEoX architecture ensures that organizations can adopt OpenEoX in
a manner that aligns with their existing infrastructure and operational
models while preserving the ability to enhance integration over time.

=== Construction Principles
<construction-principles>
The OpenEoX Core specification describes a map for well-known named
transition events (like end-of-life) to dates. Producers use this
mapping to bind products to this minimal set of life cycle events.

Other schemata provide models to add the data needed for product
identification. Examples for such schemata are:

- OpenEoX Shell
- OpenEoX API
- integration into the product itself (for example via SNMP calls or
  HTTPS requests)
- integration into other standards (for example CSAF)

This separation provides consistent, interoperable, actionable,
structured, and validated life cycle information with the goal to offer
complete automation.

The chosen data format and version "JSON Schema Draft 2020-12"
\[#link(<JSON-Schema-Core>)[JSON-Schema-Core]\] allows validation and
delegation to providers of referenced schemata. The latter enables
separation of concerns as it allows other standards, specifications, and
product-specific implementations to import and reference the OpenEoX
Core schema. This enables consistency and interoperability across
different implementations.

The OpenEoX Core schema is defined at
#link("https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/core.json")

The schema elements and their expected usage patterns are detailed in
subsequent sections.

Linking and integration of the OpenEoX Core schema with product
identification schema information may lead to inconsistencies. The
producers of OpenEoX information items have to ensure the intended
semantics. For example, that life cycle dates are ordered logically.
Semantic validation is out of scope for this OpenEoX Core specification.

The OpenEoX Core schema is designed to be self-contained with minimal
external dependencies, utilizing only:

/ \[#link(<RFC3339>)[RFC3339]\]: Date and time format specification for
    timestamp representation
/ \[#link(<JSON-Schema-Core>)[JSON-Schema-Core]\]: Schema validation and
    structure definition

OpenEoX information items SHOULD only contain members where the value is
an OpenEoX life cycle date. The use of placeholders or `null` values is
discouraged and any compliant OpenEoX implementation SHOULD ignore such
members.

#quote(block: true)[
In combination, these two preceding requirements maximize clarity and
simplify automation.
]

OpenEoX information items SHOULD NOT contain additional properties in
themselves or as part of referenced schema instances. Suggestions for
new fields or values SHOULD be made through issues in the TC's GitHub.
The JSON schemas defined in this standard do not allow the use of
additional properties and custom keywords.

#quote(block: true)[
The standardized fields allow for scalability across different issuing
parties and dramatically reduce the human effort and need for dedicated
parsers as well as other tools on the side of the consuming parties.
]

=== Format Validation
<format-validation>
The JSON schema 2020-12 dialect per default uses the `format` keyword
just as annotation. To be able to ensure that the format constraints are
validated as intended, the following metaschema is defined.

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

#quote(block: true)[
All vocabularies that can be used are defined in this metaschema as JSON
schema 2020-12 dialect has the rule of non-inheritability of
vocabularies.
]

It is then consequently used in all JSON schemas defined in this
standard and replaces the reference to the JSON schema 2020-12.

```
  {
    "$schema": "https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/meta.json",
    // ...
  }
```

The format validation is enforced by setting the corresponding
vocabulary as required.

#quote(block: true)[
If a library used to parse, modify or create OpenEoX content is unable
to deal with this meta schema, it could reach the objective by
interpreting the schema as JSON schema 2020-12 dialect and enforcing the
format validation via its implementation.
]

=== Date and Time
<date-and-time>
This standard uses the `date-time` format as defined in JSON Schema
Draft 2020-12 Section 7.3.1. In accordance with
\[#link(<RFC3339>)[RFC3339]\] and \[#link(<ISO8601-1>)[ISO8601-1]\], the
following rules apply:

- The letter `T` separating the date and time SHALL be upper case.
- The separator between date and time MUST be the letter `T`.
- The letter `Z` indicating the timezone UTC SHALL be upper case.
- Fractions of seconds are allowed as specified in the standards
  mentioned above with the full stop (`.`) as separator.
- Empty timezones MUST NOT be used.
- The ABNF of \[#link(<RFC3339>)[RFC3339]\], section 5.6 applies.

In contrast to the aforementioned standards, leap seconds MUST NOT be
used.

#quote(block: true)[
While a full support of \[#link(<RFC3339>)[RFC3339]\] would be
preferred, significant challenges have been mentioned by implementers as
most libraries are lacking the support for leap seconds. To ensure
interoperability, the decision was made to prohibit leap seconds.
]

== Changes From the Previous Version
<changes-from-the-previous-version>
The list of changes from the previous version and any revision history
can be found in #link(<revision-history>)[Appendix 2].

#pagebreak(weak: true)
= Taxonomy
<taxonomy>
The following subsections describe the taxonomy defining and explaining
all terms the standard is built upon.

== End-of-Life
<end-of-life>
The End-of-Life (EoL) indicates the last day when the particular product
(or the product version/release) is officially supported in any way by
the vendor. After this date there shouldn't be more development, updates
or any type of support expected from the vendor. The existing customers
are also impacted by this product life cycle stage and should consider
migration to the still supported product version or release.

== End-of-Sales
<end-of-sales>
The End-of-Sales (EoS) indicates the last day when a particular product
(or the product version/release) may be ordered by customers from vendor
sales channels. After this date, the product is no longer for sale.
However, there might be other sources where the product is still
available. Once the product reaches the EoS life cycle stage, it may
still be supported by the vendor, based on the official or dedicated
vendor life cycle model for this product, for existing customers. The
implications for existing customers regarding license renewals, updates,
upgrades to newer versions or ongoing technical support can vary
depending on the vendor's specific policies.

== End-of-Security-Support
<end-of-security-support>
The End-of-Security-Support (EoSSec) indicates the last day when the
vendor has committed to providing security remediations for the
particular product (or the product version/release).

== General Availability
<general-availability>
The General Availability (GA) indicates the first day when the
particular product (or the product version/release) is officially
launched and made accessible to the general public or through its
intended distribution channels.

== Product
<product>
Product is any deliverable (e.g.~software, hardware, specification, or
service) which can be referred to with a name. This applies regardless
of the origin, the license model, or the mode of distribution of the
deliverable.

== Product Life Cycle
<product-life-cycle>
Every product type (software, hardware, managed service and other
deliverables) can be associated with a life cycle model. It can contain
definitions of various support models (different levels of maintenance)
in association to the product versioning convention. The life cycle
support model can be dynamic and may change over time, from the
product's initial release (General Availability) to its discontinuation
(End-of-Life). During the product life cycle, support models may switch
from one state to another and may even run in parallel to meet
individual requirements. Those requirements may depend on the product
type, the vendor offerings, as well as geographical related regulations.

== Vendor
<vendor>
Vendor refers to the community, individual, or organization that created
or maintains a product (software, hardware, managed service and other
deliverables). This includes, but is not limited to, open-source
software and hardware providers.

#pagebreak(weak: true)
= Schema Elements
<schema-elements>
TBC

== Definitions
<schema-elements---definitions>
TBC

== Properties
<properties>
TBC

=== Schema Property
<schema-property>
The OpenEoX Core Schema (`$schema`) of value type `string` and `const`
specifies the schema the JSON object must be valid against. The single
valid value for this `const` is:

```
  https://docs.oasis-open.org/openeox/v1.0/schema/shell.json
```

#quote(block: true)[
This value allows for tools to identify that a JSON document is meant to
be valid against this schema. Tools can use that to support users by
automatically checking whether the OpenEoX Core Object adheres to the
JSON schema identified by this URL.
]

#pagebreak(weak: true)
= Tests
<tests>
The following subsections list a number of tests which all will have a
short description and an excerpt of an example which fails the test.

== Mandatory Tests
<mandatory-tests>
Mandatory tests MUST NOT fail at a valid OpenEoX Shell Information. A
program MUST handle a test failure as an error.

== Recommended Tests
<recommended-tests>
Recommended tests SHOULD NOT fail at a valid OpenEoX Shell Information
without a good reason. Failing such a test does not make the OpenEoX
Shell Information invalid. These tests may include information about
features which are still supported but expected to be deprecated in a
future version of OpenEoX. A program MUST handle a test failure as a
warning.

== Informative Tests
<informative-tests>
Informative tests provide insights in common mistakes and bad practices.
They MAY fail at a valid OpenEoX Shell Information. It is up to the
issuing party to decide whether this was an intended behavior and can be
ignore or should be treated. These tests MAY include information about
recommended usage. A program MUST handle a test failure as a
information.

#pagebreak(weak: true)
= Safety, Security and Data Protection
<safety-security-and-data-protection>
All safety, security, and data protection requirements relevant to the
context in which OpenEoX information items are used MUST be translated
into, and consistently enforced through, OpenEoX implementations and
processes.

OpenEoX information items are based on JSON, thus the security
considerations of \[#link(<RFC8259>)[RFC8259]\] apply and are repeated
here as service for the reader:

#quote(block: true)[
Generally, there are security issues with scripting languages. JSON is a
subset of JavaScript but excludes assignment and invocation.

Since JSON's syntax is borrowed from JavaScript, it is possible to use
that language's `eval()` function to parse most JSON texts (but not all;
certain characters such as `U+2028 LINE SEPARATOR` and
`U+2029 PARAGRAPH SEPARATOR` are legal in JSON but not JavaScript). This
generally constitutes an unacceptable security risk, since the text
could contain executable code along with data declarations. The same
consideration applies to the use of eval()-like functions in any other
programming language in which JSON texts conform to that language's
syntax.
]

#pagebreak(weak: true)
= Conformance
<conformance>
The single subsection of this section lists the conformance targets and
clauses. The clauses directly corresponding to the targets are listed in
separate sub-subsections of the target list subsection.

#quote(block: true)[
The order in which targets, and their corresponding clauses appear is
somewhat arbitrary as there is no natural order on such diverse roles
participating in the EoX exchanging ecosystem.
]

== Conformance Targets
<conformance-targets>
This document defines requirements for the file format and for certain
software components that interact with it. The entities ("conformance
targets") for which this document defines requirements are:

TBC

=== Conformance Clause 1: TBC
<conformance-clause-1-tbc>
TBC

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Annex A. License, Document Status
and Notices]
<annex-a>
\(This annex forms an integral part of this Specification.)

#heading(level: 2, numbering: none)[A.1 Document Status]
<document-status>
This document was last revised or approved by the OASIS OpenEoX TC on
the above date. The level of approval is also listed above. Check the
"Latest version" location noted above for possible later revisions of
this document. Any other numbered Versions and other technical work
produced by the Technical Committee (TC) are listed at
#link("https://groups.oasis-open.org/communities/tc-community-home2?CommunityKey=26350f39-9c7b-4bf2-a422-018dc7d3f5aa").

TC members should send comments on this document to the TC's email list.
Others should send comments to the TC's public comment list, after
subscribing to it by following the instructions at the "Send A Comment"
button on the TC's web page at
#link("https://www.oasis-open.org/committees/openeox/").

NOTE: any machine-readable content (Computer Language Definitions)
declared Normative for this Work Product is provided in separate plain
text files. In the event of a discrepancy between any such plain text
file and display content in the Work Product's prose narrative
document(s), the content in the separate plain text file prevails.

#heading(level: 2, numbering: none)[A.2 License and Notices]
<license-and-notices>
Copyright © OASIS Open 2026. All Rights Reserved.

All capitalized terms in the following text have the meanings assigned
to them in the OASIS Intellectual Property Rights Policy (the "OASIS IPR
Policy"). The full Policy, which governs the licensure of this document,
may be found at the OASIS website:
\[#link("https://www.oasis-open.org/policies-guidelines/ipr/")\]

This document and translations of it may be copied and furnished to
others, and derivative works that comment on or otherwise explain it or
assist in its implementation may be prepared, copied, published, and
distributed, in whole or in part, without restriction of any kind,
provided that the above copyright notice and this section are included
on all such copies and derivative works. However, this document itself
may not be modified in any way, including by removing the copyright
notice or references to OASIS, except as needed for the purpose of
developing any document or deliverable produced by an OASIS Technical
Committee (in which case the rules applicable to copyrights, as set
forth in the OASIS IPR Policy, must be followed) or as required to
translate it into languages other than English.

The limited permissions granted above are perpetual and will not be
revoked by OASIS or its successors or assigns, as provided in the OASIS
IPR Policy.

This document is provided under the “Non-Assertion” IPR mode that was
chosen when the project was established, as defined in the IPR Policy.
For information on whether any patents have been disclosed that may be
essential to implementing this document, and any offers of patent
licensing terms, please refer to the Intellectual Property Rights
section of the project's web page
(#link("https://www.oasis-open.org/committees/openeox/ipr.php")).

This document and the information contained herein is provided on an "AS
IS" basis and OASIS DISCLAIMS ALL WARRANTIES, EXPRESS OR IMPLIED,
INCLUDING BUT NOT LIMITED TO ANY WARRANTY THAT THE USE OF THE
INFORMATION HEREIN WILL NOT INFRINGE ANY OWNERSHIP RIGHTS OR ANY IMPLIED
WARRANTIES OF MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE. OASIS
AND ITS MEMBERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPECIAL OR
CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THIS DOCUMENT OR ANY
PART THEREOF.

As stated in the OASIS IPR Policy, the following three paragraphs in
brackets apply to OASIS Standards Final Deliverable documents (Committee
Specifications, OASIS Standards, or Approved Errata).

OASIS requests that any OASIS Party or any other party that believes it
has patent claims that would necessarily be infringed by implementations
of this OASIS Standards Final Deliverable, to notify OASIS TC
Administrator and provide an indication of its willingness to grant
patent licenses to such patent claims in a manner consistent with the
IPR Mode of the OASIS Technical Committee that produced this
deliverable.

OASIS invites any party to contact the OASIS TC Administrator if it is
aware of a claim of ownership of any patent claims that would
necessarily be infringed by implementations of this OASIS Standards
Final Deliverable by a patent holder that is not willing to provide a
license to such patent claims in a manner consistent with the IPR Mode
of the OASIS Technical Committee that produced this OASIS Standards
Final Deliverable. OASIS may include such claims on its website, but
disclaims any obligation to do so.

OASIS takes no position regarding the validity or scope of any
intellectual property or other rights that might be claimed to pertain
to the implementation or use of the technology described in this OASIS
Standards Final Deliverable or the extent to which any license under
such rights might or might not be available; neither does it represent
that it has made any effort to identify any such rights. Information on
OASIS' procedures with respect to rights in any document or deliverable
produced by an OASIS Technical Committee can be found on the OASIS
website. Copies of claims of rights made available for publication and
any assurances of licenses to be made available, or the result of an
attempt made to obtain a general license or permission for the use of
such proprietary rights by implementers or users of this OASIS Standards
Final Deliverable, can be obtained from the OASIS TC Administrator.
OASIS makes no representation that any information or list of
intellectual property rights will at any time be complete, or that any
claims in such list are, in fact, Essential Claims.

The name "OASIS" is a trademark of OASIS, the owner and developer of
this document, and should be used only to refer to the organization and
its official outputs. OASIS welcomes reference to, and implementation
and use of, its documents, while reserving the right to enforce its
marks against misleading uses. Please see
#link("https://www.oasis-open.org/policies-guidelines/trademark/") for
guidance.

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Annex B. References]
<references>
\(This annex forms an integral part of this Specification.)

This section contains the normative and informative references that are
used in this document.

Normative references are specific (identified by date of publication
and/or edition number or version number) and Informative references are
either specific or non-specific. For specific references, only the cited
version applies. For non-specific references, the latest version of the
reference document (including any amendments) applies. While any
hyperlinks included in this section were valid at the time of
publication, OASIS cannot guarantee their long term validity.

#heading(level: 2, numbering: none)[B.1 Normative References]
<normative-references>
The following documents are referenced in such a way that some or all of
their content constitutes requirements of this document.

#strong[\[]<ECMA-262>#strong[ECMA-262\]] #emph[ECMAScript® 2024 Language
Specification], ECMA-262, 15th edition, June 2024,
#link("https://262.ecma-international.org/15.0/")

#strong[\[]<ISO8601-1>#strong[ISO8601-1\]] #emph[Date and time ---
Representations for information interchangePart 1: Basic rules],
International Standard, ISO 8601-1:2019(E), February 25, 2019,
#link("https://www.iso.org/standard/70907.html").

#strong[\[]<JSON-Schema-Core>#strong[JSON-Schema-Core\]] #emph[JSON
Schema: A Media Type for Describing JSON Documents],
draft-bhutton-json-schema-00, December 2020,
#link("https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-00").

#strong[\[]<JSON-Schema-Validation>#strong[JSON-Schema-Validation\]]
#emph[JSON Schema Validation: A Vocabulary for Structural Validation of
JSON], draft-bhutton-json-schema-validation-00, December 2020,
#link("https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00").

#strong[\[]<JSON-Hyper-Schema>#strong[JSON-Hyper-Schema\]] #emph[JSON
Hyper-Schema: A Vocabulary for Hypermedia Annotation of JSON],
draft-handrews-json-schema-hyperschema-02, September 2019,
#link("https://json-schema.org/draft/2019-09/json-schema-hypermedia.html").

#strong[\[]<Relative-JSON-Pointers>#strong[Relative-JSON-Pointers\]]
#emph[Relative JSON Pointers], draft-bhutton-relative-json-pointer-00,
December 2020,
#link("https://datatracker.ietf.org/doc/html/draft-bhutton-relative-json-pointer-00").

#strong[\[]<RFC2119>#strong[RFC2119\]] Bradner, S., "Key words for use
in RFCs to Indicate Requirement Levels", BCP 14, RFC 2119, DOI
10.17487/RFC2119, March 1997,
#link("https://www.rfc-editor.org/info/rfc2119").

#strong[\[]<RFC3339>#strong[RFC3339\]] Klyne, G. and C. Newman, "Date
and Time on the Internet: Timestamps", RFC 3339, DOI 10.17487/RFC3339,
July 2002, #link("https://www.rfc-editor.org/info/rfc3339").

#strong[\[]<RFC4180>#strong[RFC4180\]] Shafranovich, Y., "Common Format
and MIME Type for Comma-Separated Values (CSV) Files", RFC 4180, DOI
10.17487/RFC4180, October 2005,
#link("https://www.rfc-editor.org/info/rfc4180").

#strong[\[]<RFC7230>#strong[RFC7230\]] Roy T. Fielding and Julian
Reschke, "Hypertext Transfer Protocol (HTTP/1.1): Message Syntax and
Routing", RFC 7230, DOI 10.17487/RFC7230, June 2014,
#link("https://www.rfc-editor.org/info/rfc7230").

#strong[\[]<RFC7464>#strong[RFC7464\]] Williams, N., "JavaScript Object
Notation (JSON) Text Sequences", RFC 7464, DOI 10.17487/RFC7464,
February 2015, #link("https://www.rfc-editor.org/info/rfc7464").

#strong[\[]<RFC8174>#strong[RFC8174\]] Leiba, B., "Ambiguity of
Uppercase vs Lowercase in RFC 2119 Key Words", BCP 14, RFC 8174, DOI
10.17487/RFC8174, May 2017,
#link("https://www.rfc-editor.org/info/rfc8174").

#strong[\[]<RFC8259>#strong[RFC8259\]] T. Bray, Ed., "The JavaScript
Object Notation (JSON) Data Interchange Format", RFC 8259, DOI
10.17487/RFC8259, December 2017,
#link("https://www.rfc-editor.org/info/rfc8259").

#strong[\[]<RFC9562>#strong[RFC9562\]] Davis, K., Peabody, B., and P.
Leach, "Universally Unique IDentifiers (UUIDs)", RFC 9562, DOI
10.17487/RFC9562, May 2024,
#link("https://www.rfc-editor.org/info/rfc9562").

#strong[\[]<SPDX301>#strong[SPDX301\]] #emph[The System Package Data
Exchange® (SPDX®) Specification Version 3.0.1], Linux Foundation and its
Contributors, 2024, #link("https://spdx.github.io/spdx-spec/").

#heading(level: 2, numbering: none)[B.2 Informative References]
<informative-references>
The following referenced documents are not required for the application
of this document but may assist the reader with regard to a particular
subject area.

#strong[\[]<CSAF-v2.1>#strong[CSAF-v2.1\]] #emph[Common Security
Advisory Framework Version 2.1]. Edited by Stefan Hagen, and Thomas
Schmidt. 28 May 2025. OASIS Committee Specification Draft 01.
https:/\/docs.oasis-open.org/csaf/csaf/v2.1/csd01/csaf-v2.1-csd01.html.
Latest stage:
https:/\/docs.oasis-open.org/csaf/csaf/v2.1/csaf-v2.1.html.

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Appendix 1. Acknowledgments]
<acknowledgments>
\(This appendix does not form an integral part of this Specification and
is informational.)

The following individuals were members of the OASIS OpenEoX Technical
Committee during the creation of this specification and their
contributions are gratefully acknowledged:

#heading(level: 2, numbering: none)[Leadership]
<leadership>
The following individuals have had significant leadership positions
during the development of this document, not just this version of the
document, and they are gratefully acknowledged:

- Chairs:
  - Co-Chair, Justin Murphy (justin.murphy\@cisa.dhs.gov),
    #link("https://www.cisa.gov")[DHS Cybersecurity and Infrastructure Security Agency (CISA)]
  - Co-Chair, Omar Santos (osantos\@cisco.com),
    #link("https://cisco.com/")[Cisco Systems]
- Secretaries:
  - Secretary, Stefan Hagen (stefan\@hagen.link),
    #link("https://stefan-hagen.website/")[Individual]
- Editors
  - Editor, Jautau White (jaywhite\@microsoft.com),
    #link("https://microsoft.com/")[Microsoft Corporation]
  - Editor, Stefan Hagen (stefan\@hagen.link),
    #link("https://stefan-hagen.website/")[Individual]
  - Editor, Thomas Schmidt (thomas.schmidt\@bsi.bund.de),
    #link("https://www.bsi.bund.de/")[Federal Office for Information Security (BSI) Germany]

#heading(level: 2, numbering: none)[Special Thanks]
<special-thanks>
The following individuals have made substantial contributions to this
document, not just this version of the document, and their contributions
are gratefully acknowledged:

- \< Will be filled in at CS01 \>

#heading(level: 2, numbering: none)[Participants]
<participants>
The following individuals were members of this committee during the
creation of this document, not just this version of the document, and
their contributions are gratefully acknowledged:

- \< Will be filled in at CS01 \>

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Appendix 2. Changes From Previous
Version]
<changes-from-previous-version>
\(This appendix does not form an integral part of this Specification and
is informational.)

N/A.

#heading(level: 2, numbering: none)[Revision History]
<revision-history>
Revision tracking is publicly available in the
#link("https://github.com/oasis-tcs/openeox/commits/main")[version control system].
