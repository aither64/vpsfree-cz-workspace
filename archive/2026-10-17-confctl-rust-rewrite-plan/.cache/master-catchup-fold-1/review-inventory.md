# Final master-catchup review inventory

Base `ff5e017780a35fb97b549db2a51b570193867c3b` → head
`ae78121e99e3e7fec97a8da256ffab3eb86c41a4` (70 functional commits).
Tree `9d36a6ff8b8924a45a1fdc3d18f484be84557ead` equals the candidate bound
before staging, including file modes. The actual index matches that tree and
the worktree is clean. No publication, default integration or site change ran.

## Complete history and preservation

- [Complete final series](final-commit-list.txt), [final diff](final.diff) and
  [diffstat](final.stat) cover the entire new base-to-head range.
- [Old-to-final mapping](old-to-final-mapping.json) maps all 67 units from
  `cc40679d267165aecfa569128438bb55fe910268..64b7cadb3b5ddcafcb0cac02aeb1211d0c41b202`
  through rebased `ffb83722059f78cb73a57ecb1dec2e4da05c2cf6` to their final
  successors. All original authors, author dates and full messages are equal.
  No old unit was dropped. Original hashes survive in the preserved old lineage.
- [Full range-diff](full-range-diff.txt) and its
  [summary](full-range-diff-summary.txt) include the retirement conflict
  resolution and selected-message port. Initial rebase conflict and author
  evidence remains in `../master-catchup-rebase-1/`.
- One [scoped autosquash](scoped-fold-range-diff.txt) started at unit63's parent
  `56fc5c3f548a46b75f8d6806073e695b735b0a42`. Rebased units1–62 keep their exact
  hashes; only units63–67 and the three new units were replayed.
- Preserve refs retain exact original64b7 and rebasedffb837. The new ref is
  `preserve/2026-10-17-confctl-rust-rewrite-plan-ffb837-before-package-fold`.
  [Before](refs.before)/[after](refs.after) maps prove that only the owned
  product branch and that new preservation ref changed. All older recovery and
  peer refs retain their identities. Supported sitefe928 was not touched.

## Logical units and dependency streams

| Unit | Final disposition |
| --- | --- |
| A, existing63 | The four-path selected logical-input message port is folded into the guarded-update owner. Complete graph validation, installation and result reporting remain intact; title fallback and owned temporary-file behavior remain covered. Original commit message/author/date are preserved. |
| B, new68 `848e9d6f` | One ordinary tooling/library-contract commit: Ruby replay retirement, candidate-only replay, configuration-owned shell tools and finite replacement kexec effect/refusal/offset assertions. |
| C, new69 `e88eb1ec` | One shared tracked-Nix formatting entry, pre-commit use, x86 hosted gate and its three-line packaging paragraph. |
| D, new70 `ae78121e` | One five-dependency maintenance stream: Cargo manifest/lock plus the FHCRC-only helper hunk. [Dependency diff](dependency.diff) retains exact changes. |

Unit54 retires the Ruby application/runtime; B retires ordinary replay tooling
and changes the exported shell composition contract. These are distinct
functional purposes. Unit62 introduces registry SDK integration; D refreshes its
version with the other runtime dependencies. It is not a duplicate SDK
integration or a series of superseded generated pins. Existing public-package,
helper-target, cache and daily-update purposes remain in the retained history;
this package adds no flake-input refresh stream.

## Migration and recovery provenance

Database/schema migration set: **EMPTY**. This package changes no persisted
generation/input format or native helper protocol. Earlier presentation events
are intentional internal Rust interfaces retained in the series, not database
or external wire migrations.

The public incompatibility is `mkConfigDevShell` tools-mode retirement. A
consumer must compose its independent Ruby/tool environment before adopting
the provider pin. Recovery restores its prior shell and provider pin together;
there is no site pin or deployment in this operation. Frozen compatibility JSON,
the native VM/framework exception and two mixed-version helper snapshots remain
under their recorded retention contracts.

Authoritative technical explanations are `docs/flake-inputs.md`,
`docs/rust-packaging.md`, `docs/compatibility.md`, `docs/compatibility-site.md`,
`tests/compat/core/README.md` and the helper qualification README. Root accepted
the final user-facing prose before source freeze.

## Quick evidence and limits

`../master-catchup-quick-1/` preserves Nixfmt1.5, fmt, locked workspace all-target
all-feature check and strict Clippy successes, plus input-command24,
input-message2, input-graph19, process56, terminal30, SDK3 and gen-data8 passes.
Its remote failure101 is preserved: the new fixture used a short httproot,
received boot-image bytes at the unintended index URL and failed before prompts.
Only that fixture route and assertion diagnostics changed; production index URL
behavior and assertion intent were retained.

`../master-catchup-quick-2/` passed all five affected/unrun gates: fmt, matching
strict Clippy, remote36, kexec-options1 and helper-package3. Final unique focused
Rust coverage is182 passes and one existing ignored diagnostic probe. The bound
Python30 result is reused at its unchanged source hashes. Both native operations
are closed; source bytes stayed frozen through the successful continuation.

Normal enabled hooks passed for all four commits. The final tree equality
preserves this quick evidence without another test campaign. The default suite,
hosted/native package qualification, evaluated shell/manual/closure checks, cache
acceptance and downstream migration remain subsequent lead-owned phases.
These focused checks do not establish TLS/proxy or wider trailing/member parity;
reqwest and its raw-body policy are unchanged. Independent review must still
conclude on the whole branch, retained units, migration lineage and retirement
coverage; this inventory is implementer evidence, not that review conclusion.
