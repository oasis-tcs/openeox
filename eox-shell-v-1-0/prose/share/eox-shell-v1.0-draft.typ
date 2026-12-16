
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
  https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/csd01/schema/shell.json.
  \ Latest stage:
  https:/\/docs.oasis-open.org/openeox/eox-shell/v1.0/schema/shell.json.
- OpenEoX Meta JSON schema:
  https:/\/docs.oasis-open.org/openeox/eox-core/v1.0/csd02/schema/meta.json.
  \ Latest stage:
  https:/\/docs.oasis-open.org/openeox/eox-core/v1.0/schema/meta.json.

#heading(level: 3, outlined: false, numbering: none)[Declared JSON
namespaces]
<declared-json-namespaces>
- #link("https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/shell.json")

#heading(level: 3, outlined: false, numbering: none)[Abstract]
<abstract>
The OpenEoX Shell Schema defines a machine-readable format for
standalone statements of product life cycle information: it binds
OpenEoX Core information to identified products, relates these products
to each other, and states who publishes the information and which
revision of it a document is.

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
This specification defines the OpenEoX Shell Schema - a machine-readable
JSON format for standalone statements of product life cycle information.
An OpenEoX Shell document binds OpenEoX Core information
\[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\] to the products it
applies to. It identifies these products so that they can be matched
against an inventory, relates them to other products, and states who
publishes the information, which revision of it the document is, and
where the policies behind it are found.

