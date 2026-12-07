# Corrected worker fallback: affected-review packet

Final source, owner focused checks and E composition/input preparation are complete.
Ready for lead packet acceptance and affected review by the same reviewer. This
is not an independent-review result or permission for long checks/integration.
Original full review and ranges remain in [review.md](review.md) and
[pre-successor packet](review-packet-original.md). No build/native/Chromium run.

## Exact final ranges

All use feature ref refs/heads/2026-12-02-codex-provider-fallback, SSH remotes,
clean source/index and captured comparisons. A's unchanged CW capture is retained;
B supplied its final DW capture; E captured only its workspace/configuration.

| Repository | Base → full head | Final tree |
| --- | --- | --- |
| CW / git@github.com:aither64/codex-web.git | `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` → `e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd` | `03ebc38ed844b9fadb0b8a8ef6593ecca26aa978` |
| DW / git@github.com:aither64/dev-workspace.git | `4e996b25b662259cc01f4469579bfbaceb1b9054` → `1c09580f914f13c1bf5a1731d9fa191ddb3738e6` | `de0c1e4628619cdc6634d8ad7c28ac550620d33d` |
| Workspace / git@github.com:aither64/vpsfree-cz-workspace.git | shared master `9677587af76512e29a9ccb8d024110643b86e238` → `e918e3d90ba7c60aeeb8166f824155dfab8e4cae` | `a897140e7cb4a7b16f86d0605d7915bb81070dcc` |
| Configuration / git@github.com:vpsfreecz/vpsfree-cz-configuration.git | `77f66c16b95b735e8077ff1c6c46ce43f6a2547c` → `cb34cd5a4db35db4f393bac6383685c39599527a` | `e717b93e49e668929b914de3a9d9fb3b47452e22` |

## Original findings and accepted focused corrections

Original reviewer0 (retained gpt-6.1-sol/xhigh) independently accepted request
scope/proportionality, coherent history, consolidated pins, format/migration
lineage and documentation placement for the original frozen ranges. It found
F1 Blocking and F2–F5 Important; it did not approve readiness. Lead accepted the
owners' focused correction evidence. New F1 permission behavior requires affected
independent review; prior conclusions are preserved, not silently transferred.
Overall risk remains high. Lead invokes the same reviewer for affected lanes;
F1 implicates general, risk/compatibility and architecture. Unchanged scope does
not require a new scope design or whole project re-investigation.

| Finding | Owning correction and evidence |
| --- | --- |
| F1: missing child grant / unrelated grants cleared | B RecoveryStore.ProjectCodexWorkerBindings uses typed Source/Destination bindings under existing atomic record Update: preserve unrelated entries, remove changed source IDs, transfer only exact current same-epoch source permission with automatic admission, retain acknowledged child grants on retry. C WithProviderFallbackCommittedPublication validates exact source proof/key/socket/config/tracking/policy/Stop under retry admission through one callback/ack. B first proves committed mapping, loaded failed child/settings and inherited history under outer locks. No source grant reconstruction, new store/schema, relaxed destination admission or internal retry. Product wire test now uses genuine source permission and product projection rather than seeding a child grant. [B](package-B-evidence.md), [C](package-C-evidence.md). |
| F2: authority3-only consumers | Archive preparation and current-lead instruction readers require exact authority schema matching validated manifest binding schema. Old3/new4 positives and crossed-schema/revision/incarnation negatives retained. B owns source and final regression. |
| F3: schema4 watch bypass | D extends existing bound watch/save/resume paths to supported schema4 while retaining current identity, eligibility, package, grant/epoch, operation and saved-marker provenance. No new watch subsystem. [D](package-D-evidence.md). |
| F4: default/picker recovery catalog | D validates actual worker provider plus exact hidden retained model/effort, preserving ordinary picker filtering. Mixed lead/high and member/xhigh Blue recovery positives and invalid/stale/ineligible negatives covered. |
| F5: static declaration regression | D restores separate currentThreadId declaration with identical behavior; existing static test and Node syntax pass. |

Focused evidence supplied by owners, not recreated by E: B session0.359s/
cmd14.205s transaction/archive/projection batch and F2 web1.014s pass. C's25.081s
product publication/wire/Stop batch passed except two invalid negative-fixture
setups; only those corrected epoch/binding cases reran and passed0.736s, unchanged
passing scope retained. D watch/cold/hidden/startup cases pass after its nil-blocker
fixture correction; F5 isolated static test passes0.064s. Exact commands, earlier
failures and scopes remain in B/C/D records. No full-suite green claim.

