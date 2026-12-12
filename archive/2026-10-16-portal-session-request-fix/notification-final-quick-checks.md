# Final notification follow-up focused checks

Runtimee9de129cfe1a920c6dcdbf66381fd90fb078e5ef over current9b50f357.

- Coordination retry/release/retained-admission:4 tests,43 assertions passed.
- Integration foreground/tracking/background/replayed submit+refresh/pre-job scheduler:6 tests,60 assertions passed.
- Actual host managed-creation receipt admission (active and complete, ordinary completed admission refused) and unfinished/malformed creation refusal:2 tests,23 assertions passed.
- Composed deployment contract: workspace 9679bbc6/config ad1e0c67 matche9de129; passed.
- `git diff --check`: passed. Config Nixfmt and commit hooks passed; only generated-message width warnings.

Prior failed CI39041844122 (2ea) and39042171472 (27ae) both failed the obsolete
WorkspaceHostTest idle scheduler claim assertion. Retrieved failed logs and
corrected it to reflect idle/no-job behavior, extended actual completed lifecycle
admission coverage, and passed focused checks. This is a test adaptation to the
intentional scheduler behavior; no failure was accepted by blind rerun.

No superseded queued or running CI remains to cancel. Final exact CI39042785757
is separately verified after review. Runtime has two logical commits, each consumer
one guide correction plus one final pin; old unmerged intermediate pins removed,
merged history preserved. No migrations. All background schema-2 and archive
contracts retained. Long exact package/host checks await independent review.
