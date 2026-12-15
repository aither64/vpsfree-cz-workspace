# Package A corrected current-base final review packet

**Prepared for lead-owned mandatory complete-series review.** Lead accepted the
focused package and all five final no-build gates on the exact candidate below.
This packet does not record independent acceptance of the corrected series.
The rejected f83 packet `A-final-review.md` remains byte-identical historical
evidence (22,935B; SHA256
`fe73ad729741cfe9d449b0f360a47e093ae8aea2f0519de999d076f9898c83c7`).
Use this version for the moved-base, corrected review. No reviewer was invoked
while preparing it. No evaluator, comparator, hook or store query was rerun.

## Review target, outcome and authority

- Initiative: `2026-12-01-vpsadminos-nixpkgs-2611`; existing `plan.md`, `state.md`,
  architect-owned `design.md`, and implementation log `A-artifacts.md` share this
  tracking directory. Lead owns acceptance, current state and review invocation.
- Repository: vpsAdminOS, canonical `git@github.com:vpsfreecz/vpsadminos.git`.
- Candidate worktree:
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final`.
- Baseline worktree: sibling `vpsadminos-baseline-762-final`, detached/read-only.
- Base: `762597fcd54f39d3128528744f5b936673adf2ef`;
  tree `f88ab2ff898d6dad546a7f00fd5dbacdbb408c8c`.
- Head: `cf51447975c6ee4c660c1ec86148a516ac2a8fd5`;
  tree `2972e9476e816ac0b411480f3a26e9db2689a9b9`;
  parent `bebc75fb06325134e8976b0ca5e59e477f99118c`.
- Complete series: eleven logical owners, 164 changed paths (155 present,
  nine deleted), **NO MIGRATIONS**. Both worktrees and logical indices are clean.
- Candidate is detached. Local/remote delivery refs remain historical39f;
  remote-tracking staging remains762. This is a local committed candidate,
  not publication or a new remote-state claim.

The requested result is the host26.11 port with the accepted incoming changes,
separate stable/unstable guest inputs, retained GCC16 kernel/livepatch identities,
normal runner resource forwarding and documentation. Verify the complete series
and its actual ordinary/dedicated consumers, not only the K correction or the
latest compatibility commit. Preserve ordinary build1/regression behavior,
explicit older-boot revision1, production manager behavior, protected builders,
literal patch bytes and all disclosed reproducibility limits.

Acceptance requested from the independent reviewer: scope and commit split;
all four original finding dispositions; effective retained identities and pin
isolation; configured/captured admission through actual factories; singular/plural
kernel interfaces; public guest retirement/retarget accounting; whole history,
repeated dependency streams, diagnostics exclusion, documentation placement and
an explicit **NO MIGRATIONS** conclusion. Earlier owner reviews are supporting
material, not current full-series review or runtime qualification.

Risk is **high** because the series changes host/node behavior, native
process/namespace boundaries, public Nix/test contracts and compatibility with
upstream26.11. All four lanes apply: general; architecture/repetition;
scope/proportionality; risk/compatibility. Retained reviewer0 was observed
ready, review-purpose, read_only, saved `gpt-6.1-sol`/`xhigh`. Lead must reverify
eligibility and independence and assign the real review without overriding saved
settings. Reviewer must read the mandatory-change-review skill and all four
lane references, inspect directly and return findings; no nested reviewers.

Current substantive authority: architect correction d92e/682e, moved-base
f98e, loader-faithful observer e0d9, truthful guest transition e4fd,
finite source prerequisite0b9 and mechanical source2 correction066c;
lead releases/acceptances are recorded in the assignments and frozen specs.
These authorize the supplied source/no-build evidence only. Realization, VM,
CI, push, publication, default integration and session lifecycle actions remain
outside this handoff. No new subsystem or fallback is authorized by the packet.

## Eleven logical owners and consolidation

| Owner / purpose | Current commit | Parent | Paths | Normal hooks |
| --- | --- | --- | ---: | --- |
| H — os: port host integration to nixpkgs 26.11 (v11) | `520d588da1cf3d1785174ff2ed8d2cab77d4b83f` | `762597fcd54f39d3128528744f5b936673adf2ef` | 45 | PASS0 / 5455ms |
| G — nixos: use current stable inputs for 26.11 templates (v9) | `1f0083da9a345cd827a7b53f40370aec8a409d31` | `520d588da1cf3d1785174ff2ed8d2cab77d4b83f` | 20 | PASS0 / 5323ms |
| K — linux: retain GCC 16 kernel and livepatch build identities (v11) | `e72bd22521d698f9e908e470b589ddb0acdf0ca2` | `1f0083da9a345cd827a7b53f40370aec8a409d31` | 33 | PASS0 / 5417ms |
| V — os: set the development version to 26.11 | `05a4d1ee01671812ec228b7a66353159a53634a6` | `e72bd22521d698f9e908e470b589ddb0acdf0ca2` | 25 | PASS0 / 5461ms |
| Gems — os: update packaged gem dependencies | `ef6351f77ab2d28bad8b4fc33c2923a1e21fab20` | `05a4d1ee01671812ec228b7a66353159a53634a6` | 36 | PASS0 / 6297ms |
| DocsA — docs: document current stable porting and source gems (v3) | `5524a1953c4aea969b71d44716e5ead5132fdde1` | `ef6351f77ab2d28bad8b4fc33c2923a1e21fab20` | 1 | PASS0 / 5798ms |
| JSON — test-runner: forward direct JSON resource requirements | `3f6e5c3f4d4fc2a1b9ce54aa361a8985e00dff75` | `5524a1953c4aea969b71d44716e5ead5132fdde1` | 2 | PASS0 / 5144ms |
| DocsB — docs: preserve outgoing releases before nixpkgs ports | `27da65d95bbe4302161cb4d547e074b6404535b8` | `3f6e5c3f4d4fc2a1b9ce54aa361a8985e00dff75` | 1 | PASS0 / 6193ms |
| Perf — os: fix perf map removal after stale lookup (v2) | `782744b85d06e83b3678ad504b79ff54091db62b` | `27da65d95bbe4302161cb4d547e074b6404535b8` | 3 | PASS0 / 5789ms |
| Context — tests: preserve livepatch package source context | `bebc75fb06325134e8976b0ca5e59e477f99118c` | `782744b85d06e83b3678ad504b79ff54091db62b` | 3 | PASS0 / 5589ms |
| Compatibility — os: preserve kernel interface across host overrides | `cf51447975c6ee4c660c1ec86148a516ac2a8fd5` | `bebc75fb06325134e8976b0ca5e59e477f99118c` | 2 | PASS0 / 5335ms |

The split retains independently reviewable H host integration, G guest routes,
K retained recipes/catalog/admission, V version labels, generated Gems, DocsA,
JSON resources, DocsB outgoing release policy, Perf, Context forwarding and the
separate kernel interface compatibility owner. Tests/documentation stay with
the behavior they validate. K's catalog/recipe/qualification changes are bundled
because public plan, configured target and exact module identity must agree.
No temporary correction, fixup/WIP, diagnostic owner or abandoned iteration ships.

`final762.history.json` supplies complete authors, subjects, parents, trees,
old/new owner mappings, changed paths and exact normal hook argv/channels.
`final762.range-diff` supplies the old/new complete series comparison. Every
current commit ran the declared hooks normally; retained message-width warnings
are not hidden. Authors/dates and intended messages are preserved, with K
advanced to v11 for the folded repair.

The rejected `ddd301fc..f83` series and temporary15-path correction
`9c463875cae5f9f0d1d10badec1af40267cd02c6` (tree
`96d3094cddea920782df099ff45d7979d4a7381d`, +216/-43) are recovery/reference
inputs. The complete correction is folded into K `e72bd225`, not appended as a
twelfth owner. All15 corrected final blobs/modes equal9c; later Context's
`outputs.nix` union is exact. Final tree differs from9c only in the two approved
incoming Gems unions. Later owner patch IDs are unchanged except that union;
K is the deliberate semantic correction.

Incoming762 is retained as the exact base. The automated incoming rake-compiler
1.3.4/yard0.9.47 changes stay in the base and are preserved additively alongside
local26.11 requirements and incoming Puma8.2:

| Approved union path | Final Git blob | SHA256 |
| --- | --- | --- |
| `os/packages/osctl-env-exec/Gemfile.lock` | `b2e16d32b7c0af04fa27b4ae9a111fe979c6e44e` | `40c6303460b16cf31ede38133e4a04c427288b63b4671ab7fcd7dc089a60f963` |
| `os/packages/osctl-env-exec/gemset.nix` | `ac306f9a1ab41d9fb7d570aa20ce5f34bbedaed8` | `4cc44101533b28791101ecb6f23ce3df40a059a87d96df83a307a5d4245809b0` |

Repeated input/update streams are separated by consumer and purpose:
H selects host3fdd/release26.11; G preserves the incoming dedicated guest4d32
and unstablef13 tuples while retiring/retargeting only its reviewed20 paths;
K adds literal retained39f and its own complete nested graph for preserved
GCC16 recipes. These are separate consumers, not serial replacements of one
host pin. Shared lock changes have typed H/K ownership in Gate5. Gems is one
final generated dependency owner; no superseded generated update remains.
Preserved historical refs/rollouts are provenance outside the shipping range.
Reviewer must independently assess consolidation and any supported boundary.

Protected common builders are unchanged. Retained48 replaces only frozen batch
data; current readiness, topology, planner, manager, health and documentation
logic remain. Perf uses the selected `kernelBuild.pkgs`, preserves the reviewed
patch bytes and adds no second retained39f patch. Context passes the exact
retained flake to ordinary vpsAdminOS systems with caller-last/null refusal,
without changing NixOS factories or adding a resolver. Compatibility returns
native-complete/retained kernels unchanged, derives missing legacy attrs only
from the incoming kernel's own package set, accepts callable functors, and
preserves the NixOS one-step override without changing kernel drv/out identity.

## Original mandatory findings and implemented dispositions

| Original finding at f83 | Disposition folded into K v11 | Current accepted evidence |
| --- | --- | --- |
| A-LIVEPATCH-BOOT-1 — Blocking: public retained plan selected revision2 while dedicated machines defaulted to1 | Canonical plan includes actual positive-integer `kernelBuildRevision`; only dedicated set/fix primary machines set exact mode and force that revision. Strict configured/captured target, producer, module path and moduleName admission. Ordinary/regression/older-boot source and production manager behavior remain unchanged | Actual113 set/fix and48 set/NFS fix factory projections PASS; ordinary r1/exactfalse; ten independent mismatches refused before JSON |
| A-CATALOG-INPUT-1 — Important: catalog eval lacked explicit retained input | `eval.nix` requires frozen `vpsadminosRetained39f` and passes it into package constructors; no ambient fallback | Complete pure and actual package-backed catalog executions PASS with exact frozen input |
| A-CATALOG-COVERAGE-1 — Important: pre-K assertions were lost | Restore30 missing pre-K assertions; all203 original assertions remain represented alongside all216 existing K assertions; preserve lazy fixture semantics | Complete pure/package runs force old and K cases; source/static assertion inventory preserved |
| A-RELEASE-TABLE-1 — Advisory: malformed113 release table | Repair to six truthful columns, fidelity-only prose/separator work; facts, anchors and qualification status retained | Markdown render/fidelity PASS, nine rows × six cells; exact final corrected blob equals9c |

The15 correction paths are `docs/os/livepatches/6.12.113.md`,
`nix/flake/outputs.nix`, `os/livepatches/qualification.nix`,
`os/livepatches/tests/default.nix`, `os/packages/livepatch-module/tests/eval.nix`,
`tests/configs/vpsadminos/livepatch.nix`, `tests/lib/livepatch-context.nix`,
`tests/suite/kernel/livepatch-fix.nix`, `tests/suite/kernel/livepatch-set.nix`,
`tools/livepatch/discover.sh`, `tools/livepatch/qualification-context.jq`,
`tools/livepatch/tests/ci-tool-closure.sh`, `discover-selector.sh`,
`generic-safety.sh` and `verify-capture.sh` in the same tests directory.
The table underwent the requested vpsFree writing fidelity audit; no technical
fact, release status or machine-significant value changed for style.

These are implemented/lead-accepted no-build dispositions. The corrected complete
series still requires the mandatory independent judgment requested here.

## Complete diff, modes, history and migrations

Evidence root for relative receipt paths below:
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210`.
`final762.paths.json` records every changed path's base/final mode+blob and
final-byte hash, including all nine deletions. History maps paths to owners.
| Receipt (relative to evidence root) | Bytes | SHA256 |
| --- | ---: | --- |
| `reconstruct-762-1/final762.history.json` | 21300 | `11f5e93c3f18655b1f796347069390d89517711e0753c83fa910e85fc2ed49aa` |
| `reconstruct-762-1/final762.paths.json` | 57203 | `0792503e02973f1b9f9f6389968073891bad0ae4896b7ab395597d14e908aff5` |
| `reconstruct-762-1/final762.full.patch` | 360691 | `afddc0154c23dff1d12692e4347361956cc8be6310e0eb73f784d3144919d4ae` |
| `reconstruct-762-1/final762.range-diff` | 29799 | `d68ab6cf5779c900ef1689bcea9285a2e5ca3dcf180a8e5b79aa55b42e56451d` |
| `reconstruct-762-1/final762.diffstat` | 10134 | `23d0fd75a7f48513767375597d6a29a2f680f6a997ec8ef38990a82ff1772940` |
| `reconstruct-762-1/final762.migrations.json` | 1681 | `6a07b22333a78ea43f245c9b89db6c9d60d6b9fe5e4644d6187c03fb6f7d9b3d` |
| `reconstruct-762-1/reconstruction.terminal.json` | 406 | `0051550e5733f2be9677c7f0923c5b96c8b1b00c117e900de3fc2465f6e528ea` |
| `reconstruct-762-1/K.correction-equivalence.json` | 1160 | `5a7b453e73e063c5dc475be7eb99e799e3a2aa6ebec3e1f22eace57e4ca51f36` |
| `reconstruct-762-1/Context.equivalence.json` | 233 | `cd656c0c40b4e19852b1ecd900e9d933fd3475ab140c235e6a3c26f1f79cbf2f` |

