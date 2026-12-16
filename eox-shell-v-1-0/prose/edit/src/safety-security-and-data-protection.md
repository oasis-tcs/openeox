# Safety, Security and Data Protection{#safety-security-and-data-protection}

All safety, security, and data protection requirements relevant to the context in which OpenEoX information items are used MUST
be translated into, and consistently enforced through, OpenEoX implementations and processes.

OpenEoX information items are based on JSON, thus the security considerations of [cite](#RFC8259) apply and
are repeated here as service for the reader:

> Generally, there are security issues with scripting languages.  JSON is a subset of JavaScript but excludes assignment and invocation.
>
> Since JSON's syntax is borrowed from JavaScript, it is possible to use that language's `eval()` function to parse most JSON texts
> (but not all; certain characters such as `U+2028 LINE SEPARATOR` and `U+2029 PARAGRAPH SEPARATOR` are legal in JSON but not JavaScript).
> This generally constitutes an unacceptable security risk, since the text could contain executable code along with data declarations.
> The same consideration applies to the use of eval()-like functions in any other programming language in which JSON texts conform to that language's syntax.

OpenEoX Shell adds the following considerations.

**Retrieval of referenced documents:**
A relationship can carry the URL of another OpenEoX Shell document (see [sec](#relationship-property---document-url)).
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
