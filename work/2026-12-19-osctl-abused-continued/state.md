---
lifecycle: active
---

# 2026-12-19-osctl-abused-continued

## Status

- [x] Verify the replacement branch and index boundaries.
- [x] Accept the P3 shutdown design and the three-checkpoint qualification plan.
- [ ] Finish implementation and exact-input quick checks.
- [ ] Review the committed ranges and migration independently.
- [ ] Run longer isolated integration checks and assess readiness.
- [ ] Obtain separate approval for any integration or deployment.

P3's journal-only safety check passed 44 examples with verified PID ownership
and one monotonic deadline per child. The separate CLI harness correction is
underway; the older CLI harness is still not safe to run. P4 froze 32 backend
paths and passed 18 focused non-joined examples. Hook prerequisites are being
checked before staging. Both PHP and React already contain the presentation
changes. P5 is checking the existing React component fixtures independently of
the backend. P1 needs no index window.

## Next actions

Finish and check the CLI test-safety fix in isolation. Then qualify P3 in three
isolated checkpoints: contracts and fixtures, injected support, then shutdown
and its corrected harness. These checkpoints
remain inactive and do not supply a joined P2 parent. Provider qualification,
guarded commands and joined checks are separate. P4 needs a hook-ready setup
before its index window, then a reproducible export from the clean commit. Keep
the future API CI trigger for changes to shared `libnodectld` inputs as a separate
follow-up before branch readiness. The current patch already triggers API CI.
P5 client generation and joined wire checks wait for the exact export.

## Documentation

The [implementation plan](plan.md) names the documentation owners. The
[shutdown design and qualification addendum](design.md), blob
`e02e68585cfc32b3b6b241f640fd67b222ec7d5f`, preserve the original four-file
shutdown design and define the 11/16/4-path checkpoints. A settled signal stop
retains no-argument `exit!`; test teardown order and original failure diagnostics
rather than using the numeric status as a success test. Member documentation
and new incident anchors are not published or linked by these checks.

## Repositories

See [portal.yml](portal.yml) for the seven authoritative checkout branches
and base commits. The OS and backend checkouts contain inherited unstaged work;
the other five were clean at custody verification. No project index window has
been released.

## Commands run

Read-only Git checks resolved branch refs, HEADs, worktree paths, index state and
the shutdown-design blob. The lead has not run component tests or builds.

## Results

The P1 files match the committed Top/libosctl checkpoint. P4 reported three
passing stock migration examples and an isolated upgrade from schema
`20261030180000` that preserved the existing catalog and seeded values. Empty
downgrade restored the predecessor; downgrade with a saved receipt refused
and preserved it. The same batch failed catalog agreement with a fresh schema
load for all four added journal tables. On MariaDB 11.4.13 in core mode, the
reported difference is an inline JSON validity check after migration versus
a named table check on clean load; expressions and all other normalized DDL
matched. The subsequent behavioral check confirmed both paths preserve valid
JSON byte for byte, reject malformed JSON and SQL NULL on all four columns,
and preserve data on a failed write. No dependency on check placement or name
was found. Accept parity on this exact core candidate without rewriting the
migration or schema; this is not full-plugin or deployment evidence. On the
same parent `2f90e8458460c4a76539d92fcf9eeac85f69544f`, the 32-path candidate
passed 18 focused relay, journal and supervisor examples with disposable core
MariaDB (seed 42194). The batch did not check joined ACK, hooks or the export.

The standard OS shell would install into a shared gem directory. P3 used the
matching prebuilt patched Ruby 3.4.13 and frozen Bundler 4.1.2 without a build
or install. The focused CLI daemon, daemon, supervisor, and hold coordinator
suite returned 67 examples and zero failures (seed 4219). It exercised real
child INT and TERM, duplicate signal suppression, teardown and socket ownership,
and preserved failure diagnostics. This is L0 evidence on the unstaged overlay,
not committed-head, packaged supervisor, or host verification. The subsequent
journal-only run passed 44 examples (seed 4219) on blob
`0587a96d9f4d604b0d24d55e7394ee5206e2e96d`. Reaped and non-child PIDs
receive no signal; outstanding owned children receive bounded cleanup. A
fake-clock example verified that barriers and status use the remaining budget
of one deadline. This is overlay evidence, not the exact B-parent check.

P2 owns 37 unstaged paths. Its rename covers the package, CLI, and unit, not
the Ruby gem. No tracked gem metadata or flake lock changes were found in its
overlay. Earlier daemon checks do not qualify the current overlay or a joined
P3 peer. A later P2 quick batch needs exact fixture, source and toolchain inputs.

## Open questions

Can P4 run all applicable hooks with the isolated runtime, without running
network services outside the disposable fixture? Full-plugin, joined durability
and replay proof are still needed before reconsidering ACK.

## Cleanup

No lead-owned disposable build or test resources. Owners must report cleanup
with any isolated check. No publishing or live changes.