Additional completed historical CI failure: old241 andbe3 runs failed the same
Ruby positive creation-writer fixture still forcing3/1/3. B changed only that
fixture's selected map to4/2/4 and corresponding same-value float negatives;
product admission remained strict. Exact affected command in B evidence passes
1 run/101 assertions,3.003s. Old CI failures remain failures; no full current CI
success is claimed. Native-disabled tagged compile0.066s fromc331 remains valid
for unchanged Go/tag source after this Ruby-only correction; it was not repeated.

## Final history, deltas and unchanged formats

Complete feature commit series:

- CW: `e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd` shared worker operation/catalogs.
- DW core: `15669c2cc996405e87b66c0b7b716390aedc2f92` (tree `c1b1894be0b02a8582d8fb54994a4764f0b81766`), coherent B/C/D feature with all accepted owning fixes folded.
- DW test: `1c09580f914f13c1bf5a1731d9fa191ddb3738e6`, separately reviewable maintained native fixture. Full range111 paths,8,398 additions/677 deletions.
- Workspace: unchanged policy `bb1c945ba05c9bef1b33431e0e076429e2bf467d`, then one final pin `e918e3d90ba7c60aeeb8166f824155dfab8e4cae`.
- Configuration: one generated channel pin `cb34cd5a4db35db4f393bac6383685c39599527a`, with full original4e996→final1c095 changelog and both DW commits.

Workspace remote-base ancestry also contains shared tracking-only f74ae6d6 and
9677587a between remote9f2f70d and the two substantive commits; full SHAs and
independent tracking-only conclusion remain in the original packet/review. Fresh
fetch left shared master967 and configuration default77 unchanged. Policy
range-diff remains `=`; complete new feature equivalence is NOT claimed for F1.

Original reviewed DW4e996..be3 → final:17 paths,1,073 additions/27 deletions.
The last c331→final delta is only the Ruby fixture,2 additions/2 deletions.
Exact changed-file inventory and staged-tree proof are in B's final receipt.
Native fixture raw patch/range-diff is unchanged transitively be3=c331=1c095.
No fixup prefix remains; original241/be3 and checkpoint5eb/c331 are retained by B
refs. E retains originala634/bccc refs and c060/6bc9 checkpoint refs plus local
original packet/graph/recipe/heads/launch snapshots. No external/deployed state
boundary requires stale intermediate pin commits.

Each stream is consolidated: one DW CW module/flake/vendor selection toe1c19;
one workspace nested DW URL/lock to1c095; one config dev-workspace/devWorkspace
pin to the same head. Superseded unapplied E pins were removed through clean
feature rebases and regenerated ordinary commands, not reset/manual lock edits.
Explicit-lease feature pushes preserve ownership and exact remote equality.

No new SQL migration, persisted schema, marker/capability version, native/CW/
vendor or policy change in corrections. Original provider1/2/3 legacy recovery
and new provider4, fork evidence2, manifest7/binding4/authority4, retry3
providerFallback:1 lineage/forward-recovery conclusions remain applicable. New
permission semantics update existing fields, not another format. No live state,
release, merge or deployment occurred; do not strip records/markers to downgrade.

## Final composition and executable preparation

Only DW differs from original reviewed locks. Node sets/edges/follows, CW e1c19,
extension39470c and siblings are unchanged. Final DW narHash
`sha256-L2GhkeDxi+cs3H7m8sMdaEcwEmiSDLN84rgVg0YNsZo=`.
Workspace lock SHA `cdafe0c88b82ab14cda26aa8c31e56f2c6f6f68ffca540323d3af6dc64d61b12`;
configuration lock SHA `da21de6e33e6c14e4b5696548965ce885b554005b8b2ca56e05534fa8feccf28`.
Existing deployment checker passes. Nix parsing/whitespace and final locked-Git
evaluation pass; no source tests were rerun by E. Config Overcommit passes with
normal generated TextWidth warnings preserved; no hook bypass/message rewrite.
All changed comparisons captured, including B's final DW receipt. CW unchanged.

Full local ignored/untracked source/lock receipt: final-composition.json SHA
`2e16c380151b6291c1f6dcbe9c139413ef0a306f322390ae898f5def81218725`.
Evaluated source/store identities (not built outputs):

