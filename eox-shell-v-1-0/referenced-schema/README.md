# Any Referenced Schema Information from Upstream Providers

The Shell schema reuses definitions of CSAF 2.1 by reference instead of defining them anew: the publisher, the
tracking, notes, references, the language tag, the product ID and the product identification helper.

- `csaf.json` and `extension-content.json`: the CSAF 2.1 JSON schema and the schema it references, copied from the
  `csaf_2.1/json_schema/` folder of the OASIS CSAF TC repository (oasis-tcs/csaf, master), for offline validation.

The OpenEoX Core schema (`core.json`) and its meta schema (`meta.json`) are taken from `../../eox-core-v-1-0/schema/`.
