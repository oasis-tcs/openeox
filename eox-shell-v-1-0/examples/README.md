# Examples of EoX-SHELL v1.0 Instances

Each example uses fictitious organizations and is valid against the Shell schema (`../schema/shell.json`) and passes
the proposed tests (`../test/shell_tests.py`).

| Example | Shows | Value scenarios |
|---|---|---|
| [minimal](oasis_openeox_tc-shell-1_0-2026-minimal.json) | the smallest document: one product, one statement | Dell 001, 002, 004 |
| [release-streams](oasis_openeox_tc-shell-1_0-2026-release-streams.json) | release streams of a platform, each identified by CPE and PURL, all `based_on` the operating system they are built on; a stream announced without dates (`tba`); support phases named in a note | BSI 01, 02, 06; Red Hat 01, 03, 05, 06, 07 |
| [hardware-with-firmware](oasis_openeox_tc-shell-1_0-2026-hardware-with-firmware.json) | hardware identified by model numbers and SKUs, the firmware `installed_on` it sharing its statement, a part from another vendor (`default_component_of`) with its own | Dell 001-004; BSI 04 |
| [support-tiers](oasis_openeox_tc-shell-1_0-2026-support-tiers.json) | the product as such (no `version`: an end of sales for all versions) and a version of it; support tiers in notes; the policy as a reference | Oracle; Dell (`Policy_URLs`, `Description`) |
| [external-base](oasis_openeox_tc-shell-1_0-2026-external-base.json) | a product `based_on` a product in another vendor's Shell document (`document_url`) | Red Hat 03 |

What the scenarios ask for and where the Shell proposal puts it:

| Need | Element | Scenarios |
|---|---|---|
| Who states the lifecycle | `document/publisher` | Dell (vendor, website); BSI 05; Red Hat 06 |
| Which revision this is, what it replaces | `document/tracking` (version, revision history, dates) | Dell (`ID`, `Notification_Date`, `Previous_Reference`) |
| Where the policy is found, what it means | `document/references`, `document/notes`, statement `notes` and `references` | Dell (`Policy_URLs`, `Description`); Oracle; Cisco |
| Which product, matched against an inventory | `products[]` with `product_identification_helper` (at least one identifier) | BSI 02, 04, 06; Red Hat 05; Flexera |
| One lifecycle for several versions or products | statement `product_ids` | Dell (`Affected_Products`) |
| The product in all its versions | `products[]` without `version` | Oracle (last order date); Dell (`All`) |
| Hardware with software, parts, products built on others | product `relationships` (CSAF categories and `based_on`) | Dell docking stations; BSI 04; Red Hat 03 |

Not in the Shell, by design: intermediate support phases with their own dates (Red Hat 02, 04; Oracle tiers; Dell
`Category` and `Support_Coverage`) belong to OpenEoX Core (issue #67); until then a note names them. Support terms
counted from the date of sale (Dell 003) are a Core question as well. Discovery, subscriptions and bulk retrieval
(BSI 01 across documents, Flexera, Red Hat 04) belong to OpenEoX API.
