# Master catch-up and Ruby-free ordinary tooling: final review packet

User authorization: “proceed with implementation”. The accepted brief is in
design.md under “Planned master rebase and Ruby-free ordinary tooling”, with the
actual authorization recorded immediately below. This is final product review
after intended source commits and quick acceptance, before longer qualification.

## Source and scope

- Session: `2026-10-17-confctl-rust-rewrite-plan`; workspace
  `/home/aither/workspace/ai/vpsfree.cz`.
- Product worktree: `worktrees/2026-10-17-confctl-rust-rewrite-plan/confctl-product-independent`;
  branch `2026-10-17-confctl-rust-rewrite-plan-product`.
- Current base: `ff5e017780a35fb97b549db2a51b570193867c3b`.
- Final head: `ae78121e99e3e7fec97a8da256ffab3eb86c41a4`;
  tree `9d36a6ff8b8924a45a1fdc3d18f484be84557ead`.
- Supported old product: `64b7cadb3b5ddcafcb0cac02aeb1211d0c41b202`,
  old base `cc40679d267165aecfa569128438bb55fe910268`.
- Companion consumer source: site `1584e036a18138471371e576c942c241ec618ed7`,
  tree `f867ba2e98b4a9f833c58d1b950a156532632291`, over supported
  `fe928204505df08648596c308c31ee72b9168683`. It still pins old product64b7;
  the final generated provider pin follows new-source qualification and receives
  its own affected paired review. Inspect this representative consumer's
  committed shell composition when assessing the provider contract.

The user requested a master rebase, new upstream behavior in Rust, removal of
ordinary Ruby application/tooling dependencies, a replacement for Overcommit,
format/test workflows and current Rust dependencies. The user explicitly retained
integration tests built on the vpsAdminOS framework. Their Ruby runner, VM DSL,
extensions and two active old-helper fixtures remain; there is no runner rewrite
or VM coverage retirement. Independently owned configuration Ruby tools remain
configuration-owned. No default integration, deployment or lifecycle action is
authorized by implementation or this review.

## Behavior and boundaries

Only one upstream production gap remained. Guarded forward-only input updates now
filter commit-message changes by the original explicitly selected logical input
paths, before title/summary/log grouping. Full graph validation, installation and
result reporting remain complete. Dependency-only changes get a requested-input
title without invented revisions. Manual update/set behavior is unchanged. The
existing owned temporary message file and `git commit -F` implementation remain;
a real-Git regression now exceeds128KiB and observes private file contents during
the hook and cleanup after joined command completion.

The other upstream changes were already ported (ancestry guards and tempfile
messages), or superseded by native Rust packaging (Ruby preload isolation).
Rebase retirement conflicts preserve that Rust implementation, remove upstream
Ruby additions and retain equivalent Rust docs/manual/package behavior.

Candidate compatibility replay now requires an explicit executable and neither
extracts the historical archive nor invokes Ruby. Ordinary Ruby drivers/probes,
the archive, four unused script snapshots and the obsolete Ruby hook are retired.
The418 frozen JSON files, source provenance and10 VM-exception path/mode/byte
witnesses remain unchanged. The finite assertion map in docs/compatibility-site.md
names existing Rust owners. New kexec effect/refusal/offset tests close the
identified gaps before replay removal. Rust conversions named after Ruby remain
intentional compatibility behavior. TLS/proxy and general trailing/member decode
policy are not newly qualified by retiring a recorder.

`mkConfigDevShell` remains an ordinary minimal `mkShell` with `extraPackages`,
packaged confctl and its manuals. It no longer injects Ruby/OpenSSL or bootstraps
gems; `mode="tools"` fails with composition guidance. This is an intentional
incompatible shell-library contract. Consumers compose their own tool setup
before selecting the new provider. The committed site composition preserves the
old bootstrap and packaged-confctl PATH/MANPATH precedence. Recovery restores
the matching old consumer shell and provider pin together.

The existing Bash hook and x86 hosted package job share one NUL-safe tracked-Nix
formatter. Existing Rust checks/default tests, native x86/ARM qualification,
feature guards, strict cache SSH trust, runtime-only upload and daily06:45UTC
refresh remain. Action refs/triggers/permissions are unchanged. The schedule
becomes active only after separately approved default integration.

One dependency maintenance unit selects rustix1.1.6, tokio1.54.1, nix0.32.0,
vpsadmin-client0.2.0 and exact async-compression0.4.52. Exact reqwest0.13.5,
manual codecs, Rust1.95 and the public/VM/target package-set split remain.
One compatible lock resolution changed44 records and added utf_types1.0.0.
Declared MSRVs fit1.95 (smallvec has no declared MSRV); final compile/lint gates
pass on1.95. Replaced license expressions and intentional HTTP/codec feature
selection are unchanged. New gzip FHCRC tests cover valid/invalid/truncated
headers for index/image bodies and length/chunked framing, including cleanup.

## History, update streams and migration provenance

