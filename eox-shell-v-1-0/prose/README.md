# The OpenEoX Shell v1.0 Prose Folder

This folder holds the editorial sources and versioned delivery items for the OpenEoX Shell v1.0 specification.

| Subfolder | Purpose                                                                               |
|:----------|:--------------------------------------------------------------------------------------|
| `edit/`   | Authoring workspace — sources, configuration, and build tooling; see `edit/README.md` |
| `share/`  | Versioned delivery items built from `edit/`; see `share/README.md`                    |
| `media/`  | The OASIS logo as image and as data URL                                               |

## Delivery formats

We build four delivery channels from the same source:

- **GFM+** (`eox-shell-v1.0-draft.md`) — optimised for reading on version-control web interfaces
  (Codeberg, GitHub, GitLab, SourceHut, …)
- **HTML** (`eox-shell-v1.0-draft.html`) — standalone file for any browser
- **PDF** (`eox-shell-v1.0-draft.pdf`) — compiled via typst
- **IR** (`eox-shell-v1.0-draft.ir.json`) — nide's channel-neutral internal representation;
  useful for tooling and diffing

To build all channels from scratch, pass the quality gate, and verify the manifest, run from `edit/`:

    make release

To build incrementally:

    make gfm-plus   # GFM+ and IR
    make html       # HTML (implies gfm-plus)
    make pdf        # PDF + typst source + checksums
    make render     # html and pdf, no cleaning, no gates

To check document completeness against the editorial rules:

    make quality    # per-rule PASS/FAIL/NA report (reads etc/rules/spec.rules.yaml)

Execution of any target that uses non-standard tools will verify the tools are available.
If an essential tool is missing, make aborts with a message describing what is needed and how to install it.