The document level meta-data, the notes, the references, and the product
identification reuse definitions of CSAF 2.1
\[#link(<CSAF-v2.1>)[CSAF-v2.1]\], so that producers and consumers of
security advisories find familiar terms.

The following topics are out of scope of this document:

- The life cycle milestones and their semantics: OpenEoX Core defines
  them.
- The distribution, discovery, and retrieval of OpenEoX information,
  including subscriptions: OpenEoX API addresses them.
- The embedding of OpenEoX information into documents of other formats:
  the respective formats address it.

#pagebreak(weak: true)
= Definitions and Acronyms
<definitions-and-acronyms>
== Abbreviations and Acronyms
<abbreviations-and-acronyms>
This document uses the following abbreviations and acronyms:

- CPE: Common Platform Enumeration.
- CSAF: Common Security Advisory Framework.
- EoL: End-of-Life. \
- EoS: End-of-Sales. \
- EoSSec: End-of-Security-Support.
- EoX: End-of-X.
- GA: General Availability.
- PURL: Package URL.
- SKU: Stock Keeping Unit.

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
/ ​OpenEoX Shell Basic Validator<def:openeox-shell-basic-validator>: A
    program that reads a JSON object and checks it against the JSON
    schema and performs mandatory tests.
/ ​OpenEoX Shell Comparator<def:openeox-shell-comparator>: A program that
    compares two revisions of OpenEoX Shell Information and returns the
    newer one.
/ ​OpenEoX Shell Consumer<def:openeox-shell-consumer>: A program that
    reads and interprets OpenEoX Shell Information.
/ ​OpenEoX Shell Differ<def:openeox-shell-differ>: A program that
    compares OpenEoX Shell Information and calculates the changes.
/ ​OpenEoX Shell Extended Validator<def:openeox-shell-extended-validator>: An
    OpenEoX Shell Basic Validator that additionally performs recommended
    tests.
/ ​OpenEoX Shell Full Validator<def:openeox-shell-full-validator>: An
    OpenEoX Shell Extended Validator that additionally performs
    informative tests.
/ ​OpenEoX Shell Information<def:openeox-shell-information>: Statements
    of life cycle information for identified products in the format
    defined by this document.
/ ​OpenEoX Shell Library<def:openeox-shell-library>: A library that
    implements OpenEoX Shell data capabilities.
/ ​OpenEoX Shell Library with Basic Validation<def:openeox-shell-library-with-basic-validation>: An
    OpenEoX Shell Library that also satisfies the conformance target
    "OpenEoX Shell Basic Validator".
/ ​OpenEoX Shell Library with Extended Validation<def:openeox-shell-library-with-extended-validation>: An
    OpenEoX Shell Library that also satisfies the conformance target
    "OpenEoX Shell Extended Validator".
/ ​OpenEoX Shell Library with Full Validation<def:openeox-shell-library-with-full-validation>: An
    OpenEoX Shell Library that also satisfies the conformance target
    "OpenEoX Shell Full Validator".
/ ​OpenEoX Shell Matcher<def:openeox-shell-matcher>: A program that finds
    the statements of OpenEoX Shell Information for a product given by
    one of its identifiers.
/ ​OpenEoX Shell Producer<def:openeox-shell-producer>: A program which
    emits output in the OpenEoX Shell format.
/ ​OpenEoX Shell Sorter<def:openeox-shell-sorter>: A program that sorts
    OpenEoX Shell Information from newest to oldest or vice versa.
/ ​OpenEoX Shell Viewer<def:openeox-shell-viewer>: A program that reads
    OpenEoX Shell Information and displays its statements with the
    products they apply to.
/ ​OpenEoX Statement<def:openeox-statement>: The life cycle information
    of one or more identified products, as OpenEoX Core information
    bound to these products.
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
The OpenEoX Shell schema describes how to represent OpenEoX Shell
information as a JSON document.

The OpenEoX Shell schema Version 1.0 builds on the JSON Schema draft
2020-12 rules extended by the format validation enforcement (see
#link(<format-validation>)[4.1.5]), as defined by the meta schema of
OpenEoX Core:

```
  "$schema": "https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/meta.json",
```

The schema identifier is:

```
  "$id": "https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/shell.json",
```

The schema references the OpenEoX Core schema
\[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\] for the life cycle
information of a statement:

```
  https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/core.json
```

The schema reuses definitions of the CSAF 2.1 JSON schema
\[#link(<CSAF-v2.1>)[CSAF-v2.1]\] instead of defining them anew:

```
  https://docs.oasis-open.org/csaf/csaf/v2.1/schema/csaf.json
```

A reused definition has the syntax and semantics given for it in
\[#link(<CSAF-v2.1>)[CSAF-v2.1]\]. Each subsection that documents a
reused definition names its JSON path in the CSAF schema. Requirements
of \[#link(<CSAF-v2.1>)[CSAF-v2.1]\] that relate a reused definition to
other parts of a CSAF document, for example to the product tree or to
the vulnerabilities, do not apply. This document states the
corresponding requirements for OpenEoX Shell where they are needed.

The further documentation of the schema is organized via Definitions and
Properties.

- Definitions provide types that extend the JSON schema model
- Properties use these types to support assembling OpenEoX Shell
  information

Types and properties together provide the vocabulary for the domain
specific language supporting OpenEoX information.

== Definitions
<schema-elements---definitions>
The definitions (`$defs`) introduce the following domain specific types
into the OpenEoX Shell language: Product ID (`product_id_t`), Product
(`product_t`), Relationship (`relationship_t`), and Statement
(`statement_t`). The definition `schema_t` holds the value of the schema
property (see #link(<schema-property>)[6.2.1]).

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

=== Product ID Type
<product-id-type>
Product ID (`product_id_t`) of value type `string` with at least one
character is a reference token for a product. It identifies a product
within the document, so that statements, notes, and relationships can
refer to it. The type reuses the CSAF definition:

```
  /$defs/product_id_t
```

There is no predefined or required format for a product ID as long as it
uniquely identifies a product in the context of the current document
(see #link(<unique-product-ids>)[7.1.1]).

#emph[Examples 1:]#box()<product-id-type-eg-1>

```
  OS-9
  PLATFORM-4.14
  DOCK-D1-FW-A07
```

=== Product Type
<product-type>
Product (`product_t`) of value type `object` contains the information to
identify a product and how it relates to other products. The properties
`category`, `name`, `product_id`, `product_identification_helper`, and
`vendor` are mandatory. The properties `relationships` and `version` are
optional.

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

==== Product Property - Category
<product-property---category>
Product category (`category`) of value type `string` and `enum` states
whether the product is hardware or software. Valid values are:

```
  hardware
  software
```

#quote(block: true)[
A product delivered as hardware with software is represented as two
products: the software relates to the hardware with the relationship
category `installed_on` (see #link(<relationship-type>)[6.1.3]).
]

==== Product Property - Name
<product-property---name>
Product name (`name`) of value type `string` with at least one character
contains the name of the product without its version.

#emph[Examples 1:]#box()<product-property---name-eg-1>

```
  Example Platform
  Example Docking Station D1
```

==== Product Property - Product ID
<product-property---product-id>
Product ID (`product_id`) of value type `product_id_t` holds the
reference token of the product.

==== Product Property - Product Identification Helper
<product-property---product-identification-helper>
Product identification helper (`product_identification_helper`) of value
type `object` contains at least one identifier that lets a consumer
match the product against an inventory. It reuses the CSAF definition:

```
  /$defs/full_product_name_t/properties/product_identification_helper
```

and requires at least one of its properties: `cpe`, `hashes`,
`model_numbers`, `purls`, `sbom_urls`, `serial_numbers`, `skus`, or
`x_generic_uris`.

An OpenEoX Shell Producer SHOULD provide the most specific identifiers
available for the product.

#quote(block: true)[
Identifiers such as CPE \[#link(<CPE-2.3>)[CPE-2.3]\] and PURL
\[#link(<PURL>)[PURL]\] let a consumer map a component found in an
inventory or a bill of materials to the product and thus to its life
cycle.
]

#emph[Example
1:]#box()<product-property---product-identification-helper-eg-1>

```
  "product_identification_helper": {
    "cpe": "cpe:2.3:a:example:example_platform:4.14:*:*:*:*:*:*:*",
    "purls": [
      "pkg:generic/example/platform@4.14"
    ]
  }
```

==== Product Property - Relationships
<product-property---relationships>
List of relationships (`relationships`) of value type `array` with at
least one unique item of type `relationship_t` contains the
relationships from this product to other products (see
#link(<relationship-type>)[6.1.3]).

==== Product Property - Vendor
<product-property---vendor>
Vendor name (`vendor`) of value type `string` with at least one
character contains the name of the vendor or service provider of the
product.

#quote(block: true)[
The vendor of a product can differ from the publisher of the document
(see #link(<document-property>)[6.2.2]), for example when a service
provider publishes life cycle information on behalf of vendors.
]

==== Product Property - Version
<product-property---version>
Product version (`version`) of value type `string` with at least one
character contains the version or release of the product.

A product without version is the product as such, in all its versions. A
statement for it states the life cycle of the product as such, for
example an end of sales that does not depend on the version. Statements
for versions of the same product state the life cycle of these versions.

#emph[Examples 1:]#box()<product-property---version-eg-1>

```
  4.14
  A07
```

=== Relationship Type
<relationship-type>
Relationship (`relationship_t`) of value type `object` contains a
relationship from the product that holds it (the source) to another
product (the target). The properties `category` and `product_reference`
are mandatory, the property `document_url` is optional.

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

==== Relationship Property - Category
<relationship-property---category>
Relationship category (`category`) of value type `string` and `enum`
defines the category of the relationship from the source to the target.
Valid values are:

```
  based_on
  default_component_of
  external_component_of
  installed_on
  installed_with
  optional_component_of
```

The value `based_on` indicates that the source is built on the target
and therefore depends on the life cycle of the target. An OpenEoX Shell
Producer SHOULD NOT state a life cycle for the source that ends later
than the life cycle of the target (see
#link(<product-outlives-its-base>)[7.2.1]).

The other values have the semantics of the relationship categories of a
product path in \[#link(<CSAF-v2.1>)[CSAF-v2.1]\]:

```
  /product_tree/product_paths[]/subpaths[]/category
```

with the source in the role of the previous product and the target in
the role of the next product.

#emph[Example 1:]#box()<relationship-property---category-eg-1>

```
  "relationships": [
    {
      "category": "installed_on",
      "product_reference": "DOCK-D1"
    }
  ]
```

#quote(block: true)[
The firmware holding this relationship is installed on the hardware with
the product ID `DOCK-D1`.
]

==== Relationship Property - Document URL
<relationship-property---document-url>
Document URL (`document_url`) of value type `string` with format `uri`
contains the URL of the OpenEoX Shell document that holds the target.
Without it, the target is a product of the current document.

An OpenEoX Shell Consumer MAY retrieve the referenced document. An
OpenEoX Shell Consumer MUST NOT treat a failed retrieval as an
indication that the current document is invalid.

==== Relationship Property - Product Reference
<relationship-property---product-reference>
Product reference (`product_reference`) of value type `product_id_t`
holds the product ID of the target: in the document given by
`document_url`, or else in the current document.

=== Statement Type
<statement-type>
Statement (`statement_t`) of value type `object` contains the life cycle
information of the referenced products. The properties `core` and
`product_ids` are mandatory, the properties `notes` and `references` are
optional.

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

==== Statement Property - Core
<statement-property---core>
Core (`core`) of value type `object` contains the life cycle information
of the referenced products as OpenEoX Core information. It MUST be valid
against the OpenEoX Core schema
\[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\]:

```
  https://docs.oasis-open.org/openeox/eox-core/v1.0/schema/core.json
```

The semantics of its properties, including the value `tba`, are defined
in \[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\].

==== Statement Property - Notes
<statement-property---notes>
Notes (`notes`) of value type `array` contain notes about the life cycle
of the referenced products, for example the support phases a product
passes through before its end of security support. The property reuses
the CSAF definition:

```
  /$defs/notes_t
```

The product IDs of a note (`product_ids`) MUST refer to products of the
current document (see #link(<undefined-product-references>)[7.1.2]). A
note MUST NOT use group IDs (`group_ids`), as an OpenEoX Shell document
has no product groups.

==== Statement Property - Product IDs
<statement-property---product-ids>
List of product IDs (`product_ids`) of value type `array` with at least
one unique item of type `product_id_t` specifies the products the life
cycle information applies to. Each product ID MUST refer to a product of
the current document (see #link(<undefined-product-references>)[7.1.2]).
A product MUST NOT be referenced by more than one statement (see
#link(<multiple-statements-for-a-product>)[7.1.3]).

#quote(block: true)[
One statement for several products states that they share their life
cycle, for example several versions of a product, or hardware and the
firmware installed on it.
]

==== Statement Property - References
<statement-property---references>
References (`references`) of value type `array` contain references to
further information on the life cycle of the referenced products, for
example a product specific support policy. The property reuses the CSAF
definition:

```
  /$defs/references_t
```

== Properties
<properties>
The following subsections document the properties of an OpenEoX Shell
JSON document. The properties `$schema`, `document`, `products`, and
`statements` are mandatory.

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

=== Schema Property
<schema-property>
The OpenEoX Shell Schema (`$schema`) of value type `string` and `const`
specifies the schema the JSON object must be valid against. The single
valid value for this `const` is:

```
  https://docs.oasis-open.org/openeox/eox-shell/v1.0/schema/shell.json
```

#quote(block: true)[
This value allows for tools to identify that a JSON document is meant to
be valid against this schema. Tools can use that to support users by
automatically checking whether the OpenEoX Shell document adheres to the
JSON schema identified by this URL.
]

=== Document Property
<document-property>
Document level meta-data (`document`) of value type `object` captures
who states the life cycle information, which revision of it the document
is, and where the policies behind it are found. The properties
`publisher`, `title`, and `tracking` are mandatory. The properties
`lang`, `notes`, and `references` are optional.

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

==== Document Property - Language
<document-property---language>
Document language (`lang`) of value type `string` identifies the
language used by the document. The property reuses the CSAF definition:

```
  /$defs/lang_t
```

==== Document Property - Notes
<document-property---notes>
Document notes (`notes`) of value type `array` contain notes about the
document as a whole, for example a summary of the support policy or a
legal disclaimer. The property reuses the CSAF definition:

```
  /$defs/notes_t
```

The requirements for the product IDs and group IDs of a note given in
#link(<statement-property---notes>)[6.1.4.2] apply.

==== Document Property - Publisher
<document-property---publisher>
Publisher (`publisher`) of value type `object` provides information
about the publisher of the document: its category, name, and namespace,
and optionally its contact details and issuing authority. The property
reuses the CSAF definition:

```
  /properties/document/properties/publisher
```

#emph[Example 1:]#box()<document-property---publisher-eg-1>

```
  "publisher": {
    "category": "vendor",
    "name": "Example Company",
    "namespace": "https://example.com"
  }
```

==== Document Property - References
<document-property---references>
Document references (`references`) of value type `array` contain
references to further information, for example the life cycle policy the
document is based on. The property reuses the CSAF definition:

```
  /$defs/references_t
```

==== Document Property - Title
<document-property---title>
Title of this document (`title`) of value type `string` with at least
one character SHOULD be a canonical name for the document, and
sufficiently unique to distinguish it from similar documents.

#emph[Example 1:]#box()<document-property---title-eg-1>

```
  Lifecycle of Example Platform 4
```

==== Document Property - Tracking
<document-property---tracking>
Tracking (`tracking`) of value type `object` contains the information
needed to track the document: its ID, version, status, initial and
current release date, and revision history. The property reuses the CSAF
definition:

```
  /properties/document/properties/tracking
```

The ID of the tracking together with the namespace of the publisher
identifies the document. Whenever an OpenEoX Shell Producer publishes a
changed document, it MUST increase the version and add an item for that
version to the revision history. The version MUST equal the latest
version in the revision history, and the current release date MUST NOT
be earlier than the initial release date (see
#link(<inconsistent-tracking>)[7.1.5]).

#quote(block: true)[
The tracking lets a consumer tell which revision of the life cycle
information it holds, and which document a newer revision replaces.
]

=== Products Property
<products-property>
List of products (`products`) of value type `array` with at least one
item of type `product_t` contains the products of the document. A
product SHOULD be referenced by a statement or be the target of a
relationship (see #link(<product-without-life-cycle>)[7.2.2]). The
product IDs of the products MUST be unique (see
#link(<unique-product-ids>)[7.1.1]).

=== Statements Property
<statements-property>
List of statements (`statements`) of value type `array` with at least
one item of type `statement_t` contains the statements of the document
(see #link(<statement-type>)[6.1.4]).

#emph[Example 1:]#box()<statements-property-eg-1>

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

#pagebreak(weak: true)
= Tests
<tests>
The following subsections list a number of tests which all will have a
short description and an excerpt of an example which fails the test.

The tests of OpenEoX Core
\[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\] apply to the OpenEoX
Core information of each statement in addition: a failed mandatory,
recommended, or informative test of OpenEoX Core is handled as a failed
test of the same group of this document. The relevant path for these
tests is:

```
  /statements[]/core
```

== Mandatory Tests
<mandatory-tests>
Mandatory tests MUST NOT fail at a valid OpenEoX Shell Information. A
program MUST handle a test failure as an error.

=== Unique Product IDs
<unique-product-ids>
It MUST be tested that each product ID is defined only once in the
document.

The relevant path for this test is:

```
  /products[]/product_id
```

#emph[Example 1 (which fails the test):]#box()<unique-product-ids-eg-1>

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

#quote(block: true)[
The product ID `A` is defined twice.
]

=== Undefined Product References
<undefined-product-references>
For each reference to a product within the document, it MUST be tested
that the product is defined in the document. A relationship with a
document URL refers to a product of another document and MUST be
skipped. It MUST be tested as well that no note uses group IDs, as an
OpenEoX Shell document has no product groups.

The relevant paths for this test are:

```
  /document/notes[]/group_ids
  /document/notes[]/product_ids[]
  /products[]/relationships[]/product_reference
  /statements[]/notes[]/group_ids
  /statements[]/notes[]/product_ids[]
  /statements[]/product_ids[]
```

#emph[Example 1 (which fails the
test):]#box()<undefined-product-references-eg-1>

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

#quote(block: true)[
The statement refers to the product ID `B`, which the document does not
define.
]

=== Multiple Statements for a Product
<multiple-statements-for-a-product>
It MUST be tested that each product is referenced by at most one
statement.

The relevant path for this test is:

```
  /statements[]/product_ids[]
```

#emph[Example 1 (which fails the
test):]#box()<multiple-statements-for-a-product-eg-1>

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

#quote(block: true)[
The product `B` is referenced by two statements, so the document states
two life cycles for it.
]

=== Circular Relationships
<circular-relationships>
It MUST be tested that no product is related to itself, directly or
through the relationships of other products of the document.
Relationships with a document URL MUST be skipped.

The relevant path for this test is:

```
  /products[]/relationships[]/product_reference
```

#emph[Example 1 (which fails the
test):]#box()<circular-relationships-eg-1>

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

#quote(block: true)[
The product `A` is based on `B`, which is installed on `A`.
]

=== Inconsistent Tracking
<inconsistent-tracking>
It MUST be tested that the version of the document equals the latest
version in its revision history, and that the current release date is
not earlier than the initial release date. The versions MUST be compared
as defined for the version type (`version_t`) in
\[#link(<CSAF-v2.1>)[CSAF-v2.1]\]. As the timestamps might use different
timezones, the sorting MUST take timezones into account.

The relevant paths for this test are:

```
  /document/tracking/current_release_date
  /document/tracking/version
```

#emph[Example 1 (which fails the
test):]#box()<inconsistent-tracking-eg-1>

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

#quote(block: true)[
The latest version in the revision history is `2`, but the document
states the version `1`.
]

== Recommended Tests
<recommended-tests>
Recommended tests SHOULD NOT fail at a valid OpenEoX Shell Information
without a good reason. Failing such a test does not make the OpenEoX
Shell Information invalid. These tests may include information about
features which are still supported but expected to be deprecated in a
future version of OpenEoX. A program MUST handle a test failure as a
warning.

=== Product Outlives its Base
<product-outlives-its-base>
For each relationship of the category `based_on` to a product of the
document, where both products are referenced by a statement, it MUST be
tested that the end of security support and the end of life of the
source are not later than those of the target. As the timestamps might
use different timezones, the sorting MUST take timezones into account. A
comparison with the value `tba` on either side MUST be skipped.

The relevant paths for this test are:

```
  /statements[]/core/end_of_life
  /statements[]/core/end_of_security_support
```

#emph[Example 1 (which fails the
test):]#box()<product-outlives-its-base-eg-1>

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

