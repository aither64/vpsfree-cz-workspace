# Current Numtide correction: final source review

Accepted 2026-12-01: reviewer0, saved gpt-6.1-sol/xhigh/read_only, HIGH/all4,
NO FINDINGS. Complete history/pin consolidation and NO MIGRATIONS confirmed.
Original report is preserved in private `numtide-final-review.log` and the
conversation. Exact CI target evidence is accepted; artifacts/live deployment
remain separate. No review fix or rerun is selected.

All intended runtime, consumer and instruction changes are committed, published
and quick-check complete. This packet supersedes the historical packets below.
Risk: **HIGH** (native packaging, cross-project consumption and rollout/recovery
instructions). Assigned lanes: general, architecture/repetition,
scope/proportionality, risk/compatibility. Reviewer0 retains Sol/xhigh/read_only;
no reviewer setting override or nested review is permitted.

## Requested outcome and boundaries

Use unchanged Codex 0.172.0 from an exact matching llm-agents.nix revision and
Numtide's signed binary cache. Remove the local native override and prevent CI
from compiling it on a cache miss. Update all owning Codex update instructions.
User also authorized necessary consumer alignment, merges to the three existing
master targets, deployment to aitherdev and release of our own eventual machine
reservation after verified effects and integrated deployed lineage. Daybreak
availability remains unchanged. No floating dependency, private cache, fabricated
standalone helper, source-compile fallback, migration or broader feature is wanted.

## Exact source ranges and complete owned series

All worktrees are below `worktrees/2026-11-08-codex-version-update/`.

| Repository/worktree | Base | Final head | Complete owned series |
| --- | --- | --- | --- |
| aither64/dev-workspace / dev-workspace-numtide-cache | 2697283aa8ff4989d8463b671d8136106a2c19ea | c38ad71f10b1d40006118befeb434c9c1f24b9f1 | c38ad71f: one inseparable native selection, wrapper compatibility, gate, tests and owning docs purpose |
| aither64/vpsfree-cz-workspace / workspace-codex-update-docs | ca265db78b550d4ddfdbc74d52cb64aa1a864016 | 7e9629081e83ce313c41ea814aba200aad0ea9b8 | c2bed57a697ff2c23b6f204ba445466b80403cba skills; 7e962908 one runtime pin |
| vpsfreecz/vpsfree-cz-configuration / configuration-codex-update-docs | 82cbe466ffeb1af598a344965f03b45ab7a06f08 | 22302f2151a8ef19776a0793a4b6d87064583589 | a2cb2f81387f06de9b29dfa3e4ca115defd1bfea skills; 22302f21 one generated runtime channel pin |

Runtime tree4e45fce1c76b04bb42cb6aefd9fd0b9150857b49; W tree
fb7137a7d4d0e04cdb16275e2f16569f4d7d3717; C tree
f4b423d18693b5b20f979db1551a710e8002ce7d. Final diff: runtime nine files
+274/-133, W three files +41/-25, C two files +35/-21. Use full `git log BASE..HEAD`
and `git diff --binary --full-index BASE HEAD` in each worktree; both complete
series and inventories are retained in the owner packets. Lead sampled clean
W/C status, full owned series and exact diffstats after delivery.

Runtime owned files: flake.nix/lock, deletion of nix/codex-native.nix,
nix/codex-package.nix, nix/tests/codex-package.nix,
nix/tests/package-check-separation.nix, .github/workflows/check.yml,
docs/codex-package.md, skills/update-dev-workspace-codex/SKILL.md.
W files: flake.nix/lock and skills/update-codex/SKILL.md.
C files: flake.lock and skills/update-aitherdev-codex/SKILL.md.

## History, composition and compatibility

One final Numtide selection stream; one final runtime pin in each consumer.
No obsolete own pin/fixup tail or new migration/persisted format is reported.
Require independent history, stream consolidation and explicit migration
conclusions. Prior consumed refs remain preserved; no merged history was rewritten.

Runtime correction was replayed from857..298 onto the now-integrated269 base.
Independent expected-tree reconstruction before rebase equals final4e45; all1162
unowned mode/blob entries equal269. Range-diff differs only in unchanged context
for the preserved newer CW pin. Full historical857..c38 inventory contains seven
inherited unchanged commits plus our one purpose. It is context, not seven new
unreviewed purposes or authority to rewrite them. The scoped exact-base review
reference is supplied separately if needed.

Both instruction replays preserve accepted skill bytes. W's later default movement
was tracking-only; both owned commits have range-diff equality and the entire
old/new tree delta equals the base's tracking delta. C generated tree/message
is unchanged, including its permitted TextWidth warning. Only runtime plus five
Numtide dependency nodes change in each consumer; node counts/IDs, sibling
objects, edges/follows and extension/CW/Pi/root-nixpkgs/provider/site selections
are preserved. No sibling llm-agents channel is updated. Both consumers resolve
to the same raw stock output. Top-level system/profile artifacts are not built yet.

## Native and verification evidence

Selected llm-agents revision e1a90eec444a532409ed3f7d30895291630c04d9;
raw drv03gw19gvinqlczcfd6d96nq90hj48za0 ->
k54kil61f632n1y8jxqv3rsh86dbapqm-codex-0.172.0. It is distinct from old custom29n.
One actual signed initially-empty-store import passed in37s, 19paths, with no
builders/fallback/IFD. Native bytes, ELF, required helpers/resources/completions
and references remain checked. Standalone codex-exec-server is an actual optional
capability: preserve supplied valid helpers, reject false declarations, and
retain main CLI codex exec-server. Do not equate every local execution path with
that CLI command. No shim, false executable or new native compilation exists.

B's final no-build evaluations prove raw/native and actual/fixture derivations
unchanged; earlier actual/fixture PASS receipts are reused. Existing workflow
contract assertions passed on the combined base with unchanged nd28 derivation.
Changed syntax/format/semantic graph checks pass; workflow bytes and prior
lint/selector proof are unchanged. Five consuming CI jobs have the no-build raw
native preflight while original application selectors remain intact.

I0's normal generators and hooks passed. Both raw native exports resolve to k54
under offline/noIFD/zerojobs/emptybuilders/no-substitutes/fallbackfalse; ordinary
store deriver is03gw. Genuine composed deployment-contract check passed0.141s.
Earlier docs/frontmatter/link/fence checks are reused after exact byte equality;
Python skill validator could not import PyYAML, so its result is not called PASS.
Declared-Ruby metadata/scaffold checks passed. No source or hook bypass occurred.

Current exact runtime CI run46533995415/attempt1/workflow354263807 is SUCCESS:
https://github.com/aither64/dev-workspace/actions/runs/46533995415/attempts/1
B package1ce4fcc7 now supplies complete ordinary package/codex-package and
creation receipts at selected-naming-b1a6cdf9.log:319890: named non-skipped target
steps succeeded and each original CI drv matches frozen exact-source metadata.
Outputs are jf1i4/24f3/g3s5 for package/codex-package/creation. After review, these
exact proven targets may replace local runs under design17742. No new
local acceptance campaign or timeout variant is selected. Old298 CI and old
native/Provider/incomplete receipts retain their original scope.

## Owning documentation and evidence routes

- Runtime package/native-cache/layout reference: docs/codex-package.md; runtime
  maintainer process: skills/update-dev-workspace-codex/SKILL.md. These own
  implementation constraints and cache-miss behavior, not an individual rollout.
- Cross-project maintainer composition/rollout: W skills/update-codex/SKILL.md.
  Configuration channels/system order: C skills/update-aitherdev-codex/SKILL.md.
  Both link to exact runtime owning anchors, preserve compatibility and recovery,
  and describe optional standalone capability accurately.
- Existing codex-web update skill and configuration Codex operations guide were
  checked and already route correctly; no extra document bundle was added.
- Exact source/quicks/history packets: existing private
  selected-naming-b1a6cdf9.log:319866 marker
  NUMTIDE_C38AD71_COMBINED_REPLAY_REVIEW_PACKET, and consumer-source-checks.log
  marker NUMTIDE_C38_CONSUMERS_COMPLETE_SOURCE_PACKET. Earlier source/fixture/cache
  evidence is linked within those packets. Read scoped markers, not entire logs.
- Design17503/17637/17675/17742 and current state own this rollout's decisions and
  execution limits. Runtime saved comparison269..c38 succeeded. W/C explicit
  alias captures refused as unregistered; full exact Git comparisons remain
  available. C was subsequently reattached through the normal helper with unknown
  initial base omitted, and its explicit82..223 comparison is saved. W retains
  the established exact Git-comparison fallback because its alternate workspace
  alias is unsupported; no invented base or registration is introduced.

All source windows and known effects are joined. Reviewer remains read-only and
returns findings/coverage without builds, retries, source edits or activation.
Require distinct conclusions for all four lanes, whole history/migrations and
documentation placement/preservation. Final source readiness is separate from
artifact preparation, machine ownership, deployment and verified claim release.

---

# Historical review packets below

# Current source review: archive correction + failure wait snapshot (2ec8a380)

## Artifact availability recovery b6734b39

