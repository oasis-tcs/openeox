# Scope

This specification defines the OpenEoX Shell Schema - a machine-readable JSON format for standalone statements of
product life cycle information.
An OpenEoX Shell document binds OpenEoX Core information [cite](#OpenEoX-Core-v1.0) to the products it applies to.
It identifies these products so that they can be matched against an inventory, relates them to other products,
and states who publishes the information, which revision of it the document is, and where the policies behind it are found.

The document level meta-data, the notes, the references, and the product identification reuse definitions of
CSAF 2.1 [cite](#CSAF-v2.1), so that producers and consumers of security advisories find familiar terms.

The following topics are out of scope of this document:

- The life cycle milestones and their semantics: OpenEoX Core defines them.
- The distribution, discovery, and retrieval of OpenEoX information, including subscriptions: OpenEoX API addresses them.
- The embedding of OpenEoX information into documents of other formats: the respective formats address it.

---