#quote(block: true)[
The product `APP` reaches its end of life a year after the product
`BASE` it is based on.
]

=== Product without Life Cycle
<product-without-life-cycle>
It MUST be tested that each product is referenced by a statement or is
the target of a relationship within the document.

The relevant path for this test is:

```
  /products[]/product_id
```

#emph[Example 1 (which fails the
test):]#box()<product-without-life-cycle-eg-1>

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

#quote(block: true)[
The product `B` has no life cycle in the document and no other product
relates to it.
]

=== Statement Updated after the Document
<statement-updated-after-the-document>
For each statement, it MUST be tested that its timestamp of last change
is not later than the current release date of the document. As the
timestamps might use different timezones, the sorting MUST take
timezones into account.

The relevant path for this test is:

```
  /statements[]/core/last_updated
```

#emph[Example 1 (which fails the
test):]#box()<statement-updated-after-the-document-eg-1>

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

#quote(block: true)[
The life cycle information was updated a day after the release of the
document that contains it.
]

== Informative Tests
<informative-tests>
Informative tests provide insights in common mistakes and bad practices.
They MAY fail at a valid OpenEoX Shell Information. It is up to the
issuing party to decide whether this was an intended behavior and can be
ignored or should be treated. These tests MAY include information about
recommended usage. A program MUST handle a test failure as an
information.

