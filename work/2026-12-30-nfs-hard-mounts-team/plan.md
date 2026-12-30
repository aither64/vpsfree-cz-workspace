# Restore NFS hard mounts in vpsAdminOS containers

## Goal and scope

Implement and track the approved retry-policy and terminal-teardown work in this Snajpagent full-team session. Read the [original plan](../2026-12-30-nfs-hard-mounts/plan.md), [design](../2026-12-30-nfs-hard-mounts/design.md), and [handoff](../2026-12-30-nfs-hard-mounts/state.md) as references only; preserve their records and worktrees. No changes to 6.12.48, 6.12.121 or 6.18.49.

## Delivery packages

- Linux and vpsAdminOS: replace only the unused stable 6.12.123 build 1 with the corrected exact Git tree. Preserve the loadavg and cancellation changes, ZFS, toolchain and git-tar recipe. Prove the exact immutable-catalog allowance with negative tests. Reuse 9247251ccab9bf29ca3811515c5e2ea2ec2fba2e unchanged if verified sound.
- vpsAdminOS: append 6.12.120.3 and 6.12.122.2 with the same policy change. Preserve all predecessor identities and extend retained .120 consumers and qualification. Verify actual emitted functions, imports, relocations and target stack lineage. After the integrated diagnostics demonstrated a rollback lifetime gap, the user approved the [bounded separate livepatch-only Linux sibling](design.md#b-and-c-decision--hold-both-tips-2026-12-30) at 12:29 UTC on December 30, 2026, directing the lead to make necessary engineering decisions without routine approval delays. Native `.123` remains unchanged; strict admission and independent proof in all four modes still required.
- Independently pursue 6.12.113.9 namespace-tree cancellation before .10 policy. Prove existing/initializing/processless-client coverage, lifetime, rollback and running v4 manager convergence while preserving .113.1 variants and current inspector safeguards. Document precise blockers and keep forced soft if not proven. No reboot workaround.
- Add VM coverage and update operator/livepatch references. The architect owns [design](design.md); Tasks and [state](state.md) track release, ownership and results.

## Compatibility and recovery

No planned persisted-state, protocol or public interface changes. Restore normal hard default and explicit hard, soft and softerr. Existing mounts retain effective options after activation and reversal. Network loss should allow a hard mount to recover with data intact; terminal namespace teardown/forced stop/init exit can cancel RPCs and lose pending data. Preserve older boot paths, loaded predecessors and rollback inputs. .113 must not enable hard mounts unless cancellation remains safe for clients that outlive a policy reversal.

## Verification and publication boundaries

Run provenance, catalog/candidate negative checks, artifact, rendered test, and repository hook checks; commit intended changes and obtain independent final review before long acceptance/qualification. Prove v3 and 4.0/4.1/4.2 semantics, integrity through an outage longer than soft failure, isolation, locks, restart, and live transition and reversal. Keep the legacy native .113 test and separate disruptive tests from benign qualification. Record exact inputs/results and what remains unqualified.

Implementation, tracking and permitted development publication only. No default-branch integration, deployment, production activation or cache publication. After verified/reviewed source checks, follow the Linux version-ref and archive rules; request separate authorization here for exact cache artifacts. No OS CI or CI-triggering publication before the signed cache prerequisite. Preserve shared coordination divergence and unrelated edits.