**NO MIGRATIONS**, freshly established over762..cf and every path in all eleven
commits. There is no migration-named path or new migration/version/program,
schema/table operation, persisted-format conversion or upgrade-step lineage.
Four added-text matches are PORTING/stateVersion guidance, the existing
activation migration-check comment and a stateVersion fixture. Migration
merge/release/deployment/external-use provenance is N/A because inventory is
empty; this conclusion was not inherited from the rejected series. No evidence,
recovery script, `.gems` content or diagnostic owner entered the source range.

Two literal immutable patch exclusions remain exact:

| Path | Old source / blob | Full SHA256 | Canonical context diagnostics |
| --- | --- | --- | --- |
| `os/packages/ruby/namespace-support.patch` | H `57394e13de77a31fedebf3e3ce8804a9fb2b7500` / `7acc54339f780195b679130c437086d3e3f57073` | `debbbf304e6291c315892ffd9283803e6aa98ac81d40aa6b2332d3420a3c6494` |13 single-space blank-context trailing-space diagnostics |
| `os/packages/perf/0001-perf-maps-fix-index-lookup-and-removal.patch` | Perf `c2f73c3ceab297caa8804eb26f76d8a42bb0324c` / `32542af0f1b094677d84387f86f8fd521a87a825` | `115f4ffb5eb7a1aba5d3f75738998d0af589b8bc54b639bf98ff22e7d51091fc` |24 trailing-space +71 space-before-tab diagnostics |