=== Component without Security Support
<component-without-security-support>
For each relationship of the category `default_component_of` to a
product of the document, where both products are referenced by a
statement, it MUST be tested that the end of security support of the
source is not earlier than that of the target. As the timestamps might
use different timezones, the sorting MUST take timezones into account. A
comparison with the value `tba` on either side MUST be skipped.

The relevant path for this test is:

```
  /statements[]/core/end_of_security_support
```

#emph[Example 1 (which fails the
test):]#box()<component-without-security-support-eg-1>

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

#quote(block: true)[
The part `PART` of the product `BOX` loses its security support two
years before the product does.
]

=== End-of-Life Reached
<end-of-life-reached>
For each statement, it MUST be tested that its end of life is later than
the current release date of the document. As the timestamps might use
different timezones, the sorting MUST take timezones into account. The
test MUST be skipped if the end of life is `tba`.

The relevant path for this test is:

```
  /statements[]/core/end_of_life
```

#emph[Example 1 (which fails the test):]#box()<end-of-life-reached-eg-1>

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

#quote(block: true)[
The product had reached its end of life when the document was released.
Such a statement is valid and useful, for example to list all products
of a vendor that reached their End-of-Life.
]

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

OpenEoX Shell adds the following considerations.

#strong[Retrieval of referenced documents:] A relationship can carry the
URL of another OpenEoX Shell document (see
#link(<relationship-property---document-url>)[6.1.3.2]). An OpenEoX
Shell Consumer that retrieves such a document fetches a URL chosen by
the producer of the current document. It SHOULD restrict the retrieval
to the schemes and destinations its deployment permits, for example to
`https` and to hosts outside of internal networks. It SHOULD limit the
size of and the time for a retrieval. It MUST limit the number of
references it follows from one document to the next.

#strong[Trust in the publisher:] The publisher property states who
publishes the document, but does not prove it. An OpenEoX Shell Consumer
SHOULD establish the authenticity and integrity of a document, through
the channel it retrieved the document from or through a signature,
before it relies on the life cycle information, for example for a
compliance decision.

#strong[Sensitive identifiers:] Identifiers such as serial numbers can
reveal which devices an organization operates. An OpenEoX Shell Producer
SHOULD NOT publish serial numbers of individual devices in a document
meant for a wider audience than the owner of these devices. An OpenEoX
Shell Consumer that matches an inventory against OpenEoX Shell
information SHOULD NOT disclose the inventory, for example by sending
its identifiers to a remote service, without the consent of the owner of
the inventory.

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

- #strong[Shell Information]: Statements of life cycle information for
  identified products in the format defined by this document.
- #strong[Producer]: A program which emits output in the OpenEoX Shell
  format.
- #strong[Consumer]: A program that reads and interprets Shell
  Information.
- #strong[Viewer]: A Consumer that reads Shell Information and displays
  its statements with the products they apply to.
- #strong[Matcher]: A Consumer that finds the statements for a product
  given by one of its identifiers.
- #strong[Validator Basic]: A program that reads a JSON object and
  checks it against the JSON schema and performs mandatory tests.
- #strong[Validator Extended]: A Validator Basic that additionally
  performs recommended tests.
- #strong[Validator Full]: A Validator Extended that additionally
  performs informative tests.
- #strong[Library]: A library that implements OpenEoX Shell data
  capabilities.
- #strong[Library with Basic Validation]: A Library that also satisfies
  the conformance target "Validator Basic".
- #strong[Library with Extended Validation]: A Library that also
  satisfies the conformance target "Validator Extended".
- #strong[Library with Full Validation]: A Library that also satisfies
  the conformance target "Validator Full".
- #strong[Differ]: A program that compares Shell Information and
  calculates the changes.
- #strong[Comparator]: A program that compares two revisions of Shell
  Information and returns the newer one.
- #strong[Sorter]: A program that sorts Shell Information from newest to
  oldest or vice versa.

When advertising or mentioning the conformance targets, they SHOULD be
prefixed with "OpenEoX Shell" to avoid ambiguity as other parts of the
OpenEoX specification define similar conformance targets. For example, a
"Viewer" from this specification SHALL be called "OpenEoX Shell Viewer".

=== Conformance Clause 1: Shell Information
<conformance-clause-1-shell-information>
A text file or data stream satisfies the "Shell Information" conformance
profile if it:

- conforms to the syntax and semantics defined in section
  #link(<format-validation>)[4.1.5].
- conforms to the syntax and semantics defined in section
  #link(<date-and-time>)[4.1.6].
- conforms to the syntax and semantics defined in section
  #link(<schema-elements>)[6].
- does not fail any mandatory test defined in section
  #link(<mandatory-tests>)[7.1].
- contains in each statement OpenEoX Core information that satisfies the
  "EoX Core Information" conformance profile of
  \[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\].

=== Conformance Clause 2: Producer
<conformance-clause-2-producer>
A program satisfies the "Producer" conformance profile if the program:

- produces output in the OpenEoX Shell format, according to the
  conformance profile "Shell Information".
- satisfies those normative requirements in section
  #link(<schema-elements>)[6] and
  #link(<safety-security-and-data-protection>)[8] that are designated as
  applying to OpenEoX Shell Producers.
- satisfies the "Producer" conformance profile of
  \[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\] for the OpenEoX Core
  information it emits.

=== Conformance Clause 3: Consumer
<conformance-clause-3-consumer>
A processor satisfies the "Consumer" conformance profile if the
processor:

- reads Shell Information and interprets it according to the semantics
  defined in section #link(<schema-elements>)[6].
- satisfies those normative requirements in section
  #link(<schema-elements>)[6] and
  #link(<safety-security-and-data-protection>)[8] that are designated as
  applying to OpenEoX Shell Consumers.
- satisfies the "Consumer" conformance profile of
  \[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\] for the OpenEoX Core
  information it reads.

=== Conformance Clause 4: Viewer
<conformance-clause-4-viewer>
A viewer satisfies the "Viewer" conformance profile if the viewer
fulfills the following two groups of requirements:

The viewer:

- satisfies the "Consumer" conformance profile.
- satisfies the "Viewer" conformance profile of
  \[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\] for the OpenEoX Core
  information of each statement.
- satisfies the normative requirements given below.

The viewer:

- MUST display the title, the publisher name, the version, and the
  current release date of the document.
- MUST display for each statement the name, vendor, and version of each
  product it applies to.
- MUST indicate for a product without version that the statement applies
  to the product as such, in all its versions.
- SHOULD display the relationships of a product, and for a relationship
  with a document URL that the target is a product of another document.

#quote(block: true)[
A tool MAY provide an option to display the identifiers of a product.
]

