# Final affected review: old API rollback OS guard applicability

Reviewer0 reported no Blocking, Important or Advisory findings. The applicability
correction is sound within the retained old-rollback boundary. This accepts the
code boundary, not execution of rollback or later update/activation.

## Identity and scope

Reviewer0, thread `01a2178b-ad92-7421-94c0-062258b3674b`, verified current session
and workspace, matching live ready/review-purpose `gpt-6.1-sol` / xhigh /
read_only settings. Both inherited markers absent consistently with trusted
binding. Capacity and independence confirmed; no substantive authorship,
override, fallback or nested reviewer. All four affected lanes applied to the
high-risk deployment/rollback context using current mandatory references and
operational guidance. Prior complete payload/unit/rollback review remains the
basis for unchanged code.

## Exact reviewed artifacts

| Artifact | SHA-256 |
| --- | --- |
| e-refresh-20261211/api-preview-activation.py | e187808b2f3880480acf150f05b9025394999c9ff34ae75922deaf20689c56f4 |
| unchanged api-preview-plan.json | aa34fed9c194459198a6663e1305a71fb8d2a8bb9322ec88a8073dfb4c734d56 |
| api-preview-os-fallback-applicability.json | 45039072fea199f2845bfd59f0f95ab992457c69c18952cc06ebd7807395c253 |
| preserved predecessor driver | 60860950a0bae92298ca65300ce383c2d8dad6c16033d04d19e12e9089f54b9f |

Hashes matched. Independent diff shows only `if mode == 'activate'` around the
original OS-fallback require at lines60–61. Expected revision
`762597fcd54f39d3128528744f5b936673adf2ef` remains literal, with no replacement728
binding or other driver change. Plan/remote283fe46e/unit06ca6937 are unchanged.
Owner AST/unwrapping proof agrees with source diff; reviewer executed no guard.

## General, risk, architecture and scope conclusions

The moving canonical bare-ref equality is not an input to old recovery. Installed
mmf provider SSH dispatch(:2007), lifecycle callback, ssh_cluster(:1539–1589),
machine_host/IP and ssh_opts resolve retained address/key and pass the supplied
command; they do not call select_vpsadminos_source/build_config. Unchanged guest
rollback restores the captured stock unit/drop-in/bundle, guarded by exact old
system/unit/PID+starttime/owned recovery and payload. Allowing rollback after
unrelated local origin/staging advancement does not select or deploy7281.

Services update instead calls build_config_with_credentials and
select_vpsadminos_source(:704), selecting canonical origin/staging without an OS
worktree; nix_overrides applies it to both OS inputs. The design separates this
future build dependency from recovery. Activate still executes the identical762
equality, so its protection is unchanged.

All original source-head/clean-tree, no-OS/optional-worktree, config/result/applied
pending, root/runner, current public runtime/provider, remote/unit, terminal
activation and output-absence guards remain. Remote known-PID/starttime/hash/
owned-content refusals, foreground join, private evidence and no-auto-retry are
unchanged. Adding the OS worktree first still fails the retained absence guard:
rollback and stock-health reconciliation must precede source selection.

One conditional is the smallest conventional correction. It avoids substituting
the newer ref, weakening retained payload/target guards, rewriting shared refs
or adding a recovery framework. No unchanged-payload review replay or additional
verification campaign was needed.

## Evidence and residual limits

Refusal14356/chunkd1f1bf reports the OS guard failure before log/Popen/helper/SSH;
source ordering supports no remote effects. Output absence alone is not proof.
Review does not observe live API/output absence, successful rollback or health.
Fresh guards and live unit/PID drift still apply at invocation. Unknown/partial
effects remain held for reconciliation; no retry or further mutation is inferred.

Future registered clean OS762 worktree, Bprimary fast-forward4c15, services update,
actual output identity and new same-A5cd binding remain separate subsequent
operations. This report does not certify their realization/equivalence or authorize
execution. Prepared anonymous health subset remains a later check, not an outcome
of review.

## History and documentation

Ignored one-off adjustment creates no project commit, migration, transitional
lineage, dependency/pin or repeated-update stream. Source-series reviews remain
unchanged; predecessors/refusals are provenance, not executable fallbacks.
Design.md:502, state and receipts correctly own individual execution/rationale.
No durable product interface changed; no product-documentation update needed.
Recovery, preservation and no-lifecycle limits remain intact.

Read-only identity/artifact/source/dispatcher inspection. No guard/helper/status/
SSH/guest/network/build/tests, source/doc/ref/resource/lifecycle edits or execution.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-oauth-dark-theme/
