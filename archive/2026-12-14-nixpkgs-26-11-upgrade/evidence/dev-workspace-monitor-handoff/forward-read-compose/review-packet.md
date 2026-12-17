# Monitor and stopped solo archive composition

Ready for mandatory independent review. The branch
`2026-12-14-nixpkgs-26-11-upgrade-monitor-forward` is clean at local head
`0efb274da437202bb45e4dfb5be41b0ba58bfd17`, tree
`7f9d816540ef9ac900d59323a4f0f8961ad98ba6`. Its first parent is the
published monitor fix `570ec81be95797eedb480834cf7c8cd70bf5d05a`.
The two-commit series starts at deployed runtime
`582bfde1c132aee9333466712bd6f3bca0143a0a`. Fresh SSH readback found the
feature still at `570ec81b` and `master` and `HEAD` at `0b64af46`.
[Complete history](composed-history.txt) · [Full series diff](full-series.patch) · [Remote readback](remote-ref-readback.tsv)

## Provenance and scope

Peer source `f75c363e00caa0330d163bf4a45e811c152eaedc..8859e554ba82076caa9acd2ca7f4d9ee09af8f42`
has stable patch ID `ca4c530c133bec21acdf295b3e5872dc0c53c673`.
The eight resulting blobs match the peer head. The committed patch is
byte-identical to the peer's full-index binary diff, SHA-256
`3338d99b23319318a22b8382ac6b0c9564e1c4184dd72afda54ce747244fcb8d`.
The range diff records only the provenance paragraph added to the commit
message. The original author and author date are retained. The peer's five
preceding Full Team, IRC and monitor commits stay outside our series.
The previous monitor commit and exact SDK
`2fb88e148acb1eb17ff89f1bdd228a1ccbab6ffb` are intact.
[Peer commit](peer-commit.txt) · [Range diff](peer-range-diff.txt) · [Excluded history](excluded-peer-lineage-history.txt) · [Changed paths](staged-files.txt)

- The candidate reader checks both qualified apps and matches the stopped
  inventory under the existing exclusive transition lock. The stopped solo
  New archive retains its original launch, app root, executable, receipt and
  sealed journal, including either value of `DirectCovered`. The narrow
  foreign-app path checks the original protected page and absence of a
  successor. A different-native reader with no qualifying archive refuses.
- Protected History and explicit archived Delete retain the original
  journal and executable. Original-app identity still gates Revive in both
  preflight and continuation. A forward selection back to the original app
  requires fresh reader agreement. The source change adds no rollback path.
- These checks run during transitions or explicit archived Delete, with one
  bounded protected page per qualifying foreign archive. The change adds no
  periodic reader, scheduler or HTTP polling work. The maintained procedure
  is in `docs/session-archive-recovery.md`.
- The two commits have separate purposes. There are no migrations, persisted
  schema/version changes, repeated pin updates or obsolete intermediate
  revisions. Existing state, hooks, locks and toolchain inputs are preserved.

## Quick checks

The baseline overlay on `570ec81b` failed at the expected boundary. The
original reader admitted a drained covered solo, while the foreign reader
held. The target's own tests then admitted both coverage bits in the bounded
foreign path, rejected unqualified and substituted natives, unfinished and
wrong-executable records, Full receipt/cohort and replacement, and refused
Revive and active Delete through the foreign Delete gate. The red overlay
exercises the old app predicate. The green tests exercise the separate
terminal read path added by the peer.
[Exact commands](commands.txt) · [Red result](go-red.log) · [Focused Go results](go-focused.jsonl)

- Go 1.26.6 with flake-selected GCC and fixture tools, offline modules and
  readonly module declarations. Web 33.423 s, CLI 9.212 s, monitoroperation
  9.597 s and workspacecodex 0.312 s. The JSON includes 648 passing test
  and subtest events and three fixture-gated skips
  (`TestMonitorArchiveCLIProcess`, `TestMonitorViewBrowser`,
  `TestMonitorViewPiBrowser`). Stderr was empty.
- Ruby 3.4.9 host agreement, refusals and pending/interruption selection
  passed 17 runs and 198 assertions. The session archive, Delete, Revive
  and monitor selection passed 42 runs and 840 assertions. The old host
  agreement case passed 1 run and 7 assertions before the extended peer
  case. [Host](ruby-host.log) · [Session](ruby-session.log)
- Go formatting, Ruby syntax, staged and committed diff checks passed.
  The ordinary commit ran with no hook bypass. The repository has no
  declared hook framework or active commit hooks in its canonical hook
  directory. The first red launcher copy lacked executable mode and exited
  126 before Go. Invoking it through Bash produced the retained behavior
  result. [Harness receipt](go-red-harness.log) · [Commit receipt](commit.log)

The composed installed pairing still needs independent review and its
separately released verification. The focused run used disposable state,
not the installed archive. Exact paired reader agreement, protected
History and authorized Delete/retry across the actual package boundary
remain to be established. No new build, native suite, publication or
machine action occurred.

## Superseded installed comparison

The UTF-8 continuation joined exit 1 after 284 seconds at
`installed-comparison`; local Confctl generation
`2026-12-16--16-17-40` is retained. The earlier attempts and roots remain
untouched. Ordered read-only replay found the first failing assertion at
line 149 of `continue-paired.sh`. The sudo listing rendered the
`(root) NOPASSWD:` tag on one line and the exact helper on the following
line. The declaration, Team authority, unit, helper and sudoers hash gates
before it passed. The successor verification handoff includes a scoped
long-list parser, the exact non-executing command listing, and positive and
negative controls. [Correction](successor-verification-correction.md)

[Session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-nixpkgs-26-11-upgrade/)