`final-quick-2.patch-proof.json` preserves the old owner/blob/full-byte and
exact diagnostic proof. The new review proof rebinds both current bytes/blobs
to the same old sources. Full failed whitespace receipts stay FAILED; the old
151-of153 scoped PASS remains attributed to f83. Correction diff/static PASS
and current normal hooks are separately recorded. No new162-of164 scoped
whitespace check was run for this packet, and no such PASS is claimed.
No wildcard/third exclusion, normalization, attribute or policy change exists.

Mechanical H inventory failure omitted its intentional deletion; K evidence
compared abbreviated/full-index output. Both failed wrappers are retained;
corrected byte/mode proofs and normal commits passed without repeating K apply.
They are evidence-format failures, not hidden source/hook acceptance.

## Focused current-head source acceptance

The accepted focused package is the combination of two immutable runs.
`focused-762-1` completed pure and actual package-backed catalogs, public plan
selection/canonical JQ, five malformed-revision schema/discovery refusals and
selector. Its later48 observation stopped because the ignored observer read a
missing argument on an auxiliary machine. That failure remains recorded; it
was an observer topology error, not observed product identity drift.

The corrected ignored observer uses only `{config,lib,...}`, lazily checks
`config._module.args` membership and exact true, and copies inside that branch.
It neither formally names a missing arg nor supplies a default. The separate
ordinary observer requires explicit membership/false. Every machine is scanned:
exactly one observation must be from literal `machine`, with zero auxiliaries.
No tracked product edit was needed for this correction.

