# Narrow creation-fixture correction

Parent direct inspection/check under mandatory-change-review steps9/10; original
independent naming-startup-review.md remains the substantive review. No repeated
review is required for this narrow fixture correction: it changes no accepted
provider, persistence, startup, isolation, security or deployment contract.

CI39412930820 fast/archive passed and final runtimec47e7b5 package passed. Its
creation VM completed automatic naming, then the new proof parsed the large live
request JSONL through the guest console and raised JSONDecodeError at column53232.
Downloaded logs are naming-refined-ci-{detail.json,failed.log}. They do not
separate an incomplete final record from console truncation. Filtering completed
records within the guest and returning only route IDs removes both causes.
Expected provider and request-count assertions are unchanged; no error is ignored
for a complete record. Requests from unfinished unrelated log writes are excluded.
The naming response is sent only after its own complete record is flushed.

The exact extracted naming_proof function was executed with100KiB records for
inherited primary and two explicit alternate attempts plus an incomplete final
record. It passed, and the generated full Python fixture compiles. Nix formatting
and git diff --check passed. Runtime diffc47e7b5..d68f88a changes only this helper
in nix/tests/session-creation.nix. Production Go, Ruby, docs, module, flake and
package logic are byte-identical. Original reports are preserved unchanged.

Final exact bases/heads/series: naming-final3-inventory.json; delta:
naming-harness-correction.diff. Runtime correction is folded into the existing
naming commit. Matching workspace/configuration pins were regenerated and folded
into their one logical updates; deployment contract passed atd68f88a. Same
reviewed logical history, no superseded implementation/pins, no migrations.
Previously deployed exact refs and rollout evidence remain retained.

Final native helper checks remain valid at unchangedf3633de. New final runtime
package/CI39415027233 checks are required; no blind rerun of failed source.
