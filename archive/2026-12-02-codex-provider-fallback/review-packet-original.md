# Worker provider selection and fallback: final review packet

Prepared by package E for the lead's first complete independent final review.
All intended product, configuration and maintained test source is committed;
owner quick checks and E's final composition checks pass. No independent review
has been invoked by E. Package, native/VM and Chromium execution remain unrun.
The lead owns acceptance, reviewer invocation and monitored longer checks.

## Request, acceptance and limits

Initiative `2026-12-02-codex-provider-fallback`:
[plan](plan.md), [design](design.md), [state](state.md).
The user requested individual worker providers alongside whole-session switching,
and Nix-configured cyber fallback to subscription Daybreak Blue, including a
model change on subscription. Implementation was authorized with preservation
of the failing worker's actual reasoning effort. Codex is required; Pi retains
compatible shared reads and explicit unsupported mutation.

Acceptance: stable original worker identity/inheritance; individual/all-worker/
workspace-default selection; exact terminal `cyberPolicy` and opt-in
`usageLimitExceeded`; exact target/effort validation; one charged transition;
durable original operation and continuation receipts; ordinary browser-independent
scheduler; sibling isolation, preserved history and accurate held/unknown outcomes.
No original-prompt replay or success inferred solely from switching.

Site policy: actual source IDs `codex-lb` and `openai`, target
`openai` / `gpt-daybreak-blue-latest`, cyber only, continuation enabled, one
transition, no reasoning override or usage rule. Native Codex stays at 0.172.0.
Non-goals: policy editor, another dispatcher/ledger/provider service, text/HTTP429
matching, automatic switch-back/probing, broad Pi execution, native upgrade or
new catalog/credential framework. Merge and deployment are separately unapproved.

## Risk and reviewer

High risk: persisted provider/retry authority, strict Go/Ruby codecs, public and
host/package contracts, operation admission, partial effects and forward recovery.
Lead selected retained `reviewer0`, saved `gpt-6.1-sol` / `xhigh`, for all four
lanes: general; architecture and repetition; scope and proportionality; risk and
compatibility. Lead rechecks eligibility/settings at invocation. E read the review
skill and all four references and has not performed independent self-review.

## Exact final ranges and publication