| Fresh continuation shape | Revision / exact | Topology / observation count | Result |
| --- | --- | --- | --- |
|113 set |2 / true |`[machine]` /1 |PASS; releases .1-.7 match canonical plan/capture-shaped target, producer, module path and moduleName |
|113 fix |2 / true |`[machine]` /1 |PASS; selected113.7 route exact, qualification flag remains false |
|48 set |2 / true |`[machine]` /1 |PASS;48.1 exact |
|48 nfsd fix |2 / true |`[machine,nfs_client]` /1,0 |PASS; client present and unobserved |
| Ordinary real factory |1 / explicit false |`[machine]` /1 |PASS |

For each target113 and48, independent mutations of plannedRevision, targetId,
producer, module path and moduleName are all refused before identity JSON.
All ten negatives passed; topology checks remain outside negative tryEval.
Fifteen continuation stages PASS0 in235397ms. Earlier catalog/selection/schema/
selector PASS is reused only under exact clean head/tree/source, plan/capture,
expression, declared environment and flag hashes; the reuse proof binds all95
frozen continuation inputs and15 prior stages. A prior watcher-only exit127 typo
remains an invocation failure with no evaluator launch.

Older-boot actual instantiation is **UNOBSERVED**: no admitted originalBoot
object/path or acquisition permission existed. Exact f83 byte/blob equality is
proved for `tests/kernel-specific/6.12.48/default.nix`, its
`suite/upgrade/livepatch-6.12.48-from-9e13be53e3da.nix` and
`suite/upgrade/original48-boot.nix`. Source still forces revision1, exact mode
is off and configured producer equals captured producer. The ordinary factory
r1 observation is not a claim that the older-boot test evaluated. Its actual
input/pairing qualification remains separate.
| Receipt (relative to evidence root) | Bytes | SHA256 |
| --- | ---: | --- |
| `focused-762-1/focused-1.run.status.json` | 31694 | `15e3d2279558b83465a9a481a4f461bbccc616a35de244de22823670cf81901c` |
| `focused-762-1/focused-1.consumption.json` | 42073 | `2e51ce2b315bd083a991ebc9de402681ad58361d9f2f106fb13bfd0cb371aa4d` |
| `focused-762-1/focused-1.run.plan.json` | 79709 | `cce503d00554f3e5c05a66772f00aa7a778239301b66b3408fbc29b6d79e330d` |
| `focused-762-1/focused-1.run.capture-shaped.json` | 14935 | `cf04596ac9c2a696901739a635817fe6f2045a761f1fb822449504da7d9c7aee` |
| `focused-762-2/reuse-proof.json` | 3091 | `533ae7deb4ee36d0c4c586f1cfa2eb8c9011720e41be0b820cb41668734883bf` |
| `focused-762-2/topology-static.json` | 12751 | `0a3a9e54e96ad5d2dca9d05af472ef1d599814ee84a4c73a107219582711c284` |
| `focused-762-2/continuation-1.run.status.json` | 41067 | `7b9f7ef92c941390c6f19a5983df1bc784565e40606b6e599c62bd447d93d3a1` |
| `focused-762-2/continuation-1.run.results.json` | 16367 | `23b6f8e9dee1236fe202a5550a2833a3ecd9e8fbf2a40c37cae67ce60a6116b0` |
| `focused-762-2/continuation-1.consumption.json` | 97325 | `87019a6d37ff9aa85dff87ecad5200f2962ae10b219877b6aeb442db72368a4d` |

## Finite source prerequisite: failures preserved, source2 available

The original five-stage `final-762-2` run passed Gate1 and Gate2, then stopped
in candidate Gate3 before identity JSON on missing historical build1 source
`d2ed.../pkgs/os-specific/linux/kernel/patches.nix`. This is the unchanged
historical-9e13 build1 package set, not a retained-r2 mismatch. Gates4/5 did not
run then. Status stays FAILED; the exact candidate stderr SHA256 is
`97ca8ee9d74ef17dfa9001838dfc686f45a59baeb0db9a1d7c6c1886cd99a477`.

Source1 failed before expression execution: restrict-eval rejected the absolute
`--file` locator. No fetch body/network/materialization/root/validity/NAR/file
step was reached, and no uncertain daemon effect was reported. Its failure and
empty directories remain. Source2 was explicitly admitted as the mechanical
transport correction, with the exact252B production `builtins.fetchTarball`
expression passed as one literal `--expr` argument (SHA256
`2563d404e68888aa89a1a5f975cf05736ea7d0718293f36b10c9b92c7ed12fee`).
Same daemon/noIFD/jobs0/empty builders/substituters/fallbackfalse/no lock writes,
restrict-eval, exact two GitHub/codeload allowed URIs and >=4GiB floor applied.
No alternate mirror/cache/copy/checkout/derivation realization was used.