Completed rebase evidence: `.cache/master-catchup-rebase-1/`.
Final fold, complete series, range mapping, diff and receipts:
`.cache/master-catchup-fold-1/`. Root inspected the completed receipt,
review-inventory.md and all70 entries in final-commit-list.txt. Also inspect
final.diff, final.stat, full-range-diff.txt and old-to-final-mapping.json.
The Git owner reports all native/cells closed, clean source/index, and only the
owned feature ref plus the new ffb837 preservation ref changed.

All67 old units mapped one-to-one onto current master first; the intermediate
ffb837 head had exactly the supported64b7 source tree. The final layout folds A
into guarded-input unit63 and adds three independent units: B ordinary tooling
and shell-contract retirement, C hook/CI parity, D dependency maintenance. B owns
replacement effect assertions; D owns FHCRC tests. B is distinct from original
runtime retirement54, which deliberately retained the old oracles/tools contract.
D is distinct from functional registry-SDK adoption62, which removed custom
HTTP/auth code. No provisional dependency/fix/lock refresh tail is intended.
Actual unit63 is6e26bd50db2a5b2b22cd6d1db279cc5644b65173; B is
848e9d6fdad0e983886ac786bcda4418f10999ba, C is
e88eb1ec2373f4bd947086bd1b506eda8db509b8 and D is the final ae78121e head.

The short autosquash leaves units1–62 untouched, preserves authors/dates and
existing messages, and yields the exact tested candidate tree. Old supported64b7,
sitefe928/source01e538 and all earlier recovery/review refs remain at their real
identities. The rebased ffb837 head is preserved before folding. Do not describe
old consumed commits as literal ancestors or merged after history refresh.

Database/schema migration inventory: EMPTY. This phase introduces no persisted
generation/input format, helper wire/native payload or API7 migration. The whole
branch intentionally includes prior private CommandId/lifecycle/BuildPhase event
contracts and typed Rust adoption; do not make a blanket no-protocol-change
claim for the entire rewrite. Retain existing matched-pair helper/settings/script
rollback and partial-effect contracts. Known user consumption remains bound to
the supported old pair. Production deployment is unreported; outside historical
consumption is unknown.

## Verification and limits

- B Python candidate runner:30pass, before/after actual archive absence; frozen
  run/runner_test/cases/settings/channels hashes recorded in owner report/state.
- Quick1 `.cache/master-catchup-quick-1/`: Nixfmt, Cargo fmt, locked workspace
  all-target/all-feature check and strict Clippy pass. Input-command24,
  input-lib2, inputs19, process56, terminal30, SDK3 and gen-data8 pass. Remote
  had35pass/1new-fixture failure/1existing ignored; preserve status101.
- Cause: fixture one-component httproot selected the wrong machines.json URL.
  Only the fixture path changed to the original machine/generation/root layout;
  assertions remain and failure diagnostics improve. Production is unchanged.
- Quick2 `.cache/master-catchup-quick-2/`, native10060 terminal0: fmt, strict
  matching Clippy, remote36pass/1existing ignored, kexec_options1 and
  rust_helpers_package3 pass. Final source/patch unchanged through checks.
  Final kexec source SHA256 is
  `fc1fed630c4f493df05920bae6c69eb1ff4fd2f018c8a170ec9b8f7525b784fc`.
- Final retained focused Rust coverage:182 test executions, plus30 Python checks;
  this is not a default-suite or package/native qualification claim.
- Final commit tree must equal the isolated tested candidate; normal hooks run
  on all intended commits/fold. Full default/hosted native/cache/fresh-store gates
  for this new head follow review. Old64b7 results are not relabelled.
- Site source static checks and normal Overcommit hooks pass at its committed
  old lock. New default5c67 contains101 inherited commits, including newer tools;
  root accepted preserving all of it during later replay, with fresh guards.
  No evaluated new site shell, shell entry, VM/site build or deployment claim.

## Documentation and review request

Documentation routing: selected-message behavior → CLI users/reference →
docs/flake-inputs.md; shell composition/migration and package/CI contracts →
users/maintainers/reference and upgrade guidance → README.md,
docs/rust-packaging.md and man/man8/confctl.8.md; frozen data/retirement assertion
ownership and native limits → contributors/reference → docs/compatibility.md,
docs/compatibility-site.md and tests/compat/* READMEs; release prerequisites →
maintainers/reusable operations → skills/confctl-release/SKILL.md. Consumer
ordering and paired rollback → site operators/reusable operations → existing
docs/operations/confctl-site-migration.md. Individual receipts remain in this
session, outside tracked configuration content. Root applied the writing skill
after technical facts settled. Assess placement, links and preserved constraints.

Overall risk: HIGH, for the intentional cross-project shell contract and the
whole branch's state/operational compatibility. Select retained reviewer0 at
saved Sol/xhigh/read_only, with no model/effort override. Assign all four lanes:
general, architecture/repetition, scope/proportionality, risk/compatibility.
Read mandatory-change-review and every selected lane reference. Remain read-only;
do not run checks/evaluations/builds/network or observe active qualification.
Report findings via report_to_lead, with explicit complete-history/update-stream,
migration and documentation conclusions. Earlier exact-source reviews are
context; do not invent an independent confirmation of later remediations.
