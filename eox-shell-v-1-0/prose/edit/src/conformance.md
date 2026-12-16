# Conformance

The single subsection of this section lists the conformance targets and clauses.
The clauses directly corresponding to the targets are listed in separate sub-subsections of the target list subsection.

> The order in which targets, and their corresponding clauses appear is somewhat arbitrary as there is
> no natural order on such diverse roles participating in the EoX exchanging ecosystem.

## Conformance Targets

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

### Conformance Clause 1: Shell Information

A text file or data stream satisfies the "Shell Information" conformance profile if it:

- conforms to the syntax and semantics defined in section [sec](#format-validation).
- conforms to the syntax and semantics defined in section [sec](#date-and-time).
- conforms to the syntax and semantics defined in section [sec](#schema-elements).
- does not fail any mandatory test defined in section [sec](#mandatory-tests).
- contains in each statement OpenEoX Core information that satisfies the "EoX Core Information" conformance profile
  of [cite](#OpenEoX-Core-v1.0).

### Conformance Clause 2: Producer

A program satisfies the "Producer" conformance profile if the program:

- produces output in the OpenEoX Shell format, according to the conformance profile "Shell Information".
- satisfies those normative requirements in section [sec](#schema-elements) and
  [sec](#safety-security-and-data-protection) that are designated as applying to OpenEoX Shell Producers.
- satisfies the "Producer" conformance profile of [cite](#OpenEoX-Core-v1.0) for the OpenEoX Core information it emits.

### Conformance Clause 3: Consumer

A processor satisfies the "Consumer" conformance profile if the processor:

- reads Shell Information and interprets it according to the semantics defined in section [sec](#schema-elements).
- satisfies those normative requirements in section [sec](#schema-elements) and
  [sec](#safety-security-and-data-protection) that are designated as applying to OpenEoX Shell Consumers.
- satisfies the "Consumer" conformance profile of [cite](#OpenEoX-Core-v1.0) for the OpenEoX Core information it reads.

### Conformance Clause 4: Viewer

A viewer satisfies the "Viewer" conformance profile if the viewer fulfills the following two groups of requirements:

The viewer:

- satisfies the "Consumer" conformance profile.
- satisfies the "Viewer" conformance profile of [cite](#OpenEoX-Core-v1.0) for the OpenEoX Core information of each statement.
- satisfies the normative requirements given below.

The viewer:

- MUST display the title, the publisher name, the version, and the current release date of the document.
- MUST display for each statement the name, vendor, and version of each product it applies to.
- MUST indicate for a product without version that the statement applies to the product as such, in all its versions.
- SHOULD display the relationships of a product, and for a relationship with a document URL that the target is a product of another document.

> A tool MAY provide an option to display the identifiers of a product.

### Conformance Clause 5: Matcher

A program satisfies the "Matcher" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- provides a function that takes one or more identifiers of the kinds of the product identification helper (see
  [sec](#product-property---product-identification-helper)) and returns each statement that applies to a product with
  an identical identifier, together with that product.
- reports which identifiers matched no product.

A Matcher MAY provide further matching algorithms, for example CPE name matching or the matching of PURLs without
qualifiers, if it indicates for each result which algorithm produced it.

### Conformance Clause 6: Validator Basic

A program satisfies the "Validator Basic" conformance profile if the program:

- reads JSON objects and performs a check against the JSON schema.
- performs all mandatory tests as given in section [sec](#mandatory-tests).
- performs all mandatory tests of [cite](#OpenEoX-Core-v1.0) on the OpenEoX Core information of each statement.
- does not change the Shell Information.

A Validator Basic MAY provide one or more additional functions:

- Only run one or more selected mandatory tests.
- Apply quick fixes as specified in the standard.
- Apply additional quick fixes as implemented by the vendor.

### Conformance Clause 7: Validator Extended

A Validator Basic satisfies the "Validator Extended" conformance profile if the Validator Basic:

- satisfies the "Validator Basic" conformance profile.
- additionally performs all recommended tests as given in section [sec](#recommended-tests).
- additionally performs all recommended tests of [cite](#OpenEoX-Core-v1.0) on the OpenEoX Core information of each statement.
- provides a function that allows to specify tests for which test results of warning are reported as error.

A Validator Extended MAY provide an additional function to only run one or more selected recommended tests.

### Conformance Clause 8: Validator Full

A Validator Extended satisfies the "Validator Full" conformance profile if the Validator Extended:

- satisfies the "Validator Extended" conformance profile.
- additionally performs all informative tests as given in section [sec](#informative-tests).
- additionally performs all informative tests of [cite](#OpenEoX-Core-v1.0) on the OpenEoX Core information of each statement.
- provides a function that allows to specify tests for which test results of information are reported as warning.
- provides a function that allows to specify tests for which test results of information are reported as error.

A Validator Full MAY provide an additional function to only run one or more selected informative tests.

### Conformance Clause 9: Library

A library satisfies the "Library" conformance profile if the library:

- implements all elements as data structures conforming to the syntax and semantics defined in sections
  [sec](#format-validation), [sec](#date-and-time) and [sec](#schema-elements).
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

### Conformance Clause 10: Library with Basic Validation

A Library satisfies the "Library with Basic Validation" conformance profile if the Library:

- satisfies the "Library" conformance profile.
- satisfies the "Validator Basic" conformance profile.
- validates the Shell Information before output according to the "Validator Basic" and
  presents the validation result accordingly.
- provides a function to validate the data structure in its current state according to the "Validator Basic"
  and presents the validation result accordingly.

A Library does not satisfy the "Library with Basic Validation" conformance profile if the Library uses an external
library or program for the "Validator Basic" part and does not enforce its presence.

### Conformance Clause 11: Library with Extended Validation

A Library satisfies the "Library with Extended Validation" conformance profile if the Library:

- satisfies the "Library" conformance profile.
- satisfies the "Validator Extended" conformance profile.
- validates the Shell Information before output according to the "Validator Extended" and
  presents the validation result accordingly.
- provides a function to validate the data structure in its current state according to the "Validator Extended"
  and presents the validation result accordingly.

A Library does not satisfy the "Library with Extended Validation" conformance profile if the Library uses an external
library or program for the "Validator Extended" part and does not enforce its presence.

### Conformance Clause 12: Library with Full Validation

A Library satisfies the "Library with Full Validation" conformance profile if the Library:

- satisfies the "Library" conformance profile.
- satisfies the "Validator Full" conformance profile.
- validates the Shell Information before output according to the "Validator Full" and
  presents the validation result accordingly.
- provides a function to validate the data structure in its current state according to the "Validator Full" and
  presents the validation result accordingly.

A Library does not satisfy the "Library with Full Validation" conformance profile if the Library uses an external
library or program for the "Validator Full" part and does not enforce its presence.

### Conformance Clause 13: Differ

A program satisfies the "Differ" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- calculates the difference between two Shell Information JSON objects and presents it as JSON Diff.

A Differ MAY choose to make that information also available in other data formats.

> A Differ that matches products and statements by their product IDs presents the changes of life cycles per product
> rather than per position in a list.

### Conformance Clause 14: Comparator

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
- compares the versions as defined for the version type (`version_t`) in [cite](#CSAF-v2.1).
- reports an error instead of a result if `a` and `b` are not revisions of the same document.

A Comparator MAY choose to make that information also available in other data formats.

### Conformance Clause 15: Sorter

A program satisfies the "Sorter" conformance profile if the program:

- satisfies the "Consumer" conformance profile.
- provides a function to sort an arbitrary number of Shell Information objects by their current release date
  `/document/tracking/current_release_date` descending (default).
- provides a function to sort an arbitrary number of Shell Information objects by their current release date ascending.
- takes timezones into account.

A Sorter MAY choose to make that information also available in other data formats.

---