Source2 PASS0/65560ms bound all426 guards. Exact returned source:
`/nix/store/s03cqhannsqi0ng16ialbc4klrzlwnc8-d2ed99647a4b195f0bcc440f76edfa10aeb3b743.tar.gz`.
Fresh retained indirect root:
`/nix/var/nix/gcroots/per-user/aither/vpsadminos-2611-historical-d2ed-source-2`.
The root link's own target and strict resolved target equal that literal source;
local validity passed. Independent serialized NAR:185189776B,
SHA256 `875056db2ec26382c8f70eb5474db03da3987e6628f3617246a1c8c2e910e926`,
SRI `sha256-h1BW2y7CY4LI9w61R02wPaOYfmYo82FyRqHIwukQ6SY=`.
`patches.nix` is regular0444/2221B. No uncertain partial effect remains.
FetchTarball was reached and the approved archive/unpack logged; wire/cache/
redirect details were not separately observed. This proves source availability
only. The single materialization allowance is consumed: no further source
invocation, cleanup or recovery operation is authorized. Root/source/directories
remain retained for admitted validation/recovery.
| Receipt (relative to evidence root) | Bytes | SHA256 |
| --- | ---: | --- |
| `final-762-2/final-762-2.run.status.json` | 6979 | `1758788fe4ffd6aa4aad37ee170ab0727f9ea58bb28fe7a186ec434c54dfc52f` |
| `final-762-2/final-762-2.consumption.json` | 40772 | `76252e1047a741f9a283e7f0f510e568e66a35e14b5c588e640f7e1362ec6b34` |
| `historical-d2ed-source-1/source-1.run.status.json` | 3801 | `633ed98173cc099e631209acd0705fb8f37346560ecee2298b08809bcc16967f` |
| `historical-d2ed-source-1/source-1.run.materialize.stderr` | 225 | `ba9860ba597629556c0c95a7ff336479276eee054d1d3d16c2fb0acc15a1cb47` |
| `historical-d2ed-source-1/source-1.consumption.json` | 8936 | `306c59eb9a7ff90f6866114e93857598ea7d7a0dd84bf8997ab7e932baca866c` |
| `historical-d2ed-source-2/source-2.run.status.json` | 9819 | `44a8ed7b4a1768974c6b1b7488d71987ba34a5c7d0fe822b6b2ecfb3a58e0ba2` |
| `historical-d2ed-source-2/source-2.run.materialize.stdout` | 94 | `cc9f12858b71c4b5cc773e482b6f1f8a1a2cdfe23f32e8a4f3803f65082bd975` |
| `historical-d2ed-source-2/source-2.run.materialize.stderr` | 123 | `61e444b3b767f225c54eadd70eda3d9157ce84e493a0f7a609d5bfe378431eb9` |
| `historical-d2ed-source-2/source-2.run.root.stdout` | 78 | `266a74c412603c7a81d76812fd84f7d5a6d0b77bb48ed249d3642d794c7ff251` |
| `historical-d2ed-source-2/source-2.run.validity.stdout` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `historical-d2ed-source-2/source-2.run.nar-stream.json` | 156 | `496b3b63914d6cbb652df3e5736629518182e8cfd10168bf489379f00941d87e` |
| `historical-d2ed-source-2/source-2.run.root-proof.json` | 1226 | `caf53275e4074c2cb5763d9c58e3a47dee569a9a852ab0e8e2052a88dc48e93c` |
| `historical-d2ed-source-2/source-2.consumption.json` | 19072 | `829bddca13304a0c9f91808b30779727a07902d52dbcfd2bd92a1fe68d267586` |

## All five final no-build gates

Gate1/2 scoped PASS was frozen from the first packet. Gate3-5 were freshly run
once as `final-762-3` after source2 availability acceptance. Commands,
expressions and comparator were byte-identical to the original candidate
packet. Accepted livepatch expression changed only its clean-source guard;
no effective identity/oracle/sidecar/provenance comparator was adapted. Baseline
and final guest fixtures are byte-exact and use distinct truthful comparators;
there is no fixture normalization or ignored graph field.

| Gate | Accepted result | Saved evaluation duration |
| --- | --- | ---: |
|1 Fresh exact762 livepatch baseline + ddd→762 comparison |PASS;8graphs/9rows, every effective identity and pin role exact historicalddd |146107ms |
|2 Exact762 six-template guest baseline |PASS;26.05 host1a679,26.11 dedicated4d32,unstablef13, unequal stable/numbered aliases and complete own lock graph |346858ms |
|3 Fresh exactcf livepatch candidate vs fresh762 + old39f |PASS;10graphs/9rows, all8 build1 graphs exact762, retained113.1-.6+48.1 exactold39f, new113.7 retained-target/unqualified |42588ms |
|4 Fresh exactcf six-template final guests |PASS;stable+26.11 exact4d32/equal aliases,unstablef13, no selected3fdd/1a679/c888 leakage, complete own graph |280632ms |
|5 Explicit baseline→final transition |PASS;only G's exact20-path retirement/retarget + embedded source revision and typed H/K graph deltas; no unexplained node/edge/follow/image/module delta |comparison after Gate4 |

Final continuation wrapper PASS0/325606ms; lead watcher~5m20s is a separate
clock. Reuse receipt binds exact original failed packet, source/lock/head/tree,
plan/comparator/guest expressions, flags/environment, launcher/spec and baseline
checkout. All449 input guards, including original388, match. Source2 status,
root proof and consumption are bound; root target is retained. No candidate,
final-guest or transition output was transferred from an intermediate head.

The eight ordinary build1 graphs are6.12.113,117,118,119,120,121,48 and6.18.49;
the ninth public row includes fresh120.1. Retained113/48 r2 graphs preserve
kernel/dev/config/source/ZFS/compiler/binutils/kpatch/producer/module/inspection/
manifest/requisite identities against exact old39f oracle. Retained48 has20
imports, digest `656651ab1bcb9558b931b04858a71772db4c06af7b70c4251a289f2ba4a4375c`,
module `lp_61248_1_656651ab1bcb`, producer `lazk...`→output `gppx...`, manifest
SHA256 `5b8e4adfc57736f0420b5779bc7ecb604e4a55762b240ef8c3f16aead3696c40`.
Exact full paths/values live in canonical/comparison JSON; oracle artifacts and
closure NAR records were not freshly realized or requalified by this comparison.

New113.7 remains configured target `configured-6-12-113-70ed6a3d5674`, producer
`/nix/store/b36ji9bf4a9dgspmq0yhhvdkzkcr3ix1-lp_612113_7_9cda798b7e9e-1.drv`
→ `/nix/store/qsavsjpr23qdwdiyf2ck0gwk5i15prhi-lp_612113_7_9cda798b7e9e-1`,
digest `9cda798b7e9e2898d06ef8c9434aae630a492c90ec6bc0f3fa29a95bd8d8e206`.
**It remains unqualified**; neither old runtime captures nor build1 producer
acceptance transfers to it.

