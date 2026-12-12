# CR-SOURCE-01/02 correction export

This v2 keeps the frozen v1 and live source unchanged. The only Rust edits rename
the carrier fixture bridge to `fixture_entry` and its one main call to
`carrier::fixture_entry`. Apart from those two identifiers, the common `invoke`,
every function body, argument, visibility, product wrapper and other Rust byte
remain unchanged. See
`v1-v2-source.diff` and `untouched-body-proofs.json`.

Three entry rows in `named-source-translations.json` now quote and locate the
final common assembly, typed inputs and product wrappers. The obsolete rows are
retained in `history/obsolete-v1-entry-translations.json` as nonoperational
history. The kexec source is unchanged: its borrowed stdin locks at original run
argument four, before fallible client argument seven. Other translation rows are
unchanged. Entry references, the two overlay identities, one include-target
identity and dependent diff/packet bindings are refreshed without resolving the
source graph again. `v1-v2-metadata.diff` records the narrow supporting changes.

The main README, body/move proofs, defaults, receipt sites/schema/HOLD, wait and
test inventories, HTTP graph and original inputs retain their frozen bytes.
Prior full conformance and protected-source audits are reused outside this
delta; inherited audit facts are not new runtime observations. The final
readback records which file identities were actually reread for this export.

No Rust parsing, formatting, compilation, checks, fixtures, probes, faults,
native operation, Cargo, Nix, Git or live application occurred. No source
construction acceptance or compile-ready claim follows from this export.
Installed-entry native frames remain 0/6. Owner0's JSON7 work and inputs are
independent. Architect and lead narrow source readback is the next gate; all
application, registration, build and execution gates remain separate.