| Item | Exact identity |
| --- | --- |
| Configured package derivation | `/nix/store/0701idspqkd604x6f7vq5r6sfc50i3aj-dev-workspace-0.2.0.drv` |
| Predicted configured output | `/nix/store/7x4f93maadr3y7h21zlsv86pxhaba4jy-dev-workspace-0.2.0` |
| Composition check | `/nix/store/pyz440876698zxyn4dkvkddrc62p3s3s-workspace-provider-fallback-composition-tests.drv` |
| Maintained source package check, doCheck=true | `/nix/store/a40sy51d7x9rvpx768pi0scp5bma05rj-dev-workspace-0.2.0.drv` |
| Predicted source-check output | `/nix/store/k6sr3yn7a5w21639dky3xb66f05fhyzh-dev-workspace-0.2.0` |
| DW source | `/nix/store/rhcaf2xg7irqvyq4s2zrp0g1a7i60l1x-source` |
| Workspace source | `/nix/store/sj6n25ibdggl8757ganyj3xi9x6qp1dd-source` |
| CW source | `/nix/store/cqvnb56y2229mm4c0wdhlkqd87xcpxgf-source` |
| Extension source | `/nix/store/rgxvfasyrf05m0xam39qiy26dv6w5f71-source` |
| Native root/version | `/nix/store/k54kil61f632n1y8jxqv3rsh86dbapqm-codex-0.172.0 / 0.172.0` |

Maintained source check is explicit and distinct from default/composition:
`nix build --no-link --print-build-logs github:aither64/dev-workspace/1c09580f914f13c1bf5a1731d9fa191ddb3738e6#checks.x86_64-linux.package`.
It runs declared Go/pin/protocol/Node/review-assets checks, not separate Ruby
aggregates, tagged native/VM or targeted Chromium. No measured full-check duration
or whole-derivation deadline is invented; preserve exact derivation/input/log
receipts and stop/diagnose the first failure.

Local native recipe is unchanged SHA
`606d3d9b916b7aab5a1887ec52ae8c9701821bb24d360c223aae5d1d196877e2`;
parameter heads refreshed SHA
`02bb9bcee4db09023d02f635b97f797b4fba4f953304aa0276cfcb15a21faea5`.
Original verified-ordinary sensitivity/adaptation proof and reviewed snapshots
are retained. No new harness or recipe code change. Fixed policy remains cyber
only, codex-lb/openai → openai/Blue, no effort/usage override; installed manifest
resource expected SHA ade4eb12fa2c0783cc8c84769afe660e4f9964462d3678bef7eb23aa375ba076,
mode444. Native0.172/source/hash and all source/manifest/UID/user-manager/cgroup/
nft/canary/ancestry guards are unchanged.

Refreshed ignored/untracked native-preparation/launch.txt SHA
`2191ef10062421d3377dc60762d77be1d271d0891847d357d2a8a4cafc2d2fcf`
contains exact callable source-package, configured composition, host configuration
and focused VM argv/log plans against final inputs. Native command remains
TestManagedProviderForkPortalIntegration, naming_runtime_integration tag,
Go600s/guest660s, one existing fixture with manual recovery and two complete
automatic scheduler cases. Expected native2–6m; existing30s cleanup tail. VM/
binary/manifest build-produced paths follow authorized post-review build, not a
pre-review guess. D owns separate final Chromium brief.

All long checks remain unrun and held for affected-review disposition. No machine,
profile switch, default integration, deployment or lifecycle permission. Root owns
monitor registration; E/B/C/D diagnose actual failures within their packages.

## Documentation and handoff

Original consumer/doc-routing inventory and placement conclusions remain in the
original packet/review; no move, retirement, catalog/framework or unrelated scope
was added. Only owning DW docs/codex-providers.md gains scoped grant/Stop/
idempotent/held-continuation explanation, main prose pass completed by lead.
Consumers remain the existing provider executor/recovery store/retry admission,
strict session readers/watches and selected-worker model recovery. Inspect the
new F1 contract and its callers independently; earlier review is not acceptance
of that substantive delta. No hidden self-review conclusion is supplied.

E composition window released with clean indexes/worktrees and exact feature SSH
equality; all E commands have exited with no uncertain effects. Lead owns packet
acceptance and same-reviewer invocation. E retains follow-up and launch-input
ownership. Long checks remain prepared only.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