Guest baseline selects exact1a679097240bd2402722c2ee3340320ee9b770c5 for26.05;
common26.11 selects4d32be5ef474bfdd57d7074c70e61e1f029b62af and unstable
f13cc2263db2091fb4650f8029eb334455cbde33 on both sides. Final stable equals
numbered26.11; transition maps old26.05→stable and preserves common routes.
All selected originals/locked tuples/edges/follows/release/state/image/module
semantics and complete generated locks are checked. Copied namespaced source
locks truthfully retain their distinct host/retained nodes; those nodes do not
become selected guest inputs. Shared renderer is unchanged.

Candidate source revision/sourceHead is exactcf, dirtyRevision=null, source
`/nix/store/0808zaxzmmxwzw6ql59q0prp6rygm0zf-source`, fetcher-metadata NAR
`sha256-T86TxlFZiGDQTvRGS0OCrCsk64RFkRcxjh1x70iyunc=`. No independent final
source NAR read is claimed. Whole root lock SHA256 is
`e32b2eeaa43a35fa1e0c40e22ef24fdcd3333f1d4975b34fb848a235dc102354`.
Retained input is exact39f/34p/N4rh, own nested3fdd and whole nested lock
`a3d990fd2c2ddd96c3bf5ed43b011c1654cd81844bce478a8633b7b44e42ce95`;
its original object/context-carrying outPath is preserved. Raw source-prefix
sidecars are separately bound/nonconsumed; effective paths are not normalized.

Gate packet uses offline/noIFD/jobs0/empty builders and substituters, no
substitution/fallback or lock writes. Saved samples stay above16GiB memory/5GiB
free: continuation memory56.87→56.70GB, disk125.65→123.45GB. No build/copy/
download/acquisition diagnostics occurred in continuation. No kernel/module/
image/system realization, VM, CI, runtime qualification or publication was run.
| Receipt (relative to evidence root) | Bytes | SHA256 |
| --- | ---: | --- |
| `final-762-2/final-762-2.spec.json` | 202964 | `ab6d0df1f774665143c5d81f3039c3316398c6d185f584384296ca7ebd680b20` |
| `final-762-2/final-762-2.compare.py` | 20876 | `d7a583cdefe36087635acca3f1603808ce0d82e41b65fd7d7bf821df197f928f` |
| `final-762-2/final-762-2.run.fresh.canonical.json` | 350499 | `13d18bf209d9adb960e98ea3d7f9a50522870e4ed9b1548d91f0baa96d60b24e` |
| `final-762-2/final-762-2.run.ddd-to-762-comparison.json` | 13110 | `6443b830834b0bdc43d5909cf1419a5d945c749610d41abd31369322ffc4b9f0` |
| `final-762-2/final-762-2.run.baseline-guests.canonical.json` | 40318 | `33e3e2a3a386ca5c7e1d8ab30308b55d14a1ca626923539b2722735bde8780ba` |
| `final-762-2/final-762-2.run.baseline-guest-comparison.json` | 8007 | `3be515e8441edd5ae50f125c05761f2e0bf4c26958e690a19118b0762d8efe59` |
| `final-762-3/final-762-3.spec.json` | 106598 | `4eb782cec73e139f232d5fd301581aa84c6294212fde39a0d424589acbe82047` |
| `final-762-3/final-762-3.run.reused-gates.json` | 1938 | `a65ad96dd283d98155c264507ee9c8028d549625e680cb90d8585784a0101244` |
| `final-762-3/final-762-3.run.candidate.stdout` | 247146 | `d44dc9afc88c3c3b005ec8fa533f459c335e2c1f0398ebc779576d2dd129fbd8` |
| `final-762-3/final-762-3.run.candidate.stderr` | 1080 | `31fd5faceae20f68118d7b12804be9e0a49cf671bdb036f9d4f79636f424c8e1` |
| `final-762-3/final-762-3.run.candidate.canonical.json` | 362474 | `bd97fae72ab664fede2fe968c05f0d972b8ca240f0008463aa429096343dc428` |
| `final-762-3/final-762-3.run.candidate-comparison.json` | 89649 | `9130550d04c685e09edcacf1a6a73b61d6ac5445070aa7df9338104ac6827af9` |
| `final-762-3/final-762-3.run.final-guests.stdout` | 45322 | `4531ad1086bab8b833c7e328adebec685542da86260555e53d1d875bc403d620` |
| `final-762-3/final-762-3.run.final-guests.stderr` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `final-762-3/final-762-3.run.final-guests.canonical.json` | 73410 | `a031ce63de9fa8eb529ba461fc7564fd026c7f77a38d23727f83fcdeb21b3dab` |
| `final-762-3/final-762-3.run.final-guest-comparison.json` | 7990 | `0a5fc6043b6fab2a302bc0da060832ff53a5654fc6955ae37e21fd988910dffa` |
| `final-762-3/final-762-3.run.guest-transition-comparison.json` | 23647 | `d10d958bf8c988ed25ab3923b2f40372e62a3c9c31eb809021c5b9799cbafd23` |
| `final-762-3/final-762-3.run.status.json` | 5317 | `a6b66a6d880f47c0fd5429036e7e5045b0511c1207237479d71b85baa1e7dbe5` |
| `final-762-3/final-762-3.consumption.json` | 150705 | `b0543f496f50ba97c227a5513ea9e9519dd2f276f3c9d452b80e43edff9b07aa` |

## Quick checks, scope and preserved failed evidence