=== Conformance Clause 5: Matcher
<conformance-clause-5-matcher>
A program satisfies the "Matcher" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- provides a function that takes one or more identifiers of the kinds of
  the product identification helper (see
  #link(<product-property---product-identification-helper>)[6.1.2.4])
  and returns each statement that applies to a product with an identical
  identifier, together with that product.
- reports which identifiers matched no product.

A Matcher MAY provide further matching algorithms, for example CPE name
matching or the matching of PURLs without qualifiers, if it indicates
for each result which algorithm produced it.

=== Conformance Clause 6: Validator Basic
<conformance-clause-6-validator-basic>
A program satisfies the "Validator Basic" conformance profile if the
program:

- reads JSON objects and performs a check against the JSON schema.
- performs all mandatory tests as given in section
  #link(<mandatory-tests>)[7.1].
- performs all mandatory tests of
  \[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\] on the OpenEoX Core
  information of each statement.
- does not change the Shell Information.

A Validator Basic MAY provide one or more additional functions:

- Only run one or more selected mandatory tests.
- Apply quick fixes as specified in the standard.
- Apply additional quick fixes as implemented by the vendor.

=== Conformance Clause 7: Validator Extended
<conformance-clause-7-validator-extended>
A Validator Basic satisfies the "Validator Extended" conformance profile
if the Validator Basic:

- satisfies the "Validator Basic" conformance profile.
- additionally performs all recommended tests as given in section
  #link(<recommended-tests>)[7.2].
- additionally performs all recommended tests of
  \[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\] on the OpenEoX Core
  information of each statement.
- provides a function that allows to specify tests for which test
  results of warning are reported as error.

A Validator Extended MAY provide an additional function to only run one
or more selected recommended tests.

=== Conformance Clause 8: Validator Full
<conformance-clause-8-validator-full>
A Validator Extended satisfies the "Validator Full" conformance profile
if the Validator Extended:

- satisfies the "Validator Extended" conformance profile.
- additionally performs all informative tests as given in section
  #link(<informative-tests>)[7.3].
- additionally performs all informative tests of
  \[#link(<OpenEoX-Core-v1.0>)[OpenEoX-Core-v1.0]\] on the OpenEoX Core
  information of each statement.
- provides a function that allows to specify tests for which test
  results of information are reported as warning.
- provides a function that allows to specify tests for which test
  results of information are reported as error.

A Validator Full MAY provide an additional function to only run one or
more selected informative tests.

=== Conformance Clause 9: Library
<conformance-clause-9-library>
A library satisfies the "Library" conformance profile if the library:

- implements all elements as data structures conforming to the syntax
  and semantics defined in sections #link(<format-validation>)[4.1.5],
  #link(<date-and-time>)[4.1.6] and #link(<schema-elements>)[6].
- checks all elements according to the patterns provided in the JSON
  schema.
- has a function that reads Shell Information into the data structure
  from a
  - file system.
  - URL.
  - data stream.
- provides function for sorting the keys and sorts the keys
  automatically on output.
- has a function that outputs the data structure as Shell Information
  - on the file system.
  - as string.
  - into a data stream.
- provides a function that returns the statement that applies to a given
  product ID.

The library MAY implement an option to retrieve the keys unsorted.

=== Conformance Clause 10: Library with Basic Validation
<conformance-clause-10-library-with-basic-validation>
A Library satisfies the "Library with Basic Validation" conformance
profile if the Library:

- satisfies the "Library" conformance profile.
- satisfies the "Validator Basic" conformance profile.
- validates the Shell Information before output according to the
  "Validator Basic" and presents the validation result accordingly.
- provides a function to validate the data structure in its current
  state according to the "Validator Basic" and presents the validation
  result accordingly.

A Library does not satisfy the "Library with Basic Validation"
conformance profile if the Library uses an external library or program
for the "Validator Basic" part and does not enforce its presence.

=== Conformance Clause 11: Library with Extended Validation
<conformance-clause-11-library-with-extended-validation>
A Library satisfies the "Library with Extended Validation" conformance
profile if the Library:

- satisfies the "Library" conformance profile.
- satisfies the "Validator Extended" conformance profile.
- validates the Shell Information before output according to the
  "Validator Extended" and presents the validation result accordingly.
- provides a function to validate the data structure in its current
  state according to the "Validator Extended" and presents the
  validation result accordingly.

A Library does not satisfy the "Library with Extended Validation"
conformance profile if the Library uses an external library or program
for the "Validator Extended" part and does not enforce its presence.

=== Conformance Clause 12: Library with Full Validation
<conformance-clause-12-library-with-full-validation>
A Library satisfies the "Library with Full Validation" conformance
profile if the Library:

- satisfies the "Library" conformance profile.
- satisfies the "Validator Full" conformance profile.
- validates the Shell Information before output according to the
  "Validator Full" and presents the validation result accordingly.
- provides a function to validate the data structure in its current
  state according to the "Validator Full" and presents the validation
  result accordingly.

A Library does not satisfy the "Library with Full Validation"
conformance profile if the Library uses an external library or program
for the "Validator Full" part and does not enforce its presence.

=== Conformance Clause 13: Differ
<conformance-clause-13-differ>
A program satisfies the "Differ" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- calculates the difference between two Shell Information JSON objects
  and presents it as JSON Diff.

A Differ MAY choose to make that information also available in other
data formats.

#quote(block: true)[
A Differ that matches products and statements by their product IDs
presents the changes of life cycles per product rather than per position
in a list.
]

=== Conformance Clause 14: Comparator
<conformance-clause-14-comparator>
A program satisfies the "Comparator" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- provides a function to compare two revisions `a` and `b` of the same
  document, identified by the namespace of the publisher and the ID of
  the tracking, based on their version `/document/tracking/version` and
  returns:
  - `-1` if the version of `a` is lower than the version of `b`
  - `0` if the versions are equal
  - `1` if the version of `a` is higher than the version of `b`
- provides a function to compare two such revisions `a` and `b` and
  returns:
  - `b` if the version of `a` is lower than the version of `b`
  - `a` otherwise
- compares the versions as defined for the version type (`version_t`) in
  \[#link(<CSAF-v2.1>)[CSAF-v2.1]\].
- reports an error instead of a result if `a` and `b` are not revisions
  of the same document.

A Comparator MAY choose to make that information also available in other
data formats.

=== Conformance Clause 15: Sorter
<conformance-clause-15-sorter>
A program satisfies the "Sorter" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- provides a function to sort an arbitrary number of Shell Information
  objects by their current release date
  `/document/tracking/current_release_date` descending (default).
- provides a function to sort an arbitrary number of Shell Information
  objects by their current release date ascending.
- takes timezones into account.

A Sorter MAY choose to make that information also available in other
data formats.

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

#strong[\[]<CSAF-v2.1>#strong[CSAF-v2.1\]] #emph[Common Security
Advisory Framework Version 2.1]. Edited by Stefan Hagen and Thomas
Schmidt. 09 November 2026. OASIS Committee Specification 01.
https:/\/docs.oasis-open.org/csaf/csaf/v2.1/cs01/csaf-v2.1-cs01.html.
Latest stage:
https:/\/docs.oasis-open.org/csaf/csaf/v2.1/csaf-v2.1.html.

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

#strong[\[]<OpenEoX-Core-v1.0>#strong[OpenEoX-Core-v1.0\]] #emph[OpenEoX
Core Schema Version 1.0]. Edited by Jautau White, Stefan Hagen, and
Thomas Schmidt. 16 December 2026. OASIS Committee Specification Draft
\02.
https:/\/docs.oasis-open.org/openeox/eox-core/v1.0/csd02/eox-core-v1.0-csd02.html.
Latest stage:
https:/\/docs.oasis-open.org/openeox/eox-core/v1.0/eox-core-v1.0.html.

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

#strong[\[]<CPE-2.3>#strong[CPE-2.3\]] Cheikes, B., Waltermire, D., and
K. Scarfone, #emph[Common Platform Enumeration: Naming Specification
Version 2.3], NIST Interagency Report 7695, August 2011,
#link("https://doi.org/10.6028/NIST.IR.7695").

#strong[\[]<PURL>#strong[PURL\]] #emph[Package URL (PURL)
specification], #link("https://github.com/package-url/purl-spec").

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