Feature ref in each repository: `refs/heads/2026-12-02-codex-provider-fallback`.
Worktrees are beneath
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-02-codex-provider-fallback/`.

| Repository / suffix | Final review base | Full final head / tree | Evidence |
| --- | --- | --- | --- |
| `git@github.com:aither64/codex-web.git` / `codex-web` | `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` | `e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd` / `03ebc38ed844b9fadb0b8a8ef6593ecca26aa978` | [A](package-A-evidence.md); owner SSH equality, clean tree, lead accepted/CI passed |
| `git@github.com:aither64/dev-workspace.git` / `dev-workspace` | `4e996b25b662259cc01f4469579bfbaceb1b9054` | `be3f0924c125375fb270b0f6b78f64ecdc114f3a` / `d4b44707536b87f29fcfdc0b9ac39ad76f4fe949` | [B](package-B-evidence.md), [C](package-C-evidence.md), [D](package-D-evidence.md); B and E independently verified SSH equality |
| `git@github.com:aither64/vpsfree-cz-workspace.git` / `workspace` | current shared master `9677587af76512e29a9ccb8d024110643b86e238` | `a634f83e3389d84576b207d6d79204c8ef0a5e60` / `70fd40406a9f25cb363d624320dc6924f4df01b7` | [E](package-E-evidence.md); exact-lease feature publication and fresh SSH equality |
| `git@github.com:vpsfreecz/vpsfree-cz-configuration.git` / `vpsfree-cz-configuration` | `77f66c16b95b735e8077ff1c6c46ce43f6a2547c` | `bcccffacff433e6048218f8b85e9b607d299c314` / `a1772e8b4830ecd080c258e1ec7d8ec03ab90f2f` | E; confctl-generated single lock commit, ordinary hooks and SSH equality |

All four exact comparisons were captured successfully with
`dev-session worktree capture-comparison ... --base BASE --head HEAD --as-is`.
A/B supplied their own receipts; E captured only its workspace/configuration.
No branch is integrated. E's two worktrees and index are clean.

## Complete commit series and history disposition

CW: one commit,
`e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd conversation: expose worker provider selection and target catalogs`.

DW: two commits, in order:

1. `241e76b2e4425a5b70a9dbb770dd451089c0d4fc codex: add worker provider selection and guarded fallback`
2. `be3f0924c125375fb270b0f6b78f64ecdc114f3a test: cover automatic worker fallback in the managed native fixture`

B/C/D feature source is one coherent commit, as approved from B's supplied cycle:
B executor → C guard → B state/hidden helper; C scheduler → D snapshot; D adapter
→ B selection/CW API. Atomic host/runtime schemas and immediately required CW
pin/vendor belong to that same feature. B preserved C23+D25 staged mode/OIDs,
then B56 completed the exact 104-path union. C/D retain technical/fix ownership;
B was the named committer. The separate two-file test commit completes the
original required native scenario and adds no product/schema/dependency change.
Final DW range: 106 paths, 7,329 insertions / 654 deletions. Retain both reviewable
commits as directed; no provisional stubs or obsolete implementation prefix.

Workspace substantive series, in order:

1. `bb1c945ba05c9bef1b33431e0e076429e2bf467d Configure cyber failures to use subscription Daybreak Blue`
2. `a634f83e3389d84576b207d6d79204c8ef0a5e60 Select the worker provider fallback runtime`

Workspace remote default remains `9f2f70da37eb34f9d0b5d0531686917add13489d`.
Before those two commits, the published feature inherits shared tracking-only
commits `f74ae6d60924d265063873100b0ae088ee32d0eb` and
`9677587af76512e29a9ccb8d024110643b86e238`. Their reusable-source diff is empty;
the complete remote-base ancestry is those two tracking commits followed by the
two substantive commits above. Review against shared master967 for feature scope;
the inherited tracking commits are disclosed, not hidden feature changes.

Original published policy range9f2..37cc rebased onto f74 as c8fbe9a, then the
two-commit f74..8f9a1d8 range rebased onto fresh shared master967. Both range-diff
receipts are `=` with no conflicts. Final feature range has five paths, 78
insertions / 10 deletions. E evidence preserves full old/new SHAs and ranges.

Configuration: one commit,
`bcccffacff433e6048218f8b85e9b607d299c314 inputs: set devWorkspace to be3f0924`,
`flake.lock` only, 7 insertions / 7 deletions. Generated changelog retains both
DW commits and the actual original4e996 → finalbe3 range.

### Dependency streams

| Stream | Final selection / disposition |
| --- | --- |
| DW CW module/flake/vendor | Single feature stream in241e76: CW `e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd`, module `v0.0.0-20261202152730-e1c19b879fc8`, narHash `sha256-mjhtiTYpdRG0Hezh4ZQ2Q6qc12UIcT0uIqingD20DMI=`, vendor `sha256-MdzF4EoWHbu0SshGDptF5BEkhZOgAiwkXXK4zXn6ubU=`. Test successor adds no second stream. |
| Workspace nested `vpsfree-dev-workspace/dev-workspace` | One final URL/generated-lock commit tobe3. Prepared241 URL/lock was never committed or published. |
| Configuration `dev-workspace` / role/input `devWorkspace` | One final generated lock commit tobe3. Old unpublished `bd2aebf2a5550501fa744eeb06bcafebf258a98a` pinning241 was removed by clean feature rebase to original77 and regenerated once, without reset, manual lock edit or hook bypass. |

Old241/configbd2 provenance remains in E execution evidence, with no deployed or
external consumer boundary requiring an intermediate pin. No stale repeated pin
commit remains. Independent review must assess the complete series and migration
inventory, including explicit history/consolidation conclusions.

## Formats, migration and compatibility provenance

CW/D/E introduce no persisted-state migration. B reports no new SQL migration;
C extends existing retry metadata/marker, not a new SQL migration stream. New
formats are unmerged, unreleased, undeployed and not written to live sessions;
only disposable fixtures exercised them. No eager migration or old-reader bypass.

| Format | Supported boundary (B/C authoritative evidence) |
| --- | --- |
| Provider1/2/3 | Strict meanings and legacy/scoped-v1/fork-v1 writers/recovery retained |
| Provider4 | Full original worker selections/reservations, selection/binding CAS; first new fork-v2 mutation publishes successor |
| Fork snapshot/journal/evidence1 | Existing recovery/lineage preserved |
| Fork snapshot/journal/evidence2 | Partial changed workers, untouched selected targets, complete origins and sealed history/settings; selection-only evidence has no self-link |
| Manifest6 / binding3 / authority3 | Untouched sessions remain readable in global provider4 |
| Manifest7 / binding4 / authority4 | Touched sessions retain validated original binding_origin_schema; strict host/package/read consumers updated together |
| Retry legacy1/2/3 | Original shapes/gates retained; no blanket any-JSON fallback admission |
| Retry3 marker providerFallback:1 | Marker+directory synced before dependent metadata/origin proof; capability turnRetryProviderFallback:1; retained after terminal/Stop. Malformed/unknown/unreadable content rejects even capable packages |

B preparation/activation gates new worker state on binding4/fork2/authority4 and
fallback only on valid marked retry evidence. Go refuses unmarked new metadata.
After a new boundary exists, recover with a compatible forward package and the
original operation/target. Do not remove journals, markers, receipts or lineage
to permit downgrade. Disabling rules stops new automation, preserving accepted
operations and worker choices. Preserve historical native receipts and old journal
recovery. Final independent review must assess this complete ordered inventory.

## Owner scope and verification

A/B/C/D evidence contains full changed-file inventories, actual commands, final
source attribution, diagnosed failures and limits. E did not recreate passing
checks or owner analysis. B's final receipt binds C/D source to the final union.

| Owner | Scope and passing quick evidence | Remaining limits |
| --- | --- | --- |
| A | CW optional neutral worker-provider API/browser methods, exact hidden/provider model catalogs and docs. Focused Go/Node/browser, coverage and exact native0.172 experimental corpus pass; lead accepted/CI passed. | Full original Go command exited1 for existing 108-byte AF_UNIX TMPDIR fixture; exact unchanged test passes with TMPDIR=/tmp, other passing suite scope retained. Do not relabel original full command green. |
| B | Worker codecs/authority/fork transaction/host gates, required CW/vendor, provider docs. Ruby corpus156/329, projection8/130, final writer/admission13/404, syntax and focused Go codec/reader/model-helper/worker-host batches pass. | Vendor-only expected hash mismatch discovered final hash; it is not a passing application build. |
| C | Strict Nix/pure policy, typed matching, one-charge fallback, source/destination proof and marker/Stop. Policy/controller/wire/marker/web checks and14 Nix assertions pass; exact durations/failures retained in C. | Complete managed native path now prepared in B's maintained fixture; no native success claimed from smaller wire/Stop tests. |
| D | Existing worker settings/Team controls, capability adapter, selected-worker catalogs/limits/readouts and bounded readers. Node28, syntax and focused Go provider/settings/reader cases pass. | Prepared Chromium fixture not executed before review; temporary pre-pin modfile evidence scoped honestly. |
| B fixture successor | Native-disabled tagged compile `-run '^$'` passes0.062s; one-shot cyber handler/proxy/source wiring contracts pass0.350s; whitespace passes. | Full native/VM/inference unrun. |
| E | Nix parse/exact site policy, Ruby deployment4/19 and instructions10/234, local links/whitespace, patch-equivalent rebases, final semantic locks, deployment checker and exact committed Nix evaluation pass. Config Nix shell/hooks and exact SSH publication pass. | Composition/package derivations evaluated only, not built. No source/feature check rerun for metadata-only operations. |

Workspace has no declared hooks. Configuration has active Overcommit Nixfmt/
RuboCop; normal generated pin pre-commit passes, commit-msg passes with generated
TextWidth warnings retained. No bypass or generated-message reformat. Configuration
has only scheduled/manual daily-update workflow, not branch-push CI; workspace
has no workflow. Lead retains DW/CW CI observation and final review.

## Final source and input receipt

Both locks select DW `be3f0924c125375fb270b0f6b78f64ecdc114f3a`, narHash
`sha256-KhtSMDh0K8CiHaZhMbIcEAqlYM1Y49ryX2Tz3Wglmy4=`, and CW e1c19/hash
above. Exactly those two nodes differ from each baseline. Node sets, all edges/
follows and all sibling nodes are unchanged. Extension full node remains
`39470c642bace7a09d25194aea30100575c5efe2`,
`sha256-UIx+27RBpsrPky38nNG0GKTGvppCGqvkks8kauD9i5E=`.
No top-level runtime input, incidental node deduplication or extension lock edit.

Workspace lock SHA256:
`d2f8855dc476b80c08708cf95e377b0433ba6e0bdc443691ab16738729ea7324`.
Configuration lock SHA256:
`3886ff5b5b8a14ba687266e3413b81e594c84e1fadd885da8d8e9e7418cb8d32`.
Complete public lock graphs/identity receipt is local ignored+untracked
`final-composition.json`, SHA256
`fe72d81a4d83afbedb0ef02189f8d22972b0f868f4fbe83fc75401a1775aa0e3`.
It contains no credentials or private provider configuration.

Committed locked-Git Nix evaluation binds:

| Item | Exact store identity (evaluated, not built) |
| --- | --- |
| Workspace source | `/nix/store/n0wx1i2rvy2x7vlxmzcxadwd421f921s-source` |
| DW source | `/nix/store/pgxnbmdzych1lh1837rzq6fziy4z3rf7-source` |
| CW source | `/nix/store/cqvnb56y2229mm4c0wdhlkqd87xcpxgf-source` |
| Extension source | `/nix/store/rgxvfasyrf05m0xam39qiy26dv6w5f71-source` |
| Configured package derivation | `/nix/store/nvfcywbq3z94brgrc8w3lfiwkvlw5a2p-dev-workspace-0.2.0.drv` |
| Predicted configured output | `/nix/store/3v42zql4yz3v9l1mqisphxzgamfraf6m-dev-workspace-0.2.0` |
| Composition check derivation | `/nix/store/alf2xrc0bc18rzfp087562lfi6bln7wb-workspace-provider-fallback-composition-tests.drv` |
| Selected native root/version | `/nix/store/k54kil61f632n1y8jxqv3rsh86dbapqm-codex-0.172.0`, `0.172.0` |

The existing deployment checker passes at these final locks. Configuration
channel dev-workspace → role/input devWorkspace selects aitherdev's host module;
application stays in the user profile. This is matching input preparation, not
an activation/system/profile receipt.

## Interfaces, consumers and documentation

| Owning interface | Consumers / authoritative explanation |
| --- | --- |
| CW optional WorkerProviderClient and trusted ListModelsWithOptions | DW worker adapter, existing conversation browser/Team controls, exact configured target validation; CW README.md and docs/reference.md (A). Pi mutation unsupported, shared reads/settings retained. Native paths/credentials stay adapter-owned. |
| DW provider authority/fork/CAS and strict package contract | Session manifest/authority, team/runtime sends/resume, host helpers, history/receipt and web readouts; docs/codex-providers.md (B/D). Full original BindingKey remains visible identity; native child is applied routing. |
| DW retry/fallback admission/marker | Ordinary scheduler, provider source guard, sealed lineage, fresh destination, activity/Stop; docs/turn-retry-recovery.md (C). No source pending tuple/proof transplant. |
| Optional providerFallbackConfig | Existing workspace extension package override; installed strict share/dev-workspace/provider-fallback.json (C/E). No extension source or credential/catalog interface added. |
| Matching host/runtime input | Configuration dev-workspace/devWorkspace and workspace nested runtime; workspace deployment procedure and configuration docs/operations/codex-providers-aitherdev.md (E). |

Documentation routing/fidelity:

- Library target discovery and worker operations → maintainers/reference → CW
  README.md entry point and docs/reference.md; A checks and lead prose pass.
- Selection/transaction/schema/forward recovery → maintainers/operators/reference
  → DW docs/codex-providers.md; B owns technical content, D UI opening/link.
- Existing worker controls/Team behavior → portal users/how-to-reference → DW
  docs/worker-provider-settings.md, linked from provider guide; D checks/prose pass.
- Typed policy, continuation, Stop and marker cutoff → maintainers/recovery → DW
  docs/turn-retry-recovery.md, existing README link; C checks/prose pass.
- Concrete site rule/disable behavior → operators/reusable operations → workspace
  docs/operations/provider-fallback.md, deployment pointer; E projection/links and
  lead writing pass.
- Exact revisions/checks/individual rollout → session execution records only;
  configuration contains no deployment receipt/generated artifacts. Routine pin
  requires no separate config docs commit. No doc move or supported-upgrade
  retirement. Reviewer independently assesses placement/preservation and final
  source correspondence, rather than treating this inventory as a conclusion.

## Prepared post-review checks and execution prerequisites

B's Required managed native fixture completion section gives exact maintained
sources: portal/cmd/workspace-portal/provider_fork_integration_test.go and
naming_runtime_integration_test.go, build tag naming_runtime_integration.
The existing TestManagedProviderForkPortalIntegration now retains manual recovery
and adds codex-lb → openai/Blue at high effort and openai/nonBlue → openai/Blue at
xhigh. Public policy enrollment precedes scoped one-shot cyber failure. Ordinary
run-portal scheduler owns switch/continuation, not direct controller.Step,
fabricated proof or manual continuation. Proxy/final assertions prove actual
native cyberPolicy/context, inherited history, source release, fresh destination
proof, exact receipts, one worker/transition/continuation and sibling isolation.

Use the explicit immutable configured package above. Fixed installed policy must
be read-only mode444, no ambient override, included in manifest PackageFiles;
expected source-derived installed SHA256 is
`ade4eb12fa2c0783cc8c84769afe660e4f9964462d3678bef7eb23aa375ba076`.
Fixture host catalog supplies actual codex-lb/openai IDs and retains pool-b for
manual cases; no real endpoints/credentials are used.

Existing manifest/environment interface selects explicit package/source/binary:
MANAGED_NAMING_SMOKE_{VM,MANIFEST,PACKAGE,SOURCE,BINARY}. VM identity is
`disposable-nixos-user-manager-v1`; UID1000, user manager, cgroup2 and existing
nft denied-egress/canary guards are required. Native executable is
`PACKAGE/libexec/codex/libexec/codex/bin/codex`, version0.172.0, SHA256
`f73aeb0f2b64a1b8ad9b45705722ad9fd34fc1a59ea3ed08460a010766fc7dcd`,
source `/nix/store/06gr2x0sp5fzjjybbwkf6ngd72ssbszg-source`.

```sh
"$MANAGED_NAMING_SMOKE_BINARY" -test.v -test.count=1 -test.failfast -test.timeout=600s -test.run='^TestManagedProviderForkPortalIntegration$'
```

Expected2–6 minutes, hard600s, existing30s cleanup/report tail. Stop at first
failure, deadline, egress/canary breach or uncertain owned-process cleanup; no
retry/new operation until owner diagnosis. Lead monitor owns long execution;
B/C/architect receive concrete failures. Metadata/synthetic tests do not prove
live subscription entitlement.

Executable preparation is separate from completed source readiness. No maintained
repository VM flake output/driver exists; B identified an existing session-only
template with workspaceRef/headsFile parameters that composes the candidate,
tagged binary, immutable manifest and standard runNixOSTest environment. E verified
its source ordinary through the installed private sensitivity authority and
agreeing manifest. The adaptation is ignored/untracked local
`native-preparation/recipe.nix`, SHA256
`606d3d9b916b7aab5a1887ec52ae8c9701821bb24d360c223aae5d1d196877e2`;
exact heads are in `native-preparation/heads.json`, SHA256
`d2c29edddbc0a30f2080e15734091dbb503952e6ea4e6f99191bfd87bb5abae4`.
Nix syntax parses; only policy resource/hash/mode and focused case selection
changed. Existing guards and unsafeDiscardStringContext fix are preserved.
`native-preparation/launch.txt` supplies the exact post-review build/test argv,
logs, source/graph/manifest plan, durations and stop conditions. KVM is accessible
and selected native schema/model source prerequisites are readable. Exact
build-produced VM driver, fixture binary/hash and manifest store paths follow
authorized post-review build, not a guessed source-review prerequisite.
No new harness or product interface is proposed. If that existing template cannot
satisfy its established args/guards, expose the exact seam before any expansion.

After complete independent review: monitored configured package/composition build,
matching aitherdev configuration build, this focused managed native command, and
D's existing Chromium Team/settings fixture. All remain unrun. No broader naming
campaign, machine reservation, selected-package switch, activation, merge,
deployment or session lifecycle action is authorized by E's composition window.

## Handoff

E's source/index/commit/push composition window is released. No unfinished or
uncertain E command remains. Lead owns final packet acceptance and independent
review; E retains composition follow-up fixes and post-review launch-input prep.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