All eleven moved-base commits have current normal hooks PASS in the history and
per-owner commit receipts. Correction Nix format/parse, shell syntax, JQ parse,
protected-source/diff assertions and Markdown render passed at9c; all15 current
correction blobs/modes equal9c. Focused catalogs/discovery/selector and actual
factory projections are currentcf evidence. Frozen commands, exact executables,
environment, argv and stdout/stderr are in the named specs/status records; the
declared environment is `.gems/a-refresh-20261210/declared-hook-env.sh`.

Historical f83 quick checks remain explicitly scoped:59 Nix format/parses,
42 Ruby syntax,3 shell syntax,2 Python AST, inspector/catalog static and normal
range hooks. Historical final-matrix-1 source-version and host compatibility
fixtures passed (including exact retained object/refusals and native/legacy/
functor/override/singular-plural cases). The compatibility owner's actual
tracing toplevel metadata evaluation passed; the old buildDTBs source blocker
was resolved by that distinct owner. These results have not been relabeled as
fresh cf source-version/host-fixture execution. Owner patch equivalence and
current source/focused/matrix checks are supplied for review of applicability;
no additional evaluator was authorized for packet preparation.

Historical Perf full-diff failure and wrapper failures stay failures. The
zero-fuzz patch child PASS used exact context with accepted offsets; its
wrapper FAILED only because an extra zero-offset assertion was overstrict.
Earlier missing toplevel/observer/fixture/interface failures remain in their
original receipts. Baseline worktree-add exit1 was a preparation posthook
failure; exact checkout was reconciled and normal `overcommit --sign` trust
initialization passed, not bypassed. No source recovery was hidden.
| Receipt (relative to evidence root) | Bytes | SHA256 |
| --- | ---: | --- |
| `review-correction-1/syntax-1.json` | 6647 | `e63846ea88b4de57c909b6812ce12e8776ec8b800f58660b53d05b4623839f0a` |
| `review-correction-1/static-2.json` | 2715 | `2e71379d9f37e9808f66405125bf05497cba1c21b9628c442a5a7917a6e4cab0` |
| `review-correction-1/table.html` | 120211 | `c681b6d8afe4d91d1d8840ac078cc888d290eab1a48f99a75fad645615a04b2b` |
| `final-quick-2.patch-proof.json` | 18095 | `41c06f0bd8aab4d2d40b37792c9ae5752849620b90d865593ca00d2756c8c746` |
| `final-quick-1.status.json` | 1204 | `8168420fc8a5741baff44467fd67db1833e907ca5f5a2c670276060f9823e651` |
| `final-quick-2.status.json` | 61529 | `fd130f2fc82946c19104e57ab3e558a5a492107f3c9dd492af7f055d9f5f4a5b` |
| `final-hooks-1.status.json` | 814 | `c050a2c005d71f300630b352fd259410cdc34d157f4c15948da7af9f6586170a` |
| `final-matrix-1.run.status.json` | 8815 | `3a627468017d15a68a6bbf0df9abdf9a58490caa4cf8afc6b116112426a48375` |
| `final-matrix-1.consumption.json` | 125118 | `77a93b3fbae75c913e3e91061ecfe072a78ee8c42034b769ec7c030877c25676` |
| `reconstruct-762-1/inventory-wrapper-1.failure.json` | 2266 | `736439111f735aeba61f544c4dfce72c881eb272cddb46695e5934fbacc00231` |
| `reconstruct-762-1/remaining-1.failure.json` | 411 | `0b6307c1ce5d2547c79eb6e79c15dd259fccc7dd25ae4fd62e1c85e3a638d90a` |

## Component consumers and documentation fidelity

Owning public interfaces are vpsAdminOS flake outputs (`lib.testFramework`,
`vpsadminosSystem`, livepatch context/plan and container routes), ordinary
`tests/make-test.nix` machines, generated test JSON and Ruby test-runner CLI.
Current repository consumers include generic set/fix registrations, ordinary
and kernel-specific suites, source-version/host fixtures, image producers,
discovery/capture/JQ workflow tools and direct JSON runner. Context changes
only retained source injection for ordinary vpsAdminOS systems; netlinkrb and
ruby-lxc forwarding remain equivalent and caller-last values/null win. Missing
resources stay zero defaults; TestList/Executor/scheduler and generated JSON
behavior are preserved. No schedulingCost/schema/generator/fallback expansion.
Production livepatch manager behavior is unchanged by exact test admission.

vpsAdmin and configuration repositories are external consumers of vpsAdminOS;
this package does not repin or deploy them. Current no-build evidence covers
the actual in-repository public/factory consumers above. No fresh external
suite/pin or deployed mixed-version result is claimed; reviewer should assess
public compatibility against actual consumers and retain that boundary rather
than infer external or runtime acceptance from these projections.

| Topic → intended reader | Class | Authoritative path | Fidelity / evidence / limit |
| --- | --- | --- | --- |
| Porting and outgoing-tip support → maintainers | supported upgrade/how-to | `PORTING.md` | DocsA+DocsB retained union; current-stable-only applies to main branch; identify base/generated owner, preserve/publish outgoing original tip before port changes, never recreate/reset existing history, then worktree/shell/hooks;26.05→26.11 example retained; guide grants no current publication |
| Host updates and test policy → operators/maintainers | supported upgrade/testing | `docs/os/updates.md`, `docs/os/testing.md` | Supported stateVersion/recovery restrictions and H behavior preserved; current no-build evidence is distinct from composed runtime |
| Kernel recipes/revisions → maintainers | reference/release procedure | `docs/os/kernel-updates.md` | build1 vs retainedr2 ownership, exact pin isolation and sidecar limits |
| Livepatch process and113 releases → maintainers | release procedure/target reference | `docs/os/livepatches/process.md`, `docs/os/livepatches/6.12.113.md` | Six-column table factual fidelity/render; no qualification transfer; new113.7 needs fresh capture/workflow |
| Guest routes/retirement → container users/maintainers | reference/how-to | `docs/containers/nixos.md` | Exact G20 transition and unchanged common26.11/unstable metadata; no image build/publication claim |
| Native namespace support → extension maintainers | implementation reference | `os/packages/ruby/README.md` | H contract, exact immutable patch and scoped focused specs |
| Versioned manuals → CLI users | command reference |25 V-owned paths in history | Release headers; incoming test-runner body preserved |
| Context and dual kernel interface → maintainers | implementation/test rationale | inline comments, `tests/source-version-eval.nix`, `tests/host-nixpkgs-2611-eval.nix` | No new option/resolver/guide; failure semantics stay with owning code/test |
| Individual execution/recovery → review/operator | execution record | `A-artifacts.md`, this packet and ignored receipts | Kept outside maintained product overviews; failures/limits preserved |

