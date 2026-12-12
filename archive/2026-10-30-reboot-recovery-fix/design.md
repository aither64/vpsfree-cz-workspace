# Provider-independent retained recovery

Both reported sessions positively verify all eight retained subjects, then fail
with `a retained active conversation is absent from archive discovery`.
Read-only native probes return zero rows with the ordinary query and all eight
rows with `modelProviders: []`. The native database records `codex-lb` for these
threads. Loaded discovery is empty after reboot. The project-filter hypothesis
was disproved: the all-provider query includes project members without separate
project selectors.

Add an optional ModelProviders slice to codex-web's ThreadListOptions. Nil keeps
the existing native default; an explicit empty slice requests all providers.
Retained active discovery in dev-workspace opts into all providers. Its exact
root/member/project/CWD checks, pagination, loaded-thread union and submission
proofs remain unchanged. No thread loading, history rewrite, submission replay,
state schema or migration is needed. The generic library owns request encoding;
the runtime owns the policy of provider-independent retained identity.

Add wire-level option coverage and a recovery-discovery regression in which
saved threads from another provider are visible only with the explicit filter
and no threads are loaded. Verify unknown extra identities still refuse. Keep
the change bounded; do not change default listing behavior for other consumers.
Update the runtime recovery guide with the provider-independence invariant.

Publish codex-web, pin it once in dev-workspace including Go module metadata,
publish the runtime, and select it once in the workspace and configuration.
Independent review covers the complete four-repository series and no-migration
conclusion. Run focused checks before review, relevant packaged checks and a
native restart fixture after review, then system/profile deployment under one
aitherdev machine claim. Preserve all unrelated composition inputs. No reboot
is required. Recover forward on activation failure.

After deployed health and retained observation pass, restore and explicitly
continue 2026-10-24-vpsadmin-haveapi-upgrade, 2026-10-30-linux-cve-review and
2026-10-30-oomd-abuse-policy as requested. Preserve their existing queues, goals,
teams and settings. Integrate verified feature heads into each affected master
under short repository claims, then release the machine claim.

## Follow-up: restoration is distinct from execution and retirement

The first provider correction is retained. The broader live audit exposes an
architectural mismatch: Ruby resume uses semantic inactivity observation as a
terminal identity gate. That observation intentionally requires resolved
submissions and exact whole-directory discovery for automatic retirement.
Those conditions prevent access needed to recover pending input and reject
legitimate auxiliary execution histories or cold fresh team members.

Add an internal `session require-recovery-ready` command alongside observation.
Reuse all host-coordinate, tracking, creation/lifecycle receipt, authority and
post-read identity checks. Instead of observing activity, invoke the existing
retained root/member identity proof (`RequireArchiveIdentitiesAll`), which proves
persistence/project identity without adopting discovered threads or requiring
any native work. Require a materialized active root as restoration already does.
Ruby resume invokes this command before terminal changes; creation-less
restoration retains its surrounding tracking/journal/runtime rechecks. Other
creation-less start/fork/mutation and archive pathways retain their current
contracts. The result is command success/failure, never fake inactivity evidence.

No storage/protocol schema or dependency-library change is needed. Old/new
packages read identical state; old code may still refuse restoration. Deployment
uses matching runtime pins in workspace and configuration, normal system/profile
activation and forward recovery. A compatible application switch preserves
currently active HaveAPI and Linux CVE work.

Acceptance: all 15 failed sessions restore through normal admission; all 113
portal statuses audited again with zero unexplained failures. OOMD continues
through its original request ID. Extra histories and unresolved send receipts
remain intact, and no unrequested session begins execution. Negative tests must
retain wrong root/project/CWD, lifecycle/creation receipt, authority and transport
refusals. Regression tests cover extras, cold fresh members and unresolved send
receipts, plus unchanged strict observation/archive behavior. Quick Go/Ruby
checks precede committed independent review; packaged checks and live census
follow review. No broad library refactor or receipt rewrite is planned.