The scoped recovery restored and retained the exact original P17d/Dbab/W18bc/Ccd4b
artifact graph after pressure GC. All11 original output/deriver/NAR tuples and
native/F/M/runner/config hashes match; six registered output roots plus six
protected derivation roots retain the required closure. The original binding
and executable commands below remain unchanged and UNEXECUTED. See the current
[recovery record](workspace-evidence.md#current-artifact-recovery-b6734b39--restored-and-retained)
and normal log marker `RECOVERY_B6734B39_FINAL`. This is artifact restoration,
not another source review or runtime acceptance. No root cleanup is scheduled.

## Successor delivery 20424d6f — mechanical publication and realized bindings

Source review957c095f below remains the accepted exact P17d/Dbab source review.
Both exact sources are now SSH-published, with distinct normal P registration
and preserved diagnostic/historical entries. Workspace18bc and configurationcd4b
are mechanically pinned to published P17d, each with its one final runtime pin
stream; generated confctl message/tree and normal hooks are preserved. The
composed deployment-contract check passed. No semantic source/default change or
new independent review was introduced.

The [actual binding](selected-successor-17d0ebba/built-binding.json) records the finite dry-run109/19, actual seven-root buildPASS353.036s,
all immutable source/input/output/deriver/NAR/native/compiler identities, complete
private evidence and runner equivalence. Full source series and immutable final
diff commands are in `selected-naming-b1a6cdf9.log` marker
`SUCCESSOR_DELIVERY_20424D6F_FINAL_SOURCE_HISTORY`; pin/publication details are in
its `SUCCESSOR_DELIVERY_20424D6F_PUBLICATION_PINS_COMPLETE` and final delivery marker.
[Workspace](workspace-evidence.md#current-successor-17d-delivery-20424d6f--published-and-built-runtime-pending)
and [configuration](configuration-evidence.md#current-exact-cd4b-successor-delivery-20424d6f--built-not-activated)
records distinguish actual successor outputs from historical successes.

Prepared commands, cwd `/home/aither/workspace/ai/vpsfree.cz/work/2026-11-08-codex-version-update`, remain **UNEXECUTED**:

```sh
nix --extra-experimental-features 'nix-command flakes' build --no-link --print-build-logs --max-jobs 1 --cores 8 --builders '' 'git+file:///home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-08-codex-version-update/dev-workspace-archive-preparation?rev=17d0ebba55fad7a296b65b0eb603cd5141fafd16#checks.x86_64-linux.session-archive-lifecycle'
/nix/store/583fyg5pjpw0q61kav9qivgpil54v5ib-nixos-test-driver-codex-0172-managed-naming/bin/nixos-test-driver --config /home/aither/workspace/ai/vpsfree.cz/work/2026-11-08-codex-version-update/selected-successor-17d0ebba/driver-config.json --output_directory /home/aither/workspace/ai/vpsfree.cz/work/2026-11-08-codex-version-update/selected-successor-17d0ebba/run-output
```

The archive command is the ordinary immutable declared check and executes all
original cases; its already-built standalone driver is1s41 and VMbxkr. It is not
a preparation-only command. Provider uses actual driver583f/VMxc98 with the
[prepared original runner](selected-successor-17d0ebba/test-script.py) and
[config](selected-successor-17d0ebba/driver-config.json), differing from actual
generated config6w1s only in test_script. Both driver global guards stay3600s.
Provider/Naming/HTTP retain600/660,300/360,300/360 Go/guest budgets, count1,
failfast, all original assertions, independent failure copies/journal/bare raise
and cleanup. Stop at first failure/unavailable result; no automatic retry.
Future successful-runtime costs are UNKNOWN (old archive417.591s was a failure,
not a success estimate); boot/setup/cleanup are distinct from per-case budgets.

No archive VM/full Provider/native/model/CI retry, activation, default integration,
claim, lifecycle, retention/GC or root action ran here. Current relevant missing
acceptance is original archive ALL cases; original Provider then Naming top/all5
then HTTP; independent hosted qualification; later system-before-profile rollout
and separately approved defaults. Reuse native/schema/state/creation/recovery/
unaffected Ruby only in recorded exact scope; accepted current affected archive
Ruby/source seams cover P's changed paths. Prior FAIL/UNRUN/unknown cleanup and
full-web baseline-vet FAIL remain unchanged. No new migration or pin stream.

**Ready for lead's ONE combined HIGH/all4 source review. No build/runtime release.**
User outcome is completing the Codex update while preserving conversations and
recovery. P fixes the actual archive identity-admission blocker; D carries that
exact correction into B's failure-only proxy snapshot. Review scope includes
complete history/migration lineage, compatibility, architecture and documentation.

Complete base for both: `e3102d0b7bc0e8904388d8019847df24f233d3b1`.

| Source | Affected base | Final head / tree |
| --- | --- | --- |
| Production P | `4c2e7d6d3a1aa4ef02516d6778812ec00fefb737` | `17d0ebba55fad7a296b65b0eb603cd5141fafd16` / `0d2ccbb6665a109e26c0d135ef32ee653f6a9e6d` |
| Diagnostic D | `67dfed97e8fa19c8c2e0e3397870f28c053027f4` | `bab10666d3736265e8e01f3cfe869a3c8db36498` / `e5dd94b8dd59bfa0a647b7671f2927f30f7b4abd` |

Both are clean, committed and unpublished. P retains shipping library
`f7b22deccea4dad0bb222dc982e84f905ca3b88a`/native f73a; D retains diagnostic
`ce7e98a11c45d2b7e570b81089c922bd94d9c109`. All 13 carried files are
byte-identical to P. Both affected binary patches are102403B,
SHA256 `16a16da7cf2a7f1274e5c87fbb1b5dd458c4820e1f8b91698c125d0c649b4e92`
(+1968/-51). The entire P-to-D diff equals the prior4c2-to-D67 diagnostic diff:
134036B/SHA256 `57e643d307d52dd73acc2ce63c82c76329fe935a1e77250d013e0a36abc64d90`.
Only flake.nix/lock, nix/workspace-portal.nix, portal/go.mod/sum, the two
Provider/naming tests and inherited Ruby agent-team-creation test differ.
No diagnostic dependency entered P.

The original4c2 real Ruby/Go RED and P4d's subsequent phase gap remain recorded.
Corrected P permits checking with durable starting/checking; rechecking also
permits lead_fixing_blockers/rechecking. Other phases and uncleared repair
fields refuse. Existing recovery readers still project running to paused;
the admitted preparation-only reader preserves durable running. I0's normal
worker/display reconciliation/fresh Ruby-to-Go regression covers both stale and
refreshed post-repair phases. Observation grants no mutation authority.
B's linked failure-only snapshot is synchronous, with bounded retained bytes/count
and no guaranteed wall bound or continuous-blocking/native-readiness/cause claim.

| Complete owner evidence | Existing record / markers |
| --- | --- |
| P RED/GREEN, corrected phase control, races, Ruby28/504, full history/joins | [consumer-source-checks.log](consumer-source-checks.log), `7DF_PHASE_CORRECTED_FINAL_SOURCE_17D0EBBA` and `7DF_PHASE_CORRECTED_FINAL_ALLJOINS_WINDOW_RETURNED` |
| B runtime/real-proxy/privacy/races, full D67 inventory | [selected-naming-b1a6cdf9.log](selected-naming-b1a6cdf9.log), `72D35A3A_FINAL_SOURCE`, offset18690115/length73565 |
| Full actual combined-D argv/cwd/output/tool bindings, series, equality, joins | same log, `SOURCE_ALIGNMENT_2EC8A380_RESUMED_QUICKS_LAUNCH/COMPLETE` and `SOURCE_ALIGNMENT_2EC8A380_FINAL_SOURCE_REVIEW` |
| Accepted d47/e6 and closed-phase clarification | [design.md](design.md),13044 onward |

Combined source checks: Go1.26.6/GCC15.2.0 from B's exact declared Nix store
tools, Ruby3.4.9, WebSocket1.8.14, selected Lce7 source hashes/module sum.
Wrapper copied inherited environment, prefixing only Go/GCC PATH and setting
GOPROXY=off/GOSUMDB=off/GOTOOLCHAIN=local; no cache-variable reset or fresh Nix
shell. Optional module metadata lookup failed with absent .info; exact source,
.mod/.zip/.ziphash existed. No cache repair/fetch; actual compilation passed.
Full commands/cwd are in the linked current receipt, including:

| Current check | Actual result / execution contract |
| --- | --- |
| `go test -mod=readonly -tags=naming_runtime_integration -c … ./cmd/workspace-portal` | PASS14.663s |
| `go test -mod=readonly -c … ./internal/web` | PASS19.956s |
| command.test: archive Fresh/Runtime/Parent/Mode + FailureWaitSnapshot/HistoryObservation/Delivery/RoundTrip/Cutoff | PASS9.260s, count1/timeout60s/v |
| web.test: PostRepair/Read/Input/Check/Threadless/RuntimeWaitRechecks | PASS16.923s, count1/timeout120s/v; helper compile8.704s separately, focused two-case4.443s,20s per-case contexts |
| `go vet -mod=readonly ./cmd/workspace-portal` | PASS3.243s; default vet enabled during compilation |
| gofmt / staged diff check | PASS |

Total wrapper64.115s includes compilation; intervals overlap and are not summed.
Reuse I0's unchanged Ruby/admission negatives and corrected normal8.386916s/
race11.653142s receipts (120s outer guard, focused execution below60s), and B's
unchanged snapshot/history races under the same Go/WebSocket/Lce7 inputs.
Broader command+web vet remains baseline FAIL/lostcancel at
preparation_test.go2332/2362, unchanged4c2 blob
`d35fa93a70a36d4753c923237cd284d44db302e9`; leak not established.
No analyzer disabled, Pi edit or native/VM confidence rerun.

Complete immutable series/final diff commands, from dev-workspace-unpatched:

```sh
BASE=e3102d0b7bc0e8904388d8019847df24f233d3b1
P=17d0ebba55fad7a296b65b0eb603cd5141fafd16
D=bab10666d3736265e8e01f3cfe869a3c8db36498
git log --reverse --format='%H %s' "$BASE..$P"
git diff --binary --no-ext-diff "$BASE" "$P"
git log --reverse --format='%H %s' "$BASE..$D"
git diff --binary --no-ext-diff "$BASE" "$D"
git diff --binary --no-ext-diff 4c2e7d6d3a1aa4ef02516d6778812ec00fefb737 "$P"
git diff --binary --no-ext-diff 67dfed97e8fa19c8c2e0e3397870f28c053027f4 "$D"
git range-diff "$BASE..67dfed97e8fa19c8c2e0e3397870f28c053027f4" "$BASE..$D"
```

Both series have nine coherent purposes: P's first eight objects through
published/consumed4c2 and D's first eight through67df remain unchanged.
P17d consolidates the correction inside lifecycle purpose9; bab appends only
that independent purpose. Preserve refs for17d/4d/67df/B-final/ed8/4c2 and older
recovery heads remain. No fixup tail or new migration/durable format/state-version
increment in this deliverable; require an explicit whole-series history/migration
conclusion preserving inherited supported lineage. P purpose6 `3a7a4b35`
selects f7; D purpose6 `c5330f0f` selects diagnostic ce7. No new repeated pin
stream; later workspace/configuration consolidation is outside this boundary.
Full P:1922577B/SHA256 `0f3d01525fcb3e4c018f9463242b01d1f4de041b1b3b62e4afe2ba3f7d908a22`;
full D:2034633B/SHA256 `ae37b814939abacb7f9460c042d0620e957e67fa82ed6c4f50dbd2163f931d16`.

Registration/path map; portal.yml unchanged:
- `dev-workspace-unpatched` at
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-08-codex-version-update/dev-workspace-unpatched`:
  restored registered `2026-11-24-codex-unpatched` at bab; historical e61d/master retained.
- P branch `2026-11-28-codex-unpatched-archive-preparation` at17d is retained,
  unregistered, without a checkout after serial restoration.
- Existing `dev-workspace` path/registered branch
  `2026-11-08-codex-version-update` remains a842752c0a85fd5b162ac5fa772d855c347d724e,
  preserving its historical scope; it is not P.

Smallest nonconflicting normal future action (UNEXECUTED):
`/home/aither/bin/dev-session worktree add 2026-11-08-codex-version-update dev-workspace --as-is --name dev-workspace-archive-preparation --branch 2026-11-28-codex-unpatched-archive-preparation --no-fetch`.
This adds a distinct P registration/checkout in a later released package.
Selected-source worktree-add has no metadata-only/retarget mode. No existing
registration was dropped/relabelled or historical base invented; no extra
checkout was created here.

Documentation routing: readiness/ownership -> operators/reusable operations ->
README-linked docs/session-archive-recovery.md, lead's eight-line paragraph
unchanged in P/D; phase/descriptor and snapshot identity/privacy/cost -> maintainers/
reference -> owning source/test comments; execution/source proof -> existing
session design/logs. No public prose rewrite.

Prior library ce7 review and f56b7206d4200b0d02789f803d68d72df472be5e test-only
selector/forward+cold-reader PASS retain their scope. Published consumers
workspace f1593714b51937e6d90283e91a2bea8d64eb4fa1/config
2111706730422c5f067de37a647673743c7f8f55 and old4c2/appk1jb/f7/f73a,
driverfj797/VMhyj0/original manifest/systemjz00 are prior identities, not P outputs.
F5x7d/Mwjfw still bind D211b and qualify neither D67/bab nor P. All archive/
Provider FAIL, later archive/Naming5/HTTP UNRUN, hosted and historical cleanup
unknowns remain. Final joins return source/index/history windows. No reviewer,
publication/pin/F-M/vendor/app/system/native/Rust/VM/full/CI/activation/default/
claim/lifecycle/GC action invoked; session remains OPEN.

---

# Completed review: R18, both Important findings closed

Final disposition: lead directly verified both requested remediations under
mandatory-change-review steps 9/10 at clean
479e2e9d26d733ab3502b1d5e70c47062994ff3c/tree959dcd5994f64bbc743abd24f093f1ad594f4664.
finishUtilityCall freezes acceptance and its matching observation before final
diagnostic work; actual delayed-counter regression retains old-order FAIL and
final 7/49 PASS. Late/missing joins still refuse within the original context.
The four local iterations are consolidated into one final-behavior commit above
unchanged published dc4d. All four review/r18-before-* refs and native failures
are preserved; final tree equals tested 18ae exactly. No new design/boundary needs
a reviewer rerun. The completed independent R18 HIGH-lane conclusions otherwise
stand, including supported contract/docs and no-migrations judgment.

Complete final series: a0c3f8e3, 56852f23, dc4d32eb, 479e2e9d above 30bf3636.
Full diff 10 files +2540/-222; affected dc4d..479e only fixture/reference +655/-16.
No intermediate unsupported stop oracle or repeated pin stream remains in live
ancestry. Core r18-remediation-core.json (11463B/SHA b6d34122420806606f28a5fcd975be5dbe4c21397e2334e93e8c2e4f5e07aab4)
and state.md retain exact diffs, controls, hashes and provenance. Evidence append
129695B/SHA c7456f68ffff3ef3b1049b29c6bfd314a46dc7d8c0637aa3c716cd633a71148b
preserves the full old prefix. Original native e419/f31a remain FAIL. Final native
fixture subsequently passed its one exact selected0172 invocation (21/21, result
ec815828, source479e/tree959d), accepted after receipt verification in state.md.
Provider-stop remains unobserved; separate owner containment passed. Publication,
consumer pins, activation and integration remain separate. The following packet
preserves the historical exact R18 review input.

Review the committed fixture/reference correction at exact clean local head
`e69dbb4a26a855022e8208d6aaef0014d646a3e6`, tree
`fdb6db72bc80eb690f4faba70622e500dd97ad20`. Worktree:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-08-codex-version-update/codex-web-unpatched`;
branch `2026-11-24-codex-unpatched`. Affected parent is
`0d326cf4159a3ff967da5c7d2c7462fecd4ecbbb`, complete base/default is
`30bf3636e14ae45547c79f2091a3897eb3b635ed`. Session
`2026-11-08-codex-version-update`, workspace `/home/aither/workspace/ai/vpsfree.cz`;
plan/state/design and linked execution records remain the session context.

User outcome remains current portal on numtide Codex 0.172 with no custom Codex
behavior patches, stable visible conversations across provider forks and preserved
backend-neutral/Pi behavior. This deliverable changes only the native fixture's
disconnect acceptance and its reference explanation. It grants no production,
runtime, publication, consumer-pin, deployment, integration or lifecycle acceptance.

Architect's recorded source disposition distinguishes unexpected disconnect from
known-ID interruption: the helper contract promises ErrEphemeralServer with retry
forbidden, without proving that socket closure stopped inference. Lead released
this narrow correction under 1570b697. That design decision is context, not a
substitute for independently checking the supported boundary and actual source.
Both earlier whole native runs remain FAIL (e419 and f31a); their missing predicate
observations cannot be reconstructed or relabelled. R17's diagnostics and transport
doubles alone cannot establish the new native selector's acceptance, which is UNRUN.

Required final behavior: current generation and same body/thread/turn match,
provider live and held before a single actual successful completed cut, intercepted
start reply unforwarded, exact ErrEphemeralServer/nonretry, actual current proxy
completion within original context, ordinary-client continuity and unchanged
egress/persistence checks. Provider cessation remains an independent bounded
observation; fixture HTTP/native/namespace containment is still mandatory. The
known-ID lost-turn case and retry-eligible cases retain exact interruption/stopped-
execution proof. No hidden ID is given to the helper; no control connection, new
RPC/API, sleep, deadline extension or production/client/policy/catalog change.

The native fixture observes helper return plus downstream proxy reader, both
transport-loop and handler/transport completion. It cannot directly certify
private ephemeralReader.done or closeEphemeral=true. ErrEphemeralServer can also
represent cleanup-proof failure. Existing TestEphemeralPrivateReaderShutdown
provides separate direct evidence; do not transfer it to native execution.
Inspect current-generation channel ownership, completion timing, successful cut
versus invocation, body correlation, redaction and independent containment.

Affected two-file diff: fixture +129/-57, reference +13/-5, total +142/-62.
Fixture198176B/SHA256
`5f9d89372f1b2177f08ec1a28796092c9474e822f18be8ae7a25e42f07b7bad9`;
reference118795B/SHA256
`e22630734b50a3a49a01180d2daad5147cbb918053fe596b0e5031ab020cb91e`.
Lead matched exact clean head/tree, entire affected diff, file hashes and full
history. Ordinary commit -F, no hook bypass. Source/index/docs/evidence windows
are released; I0 retains fixes. B's ongoing R2-C runtime source is outside R18.

Final declared Go1.26.7/normal GCC/offline readonly quick:

```sh
go test -mod=readonly -tags=codex_integration ./codex \
  -run '^(TestEphemeralIntegration(Disconnect(Ordering|Proxy)|ControlRequest|DiagnosticBounds|RPCDiagnostics|DiagnosticOwnership)|TestEphemeralPrivateReaderShutdown)$' \
  -count=1 -timeout=30s -v
```

PASS7 top-level/47 subtests, no skips, package0.236s/wall8.78602934s. Actual existing
proxy controls accept provider observed-stopped and still-live outcomes, then
contain the independent HTTP owner. Twelve negative proof controls reject stale/
wrong/unmatched/unheld/forwarded/failed/duplicate/incomplete cut, missing join,
expired budget, retryable or wrong outcome. Existing correlation, diagnostic and
separate private-reader controls remain. Obsolete unconditional-stop acceptance
helper/oracle is removed. Assess whether all required invariants remain covered.

Core `r3-disconnect-alignment-core.json`:8168B/SHA256
`207a166816bbe0ce640c669a5f62fd8e6d66c7b57dae75c47db1afc43c969bca`.
Exact argv/environment in core and `r3-disconnect-alignment-quick.json`;
stdout8686B/SHA256
`2b965d95eef9ddfe1cbe53798c5313a8bad3fb0f67ead8177da8a31b23bf240c`, stderr empty.
Lead read/parsed actual log and matched counts/hash; gofmt/final/staged diff checks
passed. No native/schema/config/corpus/eval/acquisition/build/watcher action.

Complete six-purpose history (10 files +2501/-218):

1. `a0c3f8e3fec23e6bc85961a42ccc34263a16b01f`: provider-fork reference fixture.
2. `56852f238f47edeeecc1e9f4a68e8bc041a841ee`: immutable 0.172 Luna catalog.
3. `dc4d32eb8563fce04dfe764c20b3d53011c02cac`: selected 0.172 native selector.
4. `aea6b881fd3650a9fa0138b793322d59d6a0de68`: dispatch-before-disconnect barrier.
5. `0d326cf4159a3ff967da5c7d2c7462fecd4ecbbb`: bounded observations/proxy controls.
6. `e69dbb4a26a855022e8208d6aaef0014d646a3e6`: disconnect acceptance/reference contract.

The final unit changes the acceptance contract separately from fault reachability
and observation; independently assess whether this split and complete series are
coherent or need consolidation. Prior source-stage reviews/publication alone are
not a reason to retain redundant fixes. Final tree removes the superseded stop
assertion; no repeated dependency/generated update stream exists. Published/
runtime-consumed dc4d remains an ancestor, later three commits local/unpublished.
No migrations or live persisted-format writes; no merged/released/deployed/
externally consumed migration versions. No history rewrite or old-campaign reuse.

Documentation inventory: README-linked `docs/reference.md` is the maintainer
reference for helper cancellation/retry and fixture requirements. Lead-authored
paragraph distinguishes lost-turn exact interruption/provider cancellation from
disconnect nonretry/proxy completion, while retaining original budget, ordinary
continuity and mandatory owned-process containment. Direct writing/factual pass
applied; I0 mechanically applied the exact proxy-cleanup correction and reconciled
source. Prefix before the owning paragraph and namespace-ownership continuation
through persistence/older selectors/N reference remain byte-identical to parent.
`skills/update-codex-web/SKILL.md` remains the unchanged supported compatibility
workflow; schema/native/consumer gates stay separate. Individual execution records
belong to `codex-web-evidence.md` and linked artifacts, not public reference.
Require explicit documentation placement/fidelity/preservation conclusion.

Final evidence append is123402B/SHA256
`c5fe9d9b69fc59de90717571ee20281aa530a98cb87e31dbbe03096f15fe3250`, previous117868B/
`397d3646356d6d1de26735610a51f9d93d7c3d6df657135d29c7a68a041a42af` prefix retained;
append proof is `r3-disconnect-alignment-evidence-append.json`. Both original native
result hashes retain exact FAIL scope. Unchanged namespace prefix20160B/6a648e8a
retains only its helper/tools/environment evidence. Schema/full-corpus/config55/
catalog inputs are unchanged. Runtime still pins dc4d; no consumer update here.

Risk HIGH: semantic native acceptance, protocol/effect ownership and concurrent
fault/cleanup proof. All four lanes apply: general, architecture/repetition,
scope/proportionality, risk/compatibility. Retain independent reviewer0/thread
`01a1bd45-41c9-71e0-ab51-f96af1e8fada`, saved gpt-6.1-sol/xhigh/read_only/review;
fresh roster verifies ready, no competing review/authorship/override/fallback.
Read full applicable lane references and guidance; reuse unchanged prior reads.
Read-only source/history/evidence review, no tests/eval/build/fetch/native/probe/
poll/mutation or nested reviewer. Require findings or no findings, complete-history/
consolidation/no-migrations and docs conclusions, and residual native/consumer gates.
Lead owns disposition and any separately released single selected-native run.

# Completed review: R17 disconnect diagnostics and actual-proxy controls

Disposition: reviewer0 completed all four HIGH lanes with no Blocking, Important
or Advisory findings at exact 0d326cf/treeab2a7015. Retained Sol/xhigh/read_only
identity and independence were verified. Whole five-purpose history, consolidation,
no-migrations and documentation placement/preservation conclusions passed. Lead
rechecked clean exact head/tree and accepts the diagnostic source stage. Both
native runs remain FAIL and the new native selector is UNRUN. No semantic waiver,
native cause, execution/publication or consumer-pin release follows. Architect
is asked for the smallest next evidence/contract disposition from existing source
and controls; I0 remains parked with fixes. Full review/disposition is in state.md.

Review the completed, committed diagnostic unit, before any further native
execution or acceptance-semantic change. The user outcome remains an up-to-date
portal on numtide Codex 0.172.0, without custom Codex behavior patches, preserving
one visible conversation across provider forks and backend-neutral/Pi behavior.
This unit makes an existing failed native fixture's observations attributable;
it does not complete native acceptance. Both prior native runs remain FAIL.

Session: `2026-11-08-codex-version-update`, workspace
`/home/aither/workspace/ai/vpsfree.cz`; current intent, decisions and evidence are
in `plan.md`, `state.md`, the R3 design tail in `design.md`, and
`codex-web-evidence.md`. Repository/worktree:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-08-codex-version-update/codex-web-unpatched`.
Branch `2026-11-24-codex-unpatched`; clean LOCAL/UNPUBLISHED head
`0d326cf4159a3ff967da5c7d2c7462fecd4ecbbb`, tree
`ab2a701587cb9ad8c6e0f70268e9eafa9b25bc20`. Affected parent:
`aea6b881fd3650a9fa0138b793322d59d6a0de68`; complete base/default:
`30bf3636e14ae45547c79f2091a3897eb3b635ed`. Lead verified these identities,
clean source/index, full history and affected diff. Only
`codex/ephemeral_integration_test.go` changed, +256/-2; 194742 bytes, SHA256
`843acf94595b5cb60e2f70f2f0836c919a571c82da623a478fd24cce6806293a`.

Acceptance criteria: bounded observations at actual body-match/held-POST,
cut-invocation/completion/result, provider-context and original-call-deadline
boundaries; separate retry/settlement results, including unevaluated settlement.
Preserve the original short circuit, assertions, deadlines and cleanup behavior.
Use static categories rather than arbitrary error/payload dumps. Actual existing
proxy/WebSocket-close controls must use an independently owned held HTTP request;
owner cancellation is labelled test containment, not proof of native cessation.
No public/client/policy/catalog/runtime change, new RPC/control connection, hidden
identity supplied to the helper, sleep, timeout increase or retry is intended.

Original native result `r3-native0172-result.json` (15358 bytes, SHA256
`e419b20d08c0f5b5ad25430e91d807900b11368eb8e6ef831d1a245a0f60e572`) failed before
positive POST proof at dc4d. Corrected result `r3-native0172-corrected-result.json`
(15358 bytes, SHA256
`f31a920d5a6100827fdc508779a89bdef5b19d9af75671aa76acaf11e64b6191`) failed the
aggregate retry/settlement assertion at aea6. Each had 20 passed subcases and one
disconnect failure. The latter recorded decoded POST before the body matcher,
with diagnostic IDs; it did not retain match/held/cut results, provider/call
contexts or CanRetry. Timing alone cannot identify the failed predicate.
All prior owned handles are joined; neither failure is relabelled or discarded.

The reference distinguishes retry proof from socket-close/unsubscribe: those
events alone do not prove stopped execution, and the helper only interrupts
identities it observed. Architect clarification e15a31b2 identifies a possible
fixture expectation mismatch, still unresolved. The present commit preserves
the existing assertion; its faithful transport doubles are not native inference
evidence. Assess the actual observations and controls independently, including
concurrency, boundedness, redaction, cleanup, and what they cannot establish.

Final quick used declared Go 1.26.7 and normal GCC 15.2, offline/local toolchain:

```sh
go test -mod=readonly -tags=codex_integration ./codex \
  -run '^TestEphemeralIntegration(Disconnect(Ordering|Proxy)|ControlRequest|DiagnosticBounds|RPCDiagnostics|DiagnosticOwnership)$' \
  -count=1 -timeout=30s -v
```

PASS: 6 top-level selectors, 27 subtests, zero skips; package 1.136s, wall
9.931587347s. Exact argv/environment/results are in
`r3-disconnect-diagnostic-core.json` (6764 bytes, SHA256
`ea5c57acf9bb2a9f795146de334dac6fa7248d0f6b6011359218ee8db7e1b492`) and
`r3-disconnect-diagnostic-quick-final.json`. Stdout
`r3-disconnect-diagnostic-quick-final.stdout.log`: 4831 bytes, SHA256
`0ea0b077fcdddfebdc10152600a1832370fd2706adfa7a7c96513ad4ab15fba6`; stderr empty.
Gofmt/diff/staged-diff checks passed. Ordinary commit -F, no hook bypass.
Earlier 3-selector/18-subtest quick preceded final diagnostic controls. No native
selector, namespace, probe or utility was run for this unit.

Complete five-purpose series and final diff (10 files, +2414/-211):

1. `a0c3f8e3fec23e6bc85961a42ccc34263a16b01f`: provider-fork reference fixture.
2. `56852f238f47edeeecc1e9f4a68e8bc041a841ee`: immutable 0.172 Luna catalog.
3. `dc4d32eb8563fce04dfe764c20b3d53011c02cac`: selected 0.172 native selector.
4. `aea6b881fd3650a9fa0138b793322d59d6a0de68`: dispatch-before-disconnect barrier.
5. `0d326cf4159a3ff967da5c7d2c7462fecd4ecbbb`: bounded diagnostics and faithful proxy controls.

The last two units have separately inspectable reachability and observation
purposes; assess whether that split remains justified and whether obsolete
history remains. No repeated dependency/generated-update stream or rewritten
history is proposed. Published/consumed dc4d remains an ancestor; aea6 and 0d326
are local/unpublished. No migrations, live format writes, or merged, released,
deployed or externally consumed migration versions exist in this series.

Documentation routing/fidelity inventory:

| Topic | Reader / class | Authoritative home | Evidence / limit |
| --- | --- | --- | --- |
| Utility retry, cancellation, ownership and native prerequisites | Maintainer / reference | README-linked `docs/reference.md`, ephemeral utility section | Unchanged; diagnostic unit does not settle the open native assertion question or retire older paths |
| Repeatable release compatibility process | Maintainer / supported upgrade | `skills/update-codex-web/SKILL.md` | Unchanged; schema, native and consuming-runtime evidence remain distinct |
| Observation ordering and containment | Fixture maintainer / implementation rationale | Owning comments and controls in `codex/ephemeral_integration_test.go` | Static categories and independent owner controls; no native inference claim |
| Individual attempts and correction | Session operator / execution evidence | `codex-web-evidence.md`, linked result/core artifacts | Both failures preserved; final evidence append verified |

No public prose change was made because diagnostics change no supported contract
or prerequisite. Review that justification and preservation explicitly. Evidence
now totals 117868 bytes, SHA256
`397d3646356d6d1de26735610a51f9d93d7c3d6df657135d29c7a68a041a42af`; lead verified
its entire prior 112578-byte prefix, SHA256
`319146c6b2eb3456486afeb2a11d59bd00ef847d0e85cd0fc5720e9b6114f8d8`.

Unchanged namespace/helper prefix: 20160 bytes, SHA256
`6a648e8ab63363fb3c2ca718cec25c721fa0c8919be3bbf6e37e3050f8dcaa40`.
Its earlier pass retains only the exact helper/tools/environment scope. The new
compiled binary and whole diagnostic native selector are UNRUN. Schema/full-corpus,
config55 and catalog evidence retain their unchanged exact inputs; this test file
is outside literal-call scanning. No regeneration is required by this delta.
The shared provider owns these fixture observations; no public API changed.
Actual runtime consumer remains pinned to dc4d (Go pseudo-version ending
dc4d32eb8563); R2-C is independently in progress and is outside this review.

Risk HIGH: concurrent fault injection, protocol evidence and native ownership/
cleanup conclusions. Assign retained independent reviewer0, thread
`01a1bd45-41c9-71e0-ab51-f96af1e8fada`, saved gpt-6.1-sol/xhigh/read_only/review.
Use general, architecture/repetition, scope/proportionality, risk/compatibility
lanes and their complete references. No override, fallback or nested reviewer.
Read-only source/history/evidence review; no tests, eval, build, fetch, native,
polling or mutation. Require findings or no findings, explicit complete-history/
consolidation/no-migrations and documentation conclusions, plus residual gates.
I0 retains fixes; lead owns disposition. Review grants no automatic native rerun,
assertion change, publication, consumer pin, deployment, integration or lifecycle
action. R17 assignment and final disposition are recorded in `state.md`.

# Completed review: R16 selected-native disconnect fixture correction

Disposition: reviewer0 completed R16 with no Blocking, Important or Advisory
findings at exactaea6b881/treee8890851. All four HIGH lanes, complete four-purpose
history/consolidation/no-migrations and documentation preservation conclusions
passed. Retained Sol/xhigh/read_only identity and independence were confirmed.
Lead accepts source stage and rechecked exact clean head/tree. Corrected native
execution remains unrun; original whole native gate remains FAIL. No publication,
consumer-pin or native release follows automatically. I0 capacity inquiry65c1a888
prepares the separate bounded native package; unchanged schema/config/helper
evidence retains only the review's precise scope.

Review the completed test-only correction before any native rerun. Current user
intent remains the up-to-date portal on numtide Codex0.172 with no custom Codex
behavior patch and one visible conversation across provider forks. No default
integration, deployment, lifecycle action or stopped-campaign resumption.

Repository/worktree: codex-web-unpatched at
/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-08-codex-version-update/codex-web-unpatched.
Clean LOCAL/UNPUBLISHED headaea6b881fd3650a9fa0138b793322d59d6a0de68,
treee8890851a5dc10bdffba7f4990ac2626f8c918d5. Affected parent is published and
consumed dc4d32eb8563fce04dfe764c20b3d53011c02cac; complete base/default is
30bf3636e14ae45547c79f2091a3897eb3b635ed. Lead checked exact clean head/tree,
history, one-file274+/4- diff and fixture SHA256
94449d66c09ca688c8ec256410eed71c8a726ef32cbc4d608c5e5ae364947629.

Original selected9w2/f73/source06gr/Luna8e135 native attempt atdc4d failed the
disconnect positive-POST assertion: one upgrade, zero decoded POSTs before the
proxy cut at the unforwarded turn/start reply. Twenty other cases and the
namespace prerequisite passed, but overall native acceptance remains FAIL.
Result15358B/e419b20d08c0f5b5ad25430e91d807900b11368eb8e6ef831d1a245a0f60e572
and stdout184327B/4111d5f0bb4256098ed39aa3d2f57ac27a9182f54fac8eb1059b2e9b2ab10edc
retain the actual failure. All owned handles/groups joined. Native scheduling
causality beyond observed ordering is not established. Design taila976dcce owns
the sufficient fixture correction, not a new client or policy contract.

The final change arms a per-call/current-generation barrier before the public
helper. It extracts the existing input matcher and uses existing client_metadata
thread_id/turn_id plus exact original user input, without invented fields/markers.
The provider can wait for intercepted reply identities; the reply remains
unforwarded while the proxy waits outside transport/provider mutexes. Only a
matching live held POST permits the single cut. Cut completion/result and held
provider cancellation must settle inside the original context/deadline. Preserve
ErrEphemeralServer, nonretryability, positive POST, egress, ordinary continuity
and native teardown assertions. Inspect ordering, identity binding, deadlocks,
error/timeout cleanup and proportionality independently. No sleeps, deadline
increase, coverage exemption, new framework or production code change intended.

Focused actual-helper/real-responder ResponseRecorder controls passed7 new cases
(matching POST, original deadline, transport close, close failure, provider cleanup
timeout, provider already closed, pending close) plus9 retained input-correlation
cases. Wrong generation/thread/turn/input/control POST must not unlock the cut.
Declared Go1.26.7/normal CC, offline local readonly tagged regex
^(TestEphemeralIntegrationDisconnectOrdering|TestEphemeralIntegrationControlRequest)$,
count1/timeout30s, PASS package0.106s/outer7.765054218s. Lead read stdout2729B/SHA
471b6955c075707b7e019dbf6c941b3b3a5fedb31b0a7c4ba1edbc81c357018f and empty
stderr in r3-disconnect-fix-quick-complete.*. Gofmt/diff/staged diff passed.
Earlier incremental quicks passed; no native selector/probe/model/namespace run
on the corrected source. The entire tagged test binary was compiled.

Full four-purpose history: a0c3f8e3fec23e6bc85961a42ccc34263a16b01f N fixture;
56852f238f47edeeecc1e9f4a68e8bc041a841ee catalog admission;
dc4d32eb8563fce04dfe764c20b3d53011c02cac selected0172 fixture;
aea6b881fd3650a9fa0138b793322d59d6a0de68 pre-existing disconnect injection fix.
Complete10files2159+/210-. No repeated pin/generated-update stream or history
rewrite. The correction has its own fault-reachability purpose; assess that split
and complete history independently. Published/runtime-consumed dc4d is unchanged
ancestor. No migrations or persisted-format change, no merged/released/deployed/
externally consumed migration versions. New fix is unpublished/unconsumed.

Documentation inventory: existing README-linked docs/reference.md ephemeral
native fixture contract remains authoritative maintainer reference; no prose
change because this restores its already documented dispatch/held-cancel/error
contract. Owning comments explain ordering. Existing update skill routing and
all old reference/N fixture/policy/catalog/schema-validator blobs are unchanged.
Individual failed run/fix receipts belong to codex-web-evidence.md and linked
artifacts. Lead matched completed evidence108708B/SHA
6838e5e36662441470bc4b38617e20c30759ae52983587e06f7f3736149397d0 and exact original
102450B prefix after the source-fix append. Review documentation placement/
preservation and whether no update is sound.

Reuse limits: namespace ownership/helper prefix and declared tools are reported
unchanged, so originaldc4d two-cycle result retains only that helper/environment
scope. New compiled binary and corrected native fixture are UNRUN. Schema/full
corpus/config/catalog inputs are unchanged; this test-only file is outside literal
call-site scanning. No previous20 native passes transfer to the new whole fixture.
Runtime R2-C edits are disjoint and outside R16; no consumer-pin update is included.

Risk HIGH for concurrent fault injection, exact native-effect ownership and
cleanup proof. Retain independent reviewer0/thread01a1bd45-41c9-71e0-ab51-f96af1e8fada,
Sol/xhigh/read_only, saved settings and no nested reviewer. Apply general,
architecture/repetition, scope/proportionality and risk/compatibility lanes.
Read-only source/history/evidence review only: no tests/eval/build/fetch/native,
utility polling or mutation. I0 owns fixes; lead owns disposition and a separately
released native rerun/publication. Require explicit whole-history/migration and
documentation conclusions, findings or no findings and residual limits.

# Completed review: R15 composed R2-T and R3b source checkpoint

Disposition: reviewer0 completed all four HIGH lanes at exactada80bad with two
Important findings in R2-T, no Blocking/Advisory findings and no R3b finding.
Lead accepts both: fresh resume capture must not mutate the frozen Original map;
post-name thread/read must not inherit fields from its earlier metadata map.
B completed minimal decoding fixes and actual Client/UnixWS changed/missing-field
controls under6590e4c6. Lead accepted direct remediations under steps9/10 at clean
db20996953a577e147b036ed2aecbd177c904b58/tree0603f8a80b01b067073ec4302df1817b742a7b21:
fresh resume map and post-name metadata, 36 focused cases PASS4.211s, original
red controls retained. Final tree equals the tested fix tree; all11 R3b blobs,
P12/R1 and original review refs preserved. T was consolidated asb3ee9897 and R3b
replayed asdb209969, with no new contract or reviewer rerun. Source-stage acceptance
holds; production remains off and vendor proof retains its originalada80 scope.
Whole-history/consolidation/no-migrations
and documentation placement/preservation conclusions passed. Original reviewed
head and vendor receipts retain their exact scope. Full findings/disposition
are recorded in state.md; the packet below preserves the reviewed scope.

Review the completed, committed dormant transaction and naming/dependency
composition. This is source-stage acceptance of those units; R2-C consumers,
production activation and native/application acceptance remain outstanding.
Current user intent is an up-to-date portal on numtide Codex0.172, with no custom
Codex provider/TUI/settings behavior patches, one visible conversation across
native provider forks, current backend-neutral interfaces and Pi preserved.
No default integration, deployment, lifecycle action or old-campaign resumption.

Runtime worktree:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-08-codex-version-update/dev-workspace-unpatched`.
Branch `2026-11-24-codex-unpatched`, clean LOCAL/UNPUBLISHED HEAD
`ada80bad67461ecb14f3158a6eb3e115ba1d0e30`, tree
`36a561522154f3bcb00881e1265c811d9564962c`. Complete base/default:
`d15735fa9695aaed3cb45c073e01b8ef4e6904c8`. Affected composition starts at accepted
R1 `acb12df556df86cbb583b687591c46457eb6e498`; R3b alone starts at
`b3e71cc7d90f46c466b3d8e6cda358920740919c`. Lead verified exact clean head,
parents, changed paths, packets, artifact hashes and source bindings.

Complete four-purpose history: e4c235cc08dc7c12c1306623f0542eeff662f05b P12 native
packaging; acb12df556df86cbb583b687591c46457eb6e498 R1 codec;
b3e71cc7d90f46c466b3d8e6cda358920740919c R2-T transaction;
ada80bad67461ecb14f3158a6eb3e115ba1d0e30 R3b naming/dependency alignment.
Full27files8053+/192- includes3425 corpus lines. R2-T is11files3457+/4-, including
840 corpus lines; R3b is11files96+/65-. Assess the handwritten growth and actual
failure/maintenance scenarios independently of the internal design. No new
framework is intended. Preserve original old refs and P12's actual e4 build
lineage. R3b intentionally changes P12's flake/docs consumer-facing parts; native
package recipe/assembly/check code remains unchanged. No intermediate pin commit:
uncommitted56852 preparation was replaced by one finaldc4d dependency stream.

R2-T acceptance boundary: strict prospective fork-v1 operation/journal parity;
explicit origin reservation; trusted full-key environment and retained settings
capture; Go runtime EX then sorted team locks through synchronous Ruby callbacks;
first intent durable before forking state/cancellation cutoff; only live ack and
exact reread permit dispatch. Returned child evidence is durable before reads,
unknown outcomes remain fenced without child search/adoption/retry, and only
verified children enter one sealed collective binding/selection commit. Fresh
global revisions preserve unrelated registrations; committing fences binding
writers; lost acknowledgements and projection failures recover forward at exact
committed children. Empty/default/no-op selection-only cases retain legacy
schemas. Verify actual code and controls, including known wrong/duplicate child
evidence and post-name identity checks. Production schema3 reads/writes,
fork dispatcher, manifest markers, authority/capabilities remain OFF. Actual
same-package cross-process wiring and all consumers belong to R2-C, unproved here.

R3b acceptance boundary: exact ordinary0.172 before any bundled probe, exact own
probe, new immutable Luna8e135/62432 and complete selected nativef73/source06gr
fixture tuple; existing private child/provider/sink/budget/retry behavior and old
version negatives preserved. Pins consume published/R14-reviewed codex-web
dc4d32eb8563fce04dfe764c20b3d53011c02cac, NAR
sha256-6g98Gual5tEEUp/YmO73Y0pH0SsTzjRrhPbIHvh6jHI= and Go
v0.0.0-20261125012959-dc4d32eb8563. Other11 lock nodes, numtide91ff and Pi remain
unchanged. Do not infer native/application readiness from dependency or compile
results. Current ordinary consumers are not claimed to implement fork-v1 yet.

Evidence owners: B r2t-transaction-core.json17754B/SHA
ad23a9ab7a37f4672f51be72763bbba439e9db4f3cd17e6217cd7de6955fb126;
I2 r3b-source-preparation.json24871B/SHA
da627d71ff17d4f61405bdc98088f5defc139e6334983116ee72e1349f77bb4c.
Their complete/affected patches/history, exact source/declaration hashes, commands,
declared tools, logs, failures and docs inventories are linked in those packets.
Lead matched all11 B blobs at finalada80, all11 R3b blobs and final artifacts.
R2-T final real Client/UnixWS transaction PASS3.263s, Binding PASS1.187s,
Ruby scopes/writers10runs192assertions and parity140runs278assertions pass;
legacy scoped/policy PASS4.013s reused. B tests used disclosed56852 module inputs;
the subsequentdc4d difference is only fixture/reference, leaving imported
production code unchanged. Assess reuse in that exact scope. Final composed
R3b naming21selectors/54passes/no skips and tagged compile-only pass withdc4d;
the tagged binary was never executed. Pin/Nix parse/gofmt/diff checks pass.

Final vendorHash sha256-1NZdMMyCWCFFQJDr7mVqalvd++TDxu/Muxy2ACoS8MQ= came from
actual expected first mismatch. Exact COMMITTED sourcej0kwzaa22cjh2g6sgghgn5iq4cl53xr3,
NARsha256-sNjY3z9wlLpqcd4JwoIroyv06YgEvlYHK8oA5+eZQzc=, selects
m1d3nig5b36drhlvvsfx6n1bxwzrvjy9 goModules→1v9db8i4cjr41dd2zjkp0hc928skc97k.
Root gc-roots/r3b-committed-vendor-proof.drv matches. Actual forced --rebuild
PASS14.583s, only that FOD/zero substitutes; result2318B/SHA
4b1e74449ce7b80d5b6fcdb1310bf5ad5d28acdef2ec3ecd71a31402d12ad5ec.
Earlier jjk/n0hw proof remains historical: a dirty snapshot included an extra.git
pointer. Failed equivalence was retained, exact difference explained, then the
committed derivation was proved by a separate fresh watcher. All three native
utility/source/capture/outer handle sets joined; utility slot free. No native
Codex fixture, application, VM or system build occurred. Sole483 schema/config55/
full-protocol evidence from I0 is reused, without another generation.

Documentation routing: transaction/binding behavior → runtime maintainers,
reference → README-linked docs/codex-providers.md#binding-codec and dormant-fork-
transaction; package/naming prerequisites → maintainers/reference →
docs/codex-package.md; naming failure/retry → portal maintainers/behavior →
docs/session-preparations.md; repeatable upgrade → agents/maintainers/workflow →
skills/update-dev-workspace-codex/SKILL.md. Lead directly applied writing guidance;
owners reconciled final facts. Legacy anchors/recovery remain. Individual runs
belong to runtime-evidence.md627323B/SHAd0e5bd830bbcfff625b82247e8fc21d7722129edc47ff1d2b245e2fea7ea8835
and linked artifacts; its621779B R1 prefix remains intact. Assess placement and
preservation explicitly. Design.md D11-R/R2 preparation and clarification tails
own the intended stage boundaries and rejected legacy close/reopen approach.

No migration files or executed/live migrations; prospective schema3/fork-v1
remain dormant and production readers reject them. No migration versions in this
series were merged/released/deployed/externally consumed. Independently conclude
on complete history/final diff, no obsolete iterations, repeated pin/generated
streams, and migration lineage. Reuse prior R11-P/R12-R1 conclusions only in
unchanged scope; two R12 findings were fixed in acceptedacb without changing the
production legacy readers. R14 dependency review remains exact unchanged scope.

Risk HIGH: persisted state, native-effect ownership, cancellation/locking,
protocol, forward recovery and package/version compatibility. Assign retained
independent reviewer0/thread01a1bd45-41c9-71e0-ab51-f96af1e8fada,
gpt-6.1-sol/xhigh/read_only, verified ready, without overrides or nested reviewer.
Apply general, architecture/repetition, scope/proportionality and risk/compatibility
lanes. Read-only source/evidence review: no tests, eval/build, fetch, native calls,
utility polling, writes or lifecycle actions. B owns R2-T fixes; I2 owns R3b fixes.
This review grants no publication, R2-C execution, native/package/application,
integration or deployment acceptance. Report findings or explicit no findings
and residual gates, with whole-history and documentation conclusions.

# Completed review: R14-R3 selected 0.172 prompted fixture

Disposition: reviewer0 completed R14 with no findings at exactdc4d32e/tree7d9bd375.
All four HIGH lanes, whole three-purpose history, no repeated update stream,
no-migrations and documentation placement/preservation conclusions are explicit.
Retained Sol/xhigh/read_only/thread01a1bd45-41c9-71e0-ab51-f96af1e8fada and
independence were verified; no override/fallback/nested reviewer. Lead accepts
source stage only. The selected0172 native fixture is unrun; publication and
runtime composition proceed only through their separate owned releases below.

Publication is now accepted: exactdc4d feature, default30bf unchanged, comparison
and original anchors preserved. Check354268218/run45527612258/attempt1 completed
success at exactdc4d. See r3-protocol-publication-proof.json and
r3-protocol-ci-observation.json. I2's final dependency/vendor continuation is
releasedc4380da7; runtime source review still waits for its completed commit.

This section records the completed codex-web source review. Older packets below are
historical and retain their original scope; they do not authorize old campaigns,
integration, deployment or native execution. The current user outcome is an
up-to-date portal on selected numtide Codex0.172 without custom Codex provider,
TUI or settings behavior patches, preserving backend-neutral interfaces and Pi.

The completed source unit is clean codex-web-unpatched
`dc4d32eb8563fce04dfe764c20b3d53011c02cac`, tree
`7d9bd37514757d8cb75662ed7f13ea894c7b7640`, branch
`2026-11-24-codex-unpatched`. Worktree:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-08-codex-version-update/codex-web-unpatched`.
Affected parent is `56852f238f47edeeecc1e9f4a68e8bc041a841ee`; complete base is
`30bf3636e14ae45547c79f2091a3897eb3b635ed`. The affected two-file delta is77+/3-:
codex/ephemeral_integration_test.go61+/3- and docs/reference.md16+.

Requested outcome: one version-specific prompted0172 selector through the
existing runner, with full measured package executable hash/exact version,
matching full-source catalog and exact new immutable Luna catalog. Preserve
0163/0164/0165 selectors, strict admission and all existing namespace, process,
policy, question, retry, persistence and cleanup controls. No public API/client,
policy, storage exception, harness framework, dependency pin or catalog refresh
belongs to this unit. I0 owns source/fixes; lead authored the16-line reference.

Complete history has three purposes: a0c3f8e3fec23e6bc85961a42ccc34263a16b01f
provider-fork reference;56852f238f47edeeecc1e9f4a68e8bc041a841ee runtime prompted
catalog admission;dc4d32eb8563fce04dfe764c20b3d53011c02cac candidate-specific
native fixture. Full delta is10files1885+/206-. R10/R13 conclusions may be reused
only for unchanged scope. Independently conclude on complete history and final
diff, including any obsolete iterations and repeated dependency/generated stream.
No migration files or executed, merged, released, deployed or externally consumed
migrations; no new persisted format. The older stopped campaign remains separate.
The R3a catalog implementation is unchanged; this commit adds only its exact
selected-native fixture and reference. No intermediate native pass is inherited.

Evidence: one exact selected-package f73aeb0f experimental-schema generation
produced483 files, result84023B/SHAfcc5ff6e36eb9c29a9860a4d258a055ceb7b62e85485b539cf8368a97d3559da.
All native/capture/watcher/outer handles joined; utility slot is free. The full
unchanged corpus passed4.372s (stdout c778b3b1084aa7ee2cee6f39985d9e1504092fa744a7ce3e3a7cba48b9d0a61d).
Exact selected06gr config SHA52fb96b1 matches the earlier55-rule pass; unchanged
call-site coverage/R3a69 controls are reused within their input scope. The new
tagged `TestPromptedEphemeral0172IntegrationCatalog` passed four cases in0.021s
with declared Go1.26.7/normal GCC, compiling tagged fixtures without executing a
native selector. Log r3-protocol-fixture-quick.stdout.log753B/SHAea5fd6b5b5599c2987730a29d12381838953d37fb7ea0d7578c86f82f869e159.
Gofmt/diff checks passed. Native fixture execution remains unrun. Original watcher
identity refusal is a preserved nonattempt, not a schema failure.

Lead independently matched committed/source file hashes:
fixture38b00fd256e1b4a914942451a94ea655324f32c6d23579e754f1714c58439cbb;
reference9508697699be27088f77e52265e12d6a7fe450df094f66e7fd5b979ac4da2809.
Selected executable is the accepted P13 assembled0.172 ELF517108888B/SHA
f73aeb0f2b64a1b8ad9b45705722ad9fd34fc1a59ea3ed08460a010766fc7dcd; source06gr,
upstream3d86 and retained numtide packaging patch5956d868 are bound by
p13-native-build-completion.json24096B/SHAa8caa9116e97d742ff646ce1b9a2a988d64fd4ec2588c11264442f9f7b07addd.
N's official reference executable is a separate fixture contract.

Documentation routing: selected fixture prerequisites and lasting acceptance
limits → maintainers/reference → README-linked docs/reference.md, Ephemeral
utility turns → exact source/quick evidence and unrun native gate above.
skills/update-codex-web/SKILL.md already routes the native selector there and is
unchanged. Prior native provider-fork reference suffix7190B/SHA889257b4e9227b26c1ebdd345973c0e56a3847d8ef0bab2df5622c07069e916e
is byte-identical. Individual receipts/results → session evidence →
codex-web-evidence.md and linked artifacts. Assess placement and preservation.

Risk HIGH: protocol/native behavior, fixture ownership, persistence and cleanup.
Assign retained independent reviewer0 Sol/xhigh/read_only, thread
01a1bd45-41c9-71e0-ab51-f96af1e8fada, without overrides or nested reviewer.
Lanes: general, architecture/repetition, scope/proportionality, risk/compatibility.
Read applicable guidance and all four lane references. Review source/evidence
only; no test/eval/build/fetch/native/write/lifecycle actions. Report findings
and explicit whole-history/no-migrations and docs conclusions. This review grants
neither publication nor native/runtime/deployment acceptance. R3b consumes the
final published source later; its current56852 pin remains uncommitted/held.

## Pending composed runtime review: R2-T packet validated

R2-T is committed b3e71cc7d90f46c466b3d8e6cda358920740919c/tree
df8423d95bff3d3ce949b56d4f739fe817ca05a5 over acceptedR1acb12df5. Review waits for
R3b's final commit and composed inputs. Core r2t-transaction-core.json17754B/SHA
ad23a9ab7a37f4672f51be72763bbba439e9db4f3cd17e6217cd7de6955fb126 binds the full
d157→P12e4→R1acb→R2b3e series, complete/affected patches,11 owned blobs, all5
unchanged P12 blobs and final/reused quick receipts. Lead matched these bytes,
Git blobs and log hashes. Tests used disclosed peer56852 module/lock inputs,
not b3e's committed dependency alone. Final composition must reconcile that scope.
Production schema3/fork dispatch/markers/authority/capabilities remain OFF;
cross-process wiring and all R2-C consumers remain separate. No live migration or
native acceptance. B retains fixes, all windows released to I2. Apply all four
HIGH lanes and examine the3457+/4- growth, including840 corpus lines, against the
concrete transaction need. No reviewer is assigned to this pending unit yet.

# Historical combined final review — Codex 0.167.0

All intended project changes committed and quick checks passed; four feature
worktrees clean and exact SSH heads independently verified by lead. No final
native/integration/build/activation/merge has run. Review is independent final
review, not early/advisory-only review. Sources below are final; older heads in
owner receipts are historical preparation, not review targets.

## Outcome, scope and reviewer

User requested latest Codex on aitherdev and in dev-workspace/codex-web, using
vpsfree-cz-configuration for aitherdev. Frozen latest stable0.167.0, tag commit
086ccc833bc9cf01024ad2dd6af7dbd421b6bf9a, llm-agents
d960982d3b05c294f3cf98cab3e23798548a0ced. Native SHA256
13fc360e1eb73eeabeda7e2d9c6294aa56a0b062adc54a681b9d687a2e905b10.

Acceptance: preserve strict0.163 and prompted0.164/0.165 support, add exact0.167
prompted/native compatibility, align Nix/Go/vendor/host+profile inputs, preserve
fixed defenses/state/recovery, pass exact schemas/config/catalog and native
release gates. Necessary observed SQLite cold-start correction included because
CI/current/base reproductions exposed supported startup contention.

Non-goals: new upstream capabilities/approval UX, protocol/client redesign,
provider/packaging rewrite, unrelated inputs, new coordination/lifecycle policy,
confctl metadata fixes. Deployment authorized; no default integration approval.

Risk high: protocol/native/state compatibility and host/profile rollout/recovery.
Assign reviewer0, retained gpt-6.1-sol/xhigh, read_only, exact native thread
01a1bd45-41c9-71e0-ab51-f96af1e8fada, independent of authorship and ready.
Lanes: general, architecture/repetition, scope/proportionality, risk/compatibility.
Read mandatory-change-review SKILL and all four references; perform review directly.
Trusted local development-host operator; remote HTTP/browser users untrusted.

## Final ranges and complete source series

All worktrees below under /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-08-codex-version-update/.

| Repository / worktree | Source base | Final head | Complete source series / diff |
| --- | --- | --- | --- |
| aither64/codex-web / codex-web | dd90fb4308ba85617ee2a4267cc835aa9a4f11ce | f78eae3415d20b98503f11e9fe251e3111bfe4da | 7e3143bd508153d8c1860b2a916029ee9b8c455b compatibility; f78eae3415d20b98503f11e9fe251e3111bfe4da SQLite startup;11 files +227/-70 |
| aither64/dev-workspace / dev-workspace | 32a5e31bc32362b436ccc0cfc45b5d1b74f64cb6 | 71654e18c5558c6b8b5cb3f33bfedced7fab727d | one runtime/naming update;14 files +57/-56 |
| vpsfreecz/vpsfree-cz-configuration / vpsfree-cz-configuration | 1072f89f932ad570fb6d14007387d230549ccd14 | ec1ccce401f81d604cd059d159ca6033df07f2a0 | 56c8557ac1b7041ff5cf086c5f219104196448a4 llm channel; ec1ccce401f81d604cd059d159ca6033df07f2a0 runtime channel; only flake.lock +26/-26 |
| aither64/vpsfree-cz-workspace / workspace | 8aae9bd4af090260a92ec0296472fadce13c6cd7 | 3f813d5862c1a29d8dd34bd78863b5dfba38767a | one nested runtime pin;flake.nix/flake.lock +19/-19 |

Inspect complete series and final diffs at these ranges, not only latest commit.
Workspace remote default0c112efeb3e88b62ca0d48feb532bab93303735c also precedes
initial own tracking527362b66eb903819ccb13ebb1e62495887195ca and inherited shared
coordination8aae9bd4. Inventory this ancestry by metadata only; peer tracking
content is outside authorized scope and must not be read. Actual source diff
8aae9bd4..3f813d586 contains all workspace functional changes. Own plan/state
and receipts under work/2026-11-08-codex-version-update are authorized context.

## Consolidation and migration provenance

W's two commits have independent purposes: compatibility update and observed
startup correctness. No obsolete iteration/fixup or pin stream remains. R has
one final update selecting only Wf78eae3. Initial uncommitted W7e3143 pin/vendor
preparation never entered R history. R's first published c92d539 was amended
before review/deployment for stale postFixup .165 assertion; final expectation
derives exact text from selected codex.version, naming remains explicit. C's
runtime stream637103e4 was regenerated from original runtime source into final
ec1ccce4; llm stream56c8557a unchanged. S64fbbad was amended into3f813d586.
Old ranges/source receipts/range-diffs retained in owner evidence. No intermediate
revision deployed/released; no supported boundary requires superseded pins.

No new migrations/schema/state formats in any branch; no migration history
rewritten. W1 only moves existing sorted context-aware predecessor locks before
lazy SQLite bootstrap/WAL; same WAL/FULL/timeouts/max-one connection, exact import
identities/backups/fences/receipt errors/recovery. No new lock/retry layer.
Upstream78 SQL migrations unchanged; rollout/replay changes still require .165→
.167 disposable state tests. Old-reader observation does not establish downgrade
write safety. Recovery forward-only, preserve native roots/generations/journals.

Require explicit independent whole-branch history, each repeated-update stream
consolidation, and migration/no-migrations conclusions before readiness.

## Components and consumers

codex-web owns public App Server client/prompted utility contract. Runtime imports
it through actual Go/Nix pins and bundles canonical Luna catalog. Configuration
consumes runtime host module/mkCodexPackage and independent system llm-agents.
Workspace composes unchanged vpsFree extension with direct nested runtime override.
System substrate precedes dependent user-profile activation; application not
installed into system config. Current extension f8da821e3c76e26e73aa9d89a712eab0e0faa319
and all siblings/follows preserved. Config and workspace final runtime/llm locked
objects match. Actual daemon identity separate from CLI/assembly identity.

## Documentation and verification evidence

- [Design](design.md), [state](state.md), [rollout](rollout.md).
- [W evidence](codex-web-evidence.md): full diff/commands/identities; exact native
  protocol+consumed fields and55 fixed config restrictions pass; reproducible
  catalogs unchanged; full Go/tagged deterministic +109 browser pass. Original
  CI SQLITE_BUSY reproduced current2/20/base3/30. Deterministic held-lock test
  fails old source (28672-byte DB initialized), passes fix; bounded count100 cold
  conditional, storage/fence/cancellation and full quicks pass. Final W CI
 42533307656 success. W1 disk log omission honestly recorded; native tool evidence
  retained without redundant rerun. Docs reference.md, submission-storage.md,
  API comment and repository update skill changed with feature/test support.
- [R evidence](runtime-evidence.md): focused naming Go, tagged compile, local
  protocol, Ruby3tests119assertions, pin/module/Node/diff checks pass; fresh unique
  absent-before-build vendor proof passes with final digest
  sha256-jUWhtHeiuyvh4Rzf/0KePGFrG72pNimtH6GBKJhRVkk=. Narrow postFixup fix
  evaluated/script bash-n and exact dependency byte-equivalence proof; reused
  unchanged checks. Docs codex-package.md/session-preparations.md updated.
- [C evidence](configuration-evidence.md): active hooks/generated messages,
  graph/eval/diff pass; complete unchanged DeepSeek TOML exact Draft7 schema and
  private native catalog load pass, malformed catalog negative rejects. Provider
  call still post-activation. Pure channels need no new reusable docs.
- [S evidence](workspace-evidence.md):35nodes/all edges+follows/extension/six
  sibling closures preserved; exact joint deployment checker and full C/S locked
  runtime+llm equality pass; clean committed-source eval. Pure pin no new docs.

Required post-review gates: namespace ownership; .167 prompted low/high/native
question/cancellation/retry/teardown; conditional steer; .165→.167 resume/fork and
separate old reader; managed naming lifecycle/failure/forced-exit/ordinary daemon
continuity in disposable VM; packaged/composed checks; exact system/profile builds.
No fake/schema pass claims native isolation or real-provider adherence.

Disposable support harness runtime-naming-vm.nix SHA256
4384c86e11826b288cc3928d8a6a56af3ac2bc43f55ddc8954395e4cf7ba72b4;
review it with committed fixture guards and final head binding in R evidence.
It is session-only raw verification support, not a new installed subsystem.
Retains prepared-source closure, exact package/fixture/native/catalog manifest,
protected ancestors, UID1000/systemd/cgroups, guest-private state and denied-canary
firewall. Verify graph/kernel cache before its post-review build/execution.

Final R CI42534510998 attempt1 for71654e18 observed separately; old42533810335
cancelled after archived failed fixup logs. Current CI outcome not yet known.
An unavailable managed observer is a monitoring limitation, not passing evidence.


## R10-N: completed upstream provider-fork fixture (2026-11-24)

Review only the completed B15-N diagnostic deliverable, before its bounded native
run. User authorized implementation of current-portal provider switching with
new native IDs; no custom Codex behavior patches. Numtide packaging and its
packaging bug fixes remain allowed. This fixture is an upstream reference, not
portal implementation or final packaged-runtime acceptance.

Worktree: `worktrees/2026-11-08-codex-version-update/codex-web-unpatched`.
Base/current fetched default: `30bf3636e14ae45547c79f2091a3897eb3b635ed`.
Head: `add7367ce56e617423723ef837e0f6e39d8051db`,
tree `abcbb67ea2220ad4cf011bd8fb94d70d84c7d9f6`.
Complete series: one commit, `codex: add upstream provider-fork reference fixture`.
Two-file final diff:660-line tagged test and54-line docs/reference.md section.
No production client/runtime interface, dependencies, pins or migrations changed.
No repeated update stream or obsolete iteration; old patch campaign is not in
this branch. Pre-rebase c99745c is preserved by its named local ref; range-diff
proves the one patch unchanged after refreshing to current default. Native client,
fixture helpers, tool/module declarations and test blob are unchanged by rebase.

Risk HIGH because the fixture starts native processes in private namespaces and
tests provider/policy boundaries. Retained reviewer0 Sol/xhigh/read_only is
independent and capacity-confirmed. Apply general, architecture/repetition,
scope/proportionality and risk/compatibility lanes, reading their references.
Assess the trusted-local-operator boundary, private home/etc/network and process
ownership, stop/join, real-client request shapes, actual model-visible inherited
history and provider/settings assertions, paginated history/cutoff/refusal logic,
first failure and150/180-second bounds. This is one diagnostic topology, not a
new conformance framework. No production credentials/network model service.

Design: D10/D11-N in design.md. Evidence: b15-native-0172-core.json
(SHA2569a29271f5fe3551da050edb0d0dd4b5df11b6abeeac5c95ecdbb8618a8e04cf1)
and its referenced logs/artifact receipts. Tagged compile/list selects exactly
three controls; final Projection11 and existing namespace21 subtests pass in
the declared Nix environment. Initial compile failed on a nonexistent options
field before tests, then was corrected to existing database/ledger fields.
Gofmt/diff checks pass; no hook framework or active hooks, no bypass.

Official0.172 complete musl artifact is hash-bound, all44 extracted regular files
compared byte-equal. Native SHA256
ad83b94c093f0cdd8176a6bc8005a461bdf23a759863e157d40f562b8a9d664d.
Source tag rust-v0.172.0 resolves to3d86e43b075adeba2193ec5c22ac92f55afd82e6.
Signature cryptographically unverified; digest metadata equality is not signature
verification. No native execution yet. Exact prepared invocation/env/preconditions
are in the core receipt; these are not a result.

Documentation route: native fixture reproduction and limits → library maintainers,
reference/how-to → existing README-linked docs/reference.md, Native provider-fork
reference fixture section → committed code and quick evidence. Lead applied the
required prose skill directly; commands/identities/limits preserved. No moved
anchors or retired supported upgrade path. No migration or deployment claim.

Review the complete base-to-head diff and explicitly conclude history/migration,
repeated streams, documentation placement/preservation and residual gaps. No
tests/eval/build/native/CI/source writes or nested reviewers. Report findings or
no findings with exact reviewed head; B retains fixes, lead owns native release.


### R10-N affected follow-up: first-history materialization

Review completed clean be958bace12ff5a9e685d9f870babe41718b9089
(tree90a1f5381c08ced3db99736c7260fefd2b0eb82c, base30bf3636).
Prior reviewed add7367 is preserved under the before-first-history local ref;
B consolidated the same diagnostic purpose with ordinary amendment. Full branch
still one commit/two files, no migrations/pins/production APIs or repeated streams.
Affected delta add7367..be958: fixture+144/-4, reference+7 lead-written lines.

First native run failed17.61s before inference/fork because fresh raw roots lacked
initial stored history before the ordinary Send preparation. Exact internal RPC
was unobserved. D11 tail records accepted correction: actual Client.Request initial
turn/start for original first markers; exact response/turn/correlation/completion
required; no pre-materialization resume, extra bootstrap, retry or swallowed error.
Ordinary SendWithOptions remains for fork continuations and later turns.
Native topology/bounds/policy/history/cleanup claims unchanged. Production fresh
send and uncertain-result behavior remain separate required final acceptance.

New evidence: b15-first-history-core.json SHA256
c1ed0e6d34ea88e4c72a18f85139ad4bce1dc3dc3b43900d205a0910c4b2f38f;
b15-first-history-quicks.json SHA256
f22d0a674f3be6e67d9d1a70a7de74334816a14828bc138b046ff77a1384d115.
Projection23 controls execute actual helper with request recorder and ordinary
continuation seam; all pass. Namespace21 unchanged-input evidence retained.
Formatting/compile/list/diff checks pass; exact tested blob committed.
All commands joined. Prior native failure retained unchanged, no rerun.

Apply affected general/architecture/scope/risk concerns using R10-N unchanged
context; do not redo unrelated inventory. Verify request path, exact setup/options,
matching completion/uncertainty rejection, real Send continuation, docs boundary
and one-purpose consolidation. No tests/native/build/eval/writes. Report findings
or no findings with exact head; this does not certify native runtime.

### R10-N affected follow-up: empty-root persistence

Review clean e4c683ae5ab48185ce0b3ade60e4f3f73b7089d4,
tree ed02b198c6ae3364ca40d28a17d14d2c2b5a8189, parent/base30bf3636.
The complete branch remains one two-file diagnostic commit (+800), with no
migrations, production APIs, pins or repeated update streams. Prior reviewed
be958 is preserved at2026-11-24-codex-unpatched-before-root-readiness-be958ba.
Affected be958..e4 delta is+58/-119; raw-first-turn helper and12controls removed.

Run2 accepted initial turn/start, then failed at thread/turns/list before
completion or provider evidence. Tagged source establishes an explicit public
persistence path for untouched loaded Local/Paginated roots. D11's replacement
brief requires one thread/read(includeTurns=true) immediately after raw start,
exact ID/cwd/Paginated/explicit empty turns, failure before any send otherwise,
then ordinary SendWithOptions for every marker. Mandatory pagination, model-wire
history, concurrency, policy, receipts, first-failure and runtime bounds remain.
This initial hydration is deprecated but supported, disclosed in the lead-written
README-linked reference section. No storage fallback, sleep, retry or production
fresh-send acceptance is introduced.

Core b15-root-readiness-core.json SHA256
81eeb97acc9050a78eb382f07e7589f8a04ed25f29a067ae8f4c4f9ccc934bb5;
quick receipt b15-root-readiness-quicks.json SHA256
d17676e00c59691d1ffbfa5d89477721032c6ea8e18003e6897a16a5afb45b10.
Projection22 passes through the actual helper; namespace21 evidence has unchanged
owning inputs. Compile/list/gofmt/diff pass; exact tested source is committed.
Both failed native runs remain separate and immutable; this head is native-unrun.

Same independent reviewer0 retains Sol/xhigh/read_only. Apply the affected
general/architecture/scope/risk concerns at HIGH risk; retain unchanged R10
conclusions and avoid duplicate unrelated inspection. Assess actual helper/order,
failure controls, restored ordinary Send, consolidation and documentation fidelity.
Report exact reviewed head, findings and residual limits. No tests/native/eval,
writes or nested reviewers. B retains fixes; lead owns bounded native release.

### R10-N affected follow-up: explicit root naming

Review clean b8bf96f4ebc451ea65291b722c0e5a9fa47e41c2,
tree c867cb2cf39873e86a822100a4255e51cd2dc159, base/current default30bf3636.
Whole branch is one diagnostic fixture/reference commit (+899); affected
e4c683a..b8bf96f delta is+158/-59. Exact e4 remains preserved under
2026-11-24-codex-unpatched-before-root-naming-e4c683a. No migrations, repeated
pin streams, production client changes or old campaign transitions.

Run3 disproved the previous empty-root readiness inference: rollout and history
projection existed, but the separate metadata row was absent. D11 final naming
brief replaces that setup with one public Client.SetName per new synthetic root,
then exact named metadata and explicitly empty paginated history before Send.
The helper uses the existing real client;17 replacement wire controls reuse
existing Unix WebSocket helpers and verify the actual name method/params and
ordering. Positive control reaches ordinary Send's first policy read, where its
scripted refusal ends the check. No pre-name read/resume, repeated naming, extra
history message, alternate storage, event API or fallback initialization remains.
Lost/unknown naming means missing/failed acknowledgement; the public method
discards positive result-body shape. Subsequent exact state validation remains
mandatory. All original native assertions and runtime bounds are unchanged.

Core b15-root-naming-core.json SHA256
38fe6d5ea20821ca52f050e61264c8a3bc7a7c52ce731ee8575086ca9406acfd;
passing b15-root-naming-repeat-quicks.json SHA256
4ccd2943c07a5ec5906f5502259dbe369edad38217025e99703a9330e5f87e0e.
Projection28 PASS, package0.107s; formatting/diff pass, namespace21 evidence
reused for unchanged inputs. Initial mock missing modelProvider failed before
naming controls and is retained separately. Exact tested source is committed.
All three failed native runs remain immutable and give no topology result.

Same reviewer0, retained Sol/xhigh/read_only, applies only affected HIGH-risk
general/architecture/scope/risk concerns. Reconcile growth with actual public
client coverage, strict state validation, failure ordering, removed alternatives,
one-purpose history and README-linked reference fidelity. Reuse unchanged R10
conclusions; no duplicate unrelated inventory, tests/native/eval/writes or nested
reviewers. Source-stage findings and residual gaps only; B retains fixes and lead
owns runtime release. Final packaged production fresh-send/recovery remains
separate required work.

## R11-P: minimal numtide Codex 0.172 package source

Requested outcome: retain the pinned numtide recipe and permitted immutable-store
daemon packaging fixes, select exact upstream0.172 inputs, and assemble the new
executor layout without provider/TUI/settings behavior patches or unrelated input
changes. This is a package-source deliverable; native build and production portal
compatibility remain later acceptance work.

Worktree dev-workspace-unpatched; exact head
e4c235cc08dc7c12c1306623f0542eeff662f05b,
tree b40298e940549531c123a68ab34130d0b3b6387e, parent/current default
d15735fa9695aaed3cb45c073e01b8ef4e6904c8. Complete series is one logical package
commit, five files+239/-96: flake.nix,41-line nix/codex-native.nix wrapper,
nix/codex-package.nix, nix/tests/codex-package.nix and docs/codex-package.md.
Formatting is limited to owning files. No migrations, lock/input update streams,
Pi edits, obsolete fixups or old campaign transitions. No publication/deployment.

Design is P12 at design.md tail; P10/P11 receipts establish the recipe interface
and source. Exact llm91ff stays selected. The wrapper uses ordinary overrides and
appends the executor Cargo target/install/link/manifest step while preserving
upstream hooks and its daemon packaging patch. It pins upstream3d86e43 source
and source-verified paired V8152.2.0 files. Cargo vendor hash
sha256-baArx7G/DmmT+1k4ykHoBnVU73ta0F+Hai4hWBkHV/Q= was measured through
the pinned ordinary recipe and verified once; no fake hash is committed and no
main cached-builder hash is substituted. Assembly retains old layouts and requires
the executor/execServer entry for0.172+, preserving materialized resources,
unmodified executable bytes and dependency retention.

Source parser/owned-module formatter/diff checks pass. The exported fixture-only
check uses the actual assembly script, covers old/new layouts, copied bytes,
linked resources and missing helpers, and passed in3.588s. Its exact derivation
was unchanged after final hash selection. Initial vendor exit1/130.016s was the
expected fixed-output mismatch; corrected vendor exit0/186.565s verifies the
same recipe hash. Source/vendor/fixture outputs alone were realized; no Rust,
V8 archive/binding, native executable or assembled real runtime was built.

Known gaps: actual application drv evaluation hits existing Pi IFD (kept
disabled); source constructor and package check bind the same raw selection,
but full application equality is not yet established. Existing workspace-portal
postFixup0.165 assertion and naming release checks remain required later work.
Rust1.98.1 compatibility is unknown; upstream's1.99.1 toolchain declaration is
not a demonstrated minimum. Official N runtime results cannot certify this
selected numtide package, native daemon selection or retained-state compatibility.

HIGH risk for native package layout, host/daemon selection and retention;
retained independent reviewer0 Sol/xhigh/read_only covers general, architecture,
scope and risk lanes. Review the complete series/final diff and explicit
no-migrations/no-repeated-stream conclusion. Owning interfaces are runtime
lib.mkCodexPackage, raw codex-native export and workspace/package checks; system
consumers supply their own pkgs and later pin the same raw selection. Preserve
mkCodexPackage's existing public contract and closure semantics.

Documentation route: package selection/layout/retention and check limits →
maintainers, reference → README-linked docs/codex-package.md → final source and
fixture/vendor receipts. Lead performed the direct prose pass. The existing
daemon/rollback/naming guidance stays intact; no anchor move or supported upgrade
retirement. Individual execution evidence belongs to this session.

Review source only, after the final compact P12 receipt is available. Do not run
tests/builds/evaluation/native/CI or edit files. Report findings with exact head,
history, documentation and residual runtime conclusions. P retains fixes;
lead owns native build and publication disposition.

Final P12 receipt is available: p12-package-preparation.json15628B/SHA256
8a6a3c3db60a55e194a0d305527f1e2da6b921c6bc46cbf22d09f0b90bf8c3d7.
Its final validity observation also found the declared V8 outputs present, with
origin/time unknown; P requested no V8 realization and claims none. Native and
assembled real outputs remain unrealized. All P windows/commands are released
and joined; R11-P source review assignment5acdc08f is active.

### R10-N affected follow-up: precise refusal classification

Clean eb0fa01b076b011aa9b7fa42aec16cb78064781e,
tree f548ff4a4d54d6787bc0b65b180336caff6bd591, parent/current default30bf3636.
One two-file diagnostic commit (+1160); affected b8bf..eb0+270/-9. Exact b8bf
preserved in before-resume-classifier-b8bf96f ref; all prior native evidence
unchanged. No migrations, production APIs/pins or repeated update streams.

D11's classifier brief separates the known B override on a still-loaded A root
from native RPC refusals. The current client guards a successful A lifecycle
response with an exact plain error before caller unmarshal. The new helper
requires that precise mismatch and undecoded result, unchanged provider counts,
and immediately equal complete paginated history and owned metadata/settings/
policy. Existing no-override thread/resume observations supply effective policy;
wire controls prove they send only threadId/excludeTurns and cannot reapply the
expected settings. Same loaded client/server, no intervening unload/cold rebuild.
Unknown provider moves to configuration-resolving fork with exact native-32600
unconfigured-provider error. Other native negative requirements remain strict.

Core b15-resume-classifier-core.json12923B/SHA256
cce79d6d0dc6da46102c4395f9bb60fe5dc5ccf110912e55ea03abc42a6a4476
binds complete/affected ranges, source and unchanged inputs, the passing quick
receipt b1cecdbf1395c89a39c2bcfb217786b7070968053ca3bdbf01572aa1d209f47f,
all preserved refs and native logs, and prepared-only command. Projection56
PASS/package0.289s (28 new real-client controls plus28 retained); format/diff0,
namespace21 evidence reused for unchanged inputs. No failure/retry in this batch.
New head remains native-unrun; run4's positive prefix is scoped separately from
its failed classifier and unrun managed-policy/restart tail.

Same reviewer0 Sol/xhigh/read_only, affected HIGH general/architecture/scope/risk
lanes. Inspect error discrimination, actual helper/wire controls, policy
observation versus mutation, complete state equality, source-bounded unknown
fork error and proportionate test growth. Retain unchanged R10 conclusions;
explicitly assess the one-purpose history and README-linked reference limits.
No tests/native/eval/fetch/writes/nested reviewers. B owns fixes; lead releases
execution only after source review disposition.

R10-N disposition: reviewer0 completed the affected eb0fa01b source review with
no findings, retaining Sol/xhigh/read_only and independence. Lead accepts the
four HIGH lanes, full one-commit history/no-migrations conclusion and reference
placement/preservation. Projection56 controls and unchanged namespace21 evidence
are scoped correctly. Run5 is separately released; whole native behavior and
final selected numtide/portal compatibility remain unproved.

### R10-N affected follow-up: managed provider clamp

Final clean a0c3f8e3fec23e6bc85961a42ccc34263a16b01f,
tree b7102cf4d40b08d829d8e0a4db9c768f107974d1, direct parent/current fetched
default30bf3636e14ae45547c79f2091a3897eb3b635ed. One diagnostic commit/two files
+1296 (1208 fixture/88 reference). Affected eb0fa01b..a0c3f8e +147/-11. Exact eb0
preserved at before-managed-clamp-eb0fa01b; all previous refs and five failed-run
pairs remain. No migrations, production/client/API/schema/pin changes or repeated
update streams. The one fixture/reference purpose remains consolidated.

Run5 passed the updated loaded-state invariant, unknown-provider fork refusal,
bogus cutoff and complete ancestor history, then failed the incorrect managed
RPC-refusal assertion. Exact source and retained private state prove requirements
clamp requested B to A and create a child before the client's provider guard
discards its result. No complete run5 reply/returned-child read is claimed.
D11-N's replacement uses supported config.model_provider=B with absent top-level
modelProvider and an empty raw resolver on the same actual public Client. It
requires one successful decoded new nonancestor child/exact parent, effective
A/model/high/cwd/never/readOnly, direct returned-child metadata and full paginated
history, and unchanged source state/history/settings/policy/counts A4/B2. No child
send, lookup, retry or production guard change. Separate top-level mismatch and
native admission negatives remain. Restart/final A5/B2 path remains required.

Core b15-managed-clamp-core.json15462B/SHA256
7dcd1f8c9d499ada53a627ca7bdeed9687e570aea8aba8bcd252bad6fedb0da8;
quicks2277B/SHA2564849e079d9d78bfa415083f2725ebe0d9df3c7d148f1389ac6e9fdc009cce0cb.
Projection80 PASS/package0.458s, wrapper8.917s; 24 added actual-client wire/empty
resolver/result/follow-up controls plus56 retained. Format/diff pass once; unchanged
namespace21 inputs reused. Lead verified clean head/tree/parent/series and packet
binding. No new native result; all five prior runs remain failed within their
scoped evidence. Official artifact signature remains unverified.

Same independent reviewer0 Sol/xhigh/read_only, affected HIGH general,
architecture, scope and risk lanes; retain unchanged conclusions. Assess the
intentional override form, strict returned child/state/history checks, no unsafe
result inference, proportional actual-helper controls, whole-history/no migrations,
and documentation. No tests/native/eval/fetch/writes/nested reviewers. B owns
fixes; lead retains acceptance and utility release. Runtime R1 and P build are
separate packages. R3a source waits for this review boundary to keep HEAD stable.

Documentation route: native-reference clamp observation and guard limitations →
maintainers/developers, reference → README-linked docs/reference.md native-provider
fixture section → exact fixture/control/source core. Lead wrote the paragraph
with vpsFree writing guidance; existing recovery/namespace/packaging anchors remain.
Individual run evidence belongs to session records, not the product reference.

R10-N clamp disposition: reviewer0 returned no findings on exact a0c3f8e,
with all affected HIGH lanes, proportionality, full consolidated history/no
migrations and reference preservation accepted. Lead accepts source-stage result.
Actual native clamp/history/restart/final-count gates remain. R3a is separately
released above this commit; later N execution must bind the final reviewed source
composition rather than blindly reuse the prepared a0 command.

### R12-R1 final source review: dormant binding codec and resolvers

Complete runtime range d15735fa9695aaed3cb45c073e01b8ef4e6904c8..
4ddc2e033c1d0a284a422350402ad0da469d64ca contains two distinct purposes:
accepted P12 e4c235cc package selection, then R1 codec/resolver preparation.
Final tree9591357eef1cf3dff6931b33a8abce6ccdefb9d9, clean. Affected range is
e4c235cc..4ddc2e0, exactly8 files+3724/-31; full13 files+3963/-127. All five P12
file blobs unchanged. No obsolete iterations, fixups, repeated pin streams or
migration versions; no live schema write, release/deployment/external use. This
is a future private schema codec with production admission deliberately disabled.

D11-R and final R1 API/legacy clarifications own the design. Implemented real
Go/Ruby strict schema3 codec, typed current eligibility resolution, historical
receipt-target lineage and pure all-or-none expected-revision commit construction.
Production ReadState/provider_state still admit only schema1/2. Initial identity
registration, fork-v1 journal, actual locked roster completeness and socket
runtime validation remain R2; no partial worker/manifest/capability activation.
Old Codex/Pi routing stays unchanged. Current preconditions are not authorization;
historical targets are neither authorization nor proof of native receipt absence.
The writer must revalidate under locks; unknown/missing lineage cannot become
absence or fallback. Explicit session selection may retain established1→2
conversion; workspace no-op stays1; neither creates schema3 bindings.

Final compact evidence is the last D11-R / R1 section of runtime-evidence.md.
Final file614978B/SHA256357e1abec92605cf0aac96117d43520d13cf6a14d2fbde458139ec9d89771e6c;
old603457B prefix SHA256472888bacc7fe0e669c949883d0c8d5a387801c411b35ae175dd3abd9b053bd8
preserved. Lead verified these bindings and clean full/affected series. That
section contains eight file hashes, environment declarations/full selected tool
paths, commands, final outcomes and retained earlier failures. Go owning package
PASS1.066s; Ruby93runs210assertions, no failures/errors/skips0.238408s; shared90
cases plus complete2048-operation lineage/2049 refusal and real production
schema3 refusal. Corpus74373B/2222lines SHA256
7f62abb631fda9346168d0b55764ee167c469b0b59f5fd5225e06f5e8eda8790. Code629Go/275Ruby,
controls346Go/147Ruby; test data dominates added lines. Assess actual scope and
proportionality before detailed hardening; no framework exemption is assumed.

Risk HIGH: prospective persisted-state/identity/receipt integrity and shared
Ruby/Go contract. Same independent reviewer0 Sol/xhigh/read_only, all four lanes.
Use actual code/shared corpus/production reader changes and complete branch
history. Reuse unchanged R11-P conclusions within scope. No tests/builds/eval/
native/fetch/writes or nested reviewers. P's immutable e4 compile and I2's
codex-web R3a are separate; runtime source is held stable for this review. I0
retains fixes; lead decides acceptance and R2 allocation.

Documentation route: binding format, current versus historical resolution,
lineage, pure candidate limits and activation prerequisites → future writer and
adapter maintainers/reference → README-linked docs/codex-providers.md#binding-codec
→ real paired codecs/corpus and explicit pending writer/consumer work. Lead
performed the direct prose pass and exact final legacy clarification. Existing
worker/recovery guidance and anchors remain; session evidence stays here. Require
explicit placement/preservation and full-history/no-migration conclusions.

### R13-R3a final source review: exact prompted Luna catalog

Clean codex-web56852f238f47edeeecc1e9f4a68e8bc041a841ee,
tree273e279d2277bff4b612e49b51c4f7422791169e, direct parent accepted diagnostic
commit a0c3f8e3fec23e6bc85961a42ccc34263a16b01f. Complete current default base
30bf3636e14ae45547c79f2091a3897eb3b635ed gives two coherent purposes: unchanged
B fixture/reference, then R3a catalog compatibility. Affected8 files+512/-203;
complete9 files+1808/-203. Generated Luna resource168 lines/62432 bytes and
parameterized existing controls explain most growth/churn. No migration, public
API, durable format, lifecycle, native fixture, client, runtime or pin change;
no obsolete/repeated update stream. B fixture and native-reference suffix remain
identical. Prior R10 conclusions apply only within their unchanged source scope.

D11-R3 owns the brief. Explicit refresh validates exact3d86 full catalog667893B
SHA256d50b6749506d97e5f334dbabcb666eb1689f423cf3e88cfabdcf3c536b873068 and
new derived62432B SHA2568e13505e9735049a6fd25579d30525bb8c3a1d016b00d9a0cdf98d804fa579b8.
Only the existing three transformation fields change. Separate resource and
provenance preserve strict0.163 full/Luna and prompted0.164/.165 bytes. Private
contract-aware allowlist admits new Luna only for prompted low/high; strict
original model/catalog pairs remain. Public APIs, fixed request/sink/retry/
deadline behavior stay unchanged. Catalog content does not identify native
version or establish tool-effect isolation or runtime compatibility.

Core r3a-source-core.json8499B/SHA256
a81c41fb5ea1dca3591ae1ad794537865589ddc33baaea9655bf791019c3e226 binds exact
source/resources, old/input hashes, commands/logs/environment and first failures.
Lead verified packet binding, clean head/tree/series/diffstat and current skill.
Seven nonzero Go selectors/69 pass records, package0.870s; refresh/independent
three-field compare/two altered full-source refusals without writes, coverage-only,
AST/gofmt/diff pass. Missing offline shell derivation and ambient gcc were
corrected through already valid declared tools without acquisition. Attempted
removal of a test helper broke retained callers; wrapper restored and final
focused checks pass. No failure is relabelled as a passing check.

Risk HIGH: ephemeral contract isolation boundary and immutable catalog admission.
Same reviewer0 Sol/xhigh/read_only; general/architecture/scope/risk lanes. Review
actual helper/refresh/controls, strict versus prompted separation, supported
legacy callers and proportionality. Full corpus schemas and exact0.172 native
behavior remain separate future gates; no source controls prove them. R2 and
R3b production paths/pins remain unimplemented. No native/build/eval/fetch/tests/
writes/lifecycle or P polling during review. I2 retains fixes. Reuse R10 without
re-running its tests, and explicitly assess full two-purpose history/no migrations.

Documentation route: catalog/utility contract → maintainers/reference →
README-linked docs/reference.md; update commands/provenance/verification order →
maintainers/procedure → skills/update-codex-web/SKILL.md. Exact new resource and
unchanged old resources/controls support the text. Lead directly wrote final prose;
B reference suffix and all recovery/namespace anchors remain. No supported path
retired. Individual checks and raw logs remain in session evidence. Require an
explicit placement/fidelity/history conclusion and remaining native gates.

R13-R3a disposition: reviewer0 no findings on exact56852f2, all four HIGH lanes,
complete two-purpose history/no migrations and documentation placement/fidelity
accepted. Lead accepts source-only completion. Exact experimental schema, full
corpus/config checks, prompted native and runtime/portal gates remain. Feature
publication preparation is separate and does not authorize default integration.
At that checkpoint R12-R1 Important findings remained open with I0; no
cross-package waiver was applied.

### R12-R1 direct remediation disposition, 2026-11-25

Lead accepted exact acb12df556df86cbb583b687591c46457eb6e498/tree61da47135e9ddd41e01f1e47e8bd100e82a8c5a4
after focused inspection under mandatory-change-review steps9/10. The original
reviewed4ddc ref is preserved, e4 parent and all five P12 blobs unchanged. Complete
d157..acb remains P12 plus one amended R1 purpose, with no live migrations,
release/deployment/external consumption or repeated pin stream. Original HIGH
general/architecture/scope/risk/history conclusions remain scoped to unchanged
content; no second reviewer turn is needed for these requested narrow fixes.

Finding1 resolved: inspected actual State.MarshalJSON and candidate encoding
controls. Required nonnil empty schema3 bindings survives with its revision;
nil refuses, legacy1/2 encodings omit binding fields. Both real decoders accept
their candidates, and Ruby also accepts the exact logged Go bytes for all three
schema cases. Finding2 resolved: prospective shape validation rejects present
empty receipt.session/selection identities before typed zero values lose presence.
Shared absent/nonempty/inherit controls agree; actual production legacy readers
and shared validator remain unchanged. No generic normalizer or new API was added.

Matched all five changed source hashes, three log hashes and final evidence
621779B/7b1964d334c3e45614c8a57339c9b36fc752117e6b154e552ce6804a95dd6177,
including exact old614978B prefix357e1abe. Go107 shared cases and relevant direct
controls PASS1.201s; Ruby111runs/249assertions PASS; three actual Go-to-Ruby
candidate encodings PASS. Lead-authored six-line contract clarification matches
the fixes. Both Important findings are closed without waiver. Production schema3
remains off; R2-T source/doubles release is separate from runtime acceptance.

R3a publication follow-through: exact reviewed56852f2 published on the authorized
SSH feature ref, master30bf unchanged, comparison captured. Proof71a241c0 binds
the exact remote head. Lead bounded API read confirmed Check45516675221,
workflow354268218/attempt1, completed success at that head. Native/schema and
runtime/portal gates remain separate; no integration or deployment is authorized.