Existing project doc layout/README/index routes remain the public entry points;
no private session record is needed to understand supported product behavior.
Review placement, links/anchors, commands and preserved prerequisites/recovery,
including the distinction between release, stateVersion, persisted state and
kernel ABI. No supported persisted-state upgrade was retired by this work.
No new product-doc incident backfill was useful for the evidence-only handoff.
Historical `review.md`, `A-K-review.md` and `review-packet.md` retain their actual
ranges; they do not supply current complete-series approval. `A-K-review.md`
is implementer evidence rather than independent review.

## Frozen handoff proof and remaining gates

The packet preparation proof is `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-01-vpsadminos-nixpkgs-2611/vpsadminos-final/.gems/a-refresh-20261210/review-762-packet-1.proof.json`
(37378B; SHA256 `dde321cf3c0435dc2d134dc894883e5638129e8a8386a736b12111e3e8bd945e`). It contains current
read-only HEAD/tree/status/logical-index equality for both checkouts, all12
local ref guards, retained root target, exact literal patch proof and a93-entry
receipt byte/hash manifest. It binds the accepted449-input gate receipt without
rerunning or re-consuming an operation. Candidate logical index SHA256 is
`c8bdc36c05cf55bd74e2317c2e6d2faae1f7914ee58c9b2678e46d0b47124ff5`; baseline is
`e31a7ba1ffe95900c35caee854792d961972ff12a52a695a0a8b54b956061e52`. Remote values are frozen local
tracking refs, not a fresh network query. The original rejected packet is unchanged.

Lead acceptance of the final no-build package resolves the source identity and
qualification-route gate only. Before readiness/longer workflow acceptance:

- Lead accepts this packet and invokes fresh mandatory full-series review.
  Reviewer must explicitly conclude on findings, full history/repeated streams,
  diagnostics, documentation fidelity and **NO MIGRATIONS**.
- After review release, the exact-head normal flake/CI path must realize the
  livepatch-ci-tools bundle and pass `ci-tool-closure.sh` with its two required
  drv/out arguments. Preserved argument-free exit2 is usage-only, not PASS.
  No old tool bundle or query is substituted in this packet.
- Fresh combined new113.7 + retained48.1 strict inspection, capture and actual
  qualification remain required. New113.7 is unqualified; no old module/runtime
  receipt transfers. OlderBoot actual instantiation remains unobserved and
  needs its separately admitted original input/pairing.
- Three historical48 requisite NAR discrepancies at unchanged paths remain
  full-closure reproducibility limits. Exact seven producer/metadata identities
  and artifact bytes do not prove complete historical closure reproducibility.
- Source construction56d6→b5nw, historical registration59jk and restored local
  null deriver are distinct observations. Oldj26 availability failure remains
  scoped. Historical d0fc/a64 source-NAR/recovery failures are not relabeled;
  no complete historical/final source-NAR equality or fresh artifact availability
  is inferred. Source2 independently proves only its precise d2ed source.
- Composed final-head tracing Perf/runtime verification remains post-review;
  successful attr-only/tracing toplevel metadata does not prove a boot or VM.
- Realization/kernel/module/image/system build, VM/CI, push/publication,
  default integration, deployment and lifecycle/cleanup remain unauthorized.
  All relevant roots, worktrees, refs, failed receipts and recovery evidence stay.

For exact fixed-output provenance, the accepted spec distinguishes:

| Observation | Exact recorded value |
| --- | --- |
| Candidate old-v2 construction derivation | `/nix/store/56d6q87y63mckr31bpspwsnq69k3qx6z-1dfea587406b7dd79973831d1677fb2418e5e9aa.tar.gz.drv` |
| Construction output | `/nix/store/b5nw0gv1gqqlflc4mb6gd7fwa323nxi8-1dfea587406b7dd79973831d1677fb2418e5e9aa.tar.gz` |
| Historical cache valid-path-info deriver | `/nix/store/59jk2f93l99h59c0j4k9ywg6qn376jfv-1dfea587406b7dd79973831d1677fb2418e5e9aa.tar.gz.drv` |
| Restored local deriver observation | `null` |

The three pre-existing, uncopied historical48 requisite discrepancies concern
`g8ryk8...linux-6.12.48-dev`, `hrdf7...zfs-builtin-6.12.48` and
`jfzbkr...linux-6.12.48`. Recorded NAR sizes include112711848→112711840 for
ZFS and105680360→105687536 for the kernel. These remain raw historical
differences; no cause, corruption, rebuild, GC or nondeterminism is inferred.
The canonical matrix's spec retains the full artifact/requisite oracle and
separate provenance values. Earlier log statements requesting59jk construction
are historical dispositions superseded by this accepted construction boundary;
they do not authorize replacing56d6 or normalizing the three observations.

Any new source correction returns through lead and the owning logical commit,
with affected focused checks and final comparisons/review reconsidered. No
source/index/ref mutation or reviewer invocation accompanies this packet.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
