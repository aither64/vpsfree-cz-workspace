# Version variants and exact force semantics

## Scope and conclusion

This is bounded source analysis for one proposed logical target: native Linux
`6.12.113`, target release `6.12.113.5`, registered variant `b`, carrying the
payloads currently published as ordinals `.2` through `.5` while explicitly
omitting ordinal `.1` and its `nfs-sysfs-client-lifetime` fix. It authorizes no
build, load, force, deployment, schema change, or source change.

The minimum safe design is one predeclared, immutable variant plan with four
newly built and qualified stages. The existing `.2` through `.5` source patch
sets, fix descriptors, and qualification oracles are reusable inputs. Their
published `.ko` artifacts are not reusable because module names, manifests,
callbacks, predecessor state, published/rollback releases, and digests bind
them to the canonical `.1 -> .2 -> .3 -> .4 -> .5` lineage.

Variant `b` must be a first-class identity dimension, separate from the
canonical target release and from the stage number. Runtime-selected arbitrary
skip sets are not safe. Register only reviewed combinations and prebuild every
module in the selected lineage. Preserve the `.3`-before-`.4` full-convergence
boundary because `.4` declares both `.3` fixes as semantic prerequisites.

Forcing `.1` is rejected. It is a global override of the current transition,
not an exemption for the two stuck tasks. It can make the kernel and current
manager report an ordinary completed `.1` even though the old `nfs_free_server`
frames were never proved safe. If those tasks never run again, their old frames
remain quiescent; if either task resumes, it continues the already-entered native
function after bookkeeping has declared the transition complete. Later disjoint
patches can then load mechanically, but Linux explicitly warns that force may
make future livepatches harmful and directs the operator to reboot and apply no
more patches. Current manager, vpsAdmin, and advisory evidence cannot record
this loss of proof.

## Why the current catalog cannot express `6.12.113.5` variant `b`

Authority: vpsAdminOS
`7019f933390d65284f5a1b0fc4ce51a35de6f55f`.

- `os/livepatches/lib.nix:54-88` parses a release solely as numeric
  `kernel.version.ordinal`. A suffix such as `6.12.113.5b` makes the final
  component nonnumeric and fails normalization.
- `os/livepatches/lib.nix:657-716` discovers only numeric kernel-version and
  positive-integer ordinal directories. A `5b` directory is rejected.
- `os/livepatches/lib.nix:749-819` derives the published release, rollback
  release, callback symbols, state value, and generated framework header from
  that one ordinal.
- `os/livepatches/lib.nix:899-1026,1193-1219` resolves one predecessor chain,
  rejects branches, requires ordinal 1 to be the root, and requires every later
  ordinal to immediately follow its numeric predecessor.
- `os/modules/services/livepatches/default.nix:75-128` asserts that the
  normalized list is the exact contiguous ordinal sequence. Its manager
  configuration at `:485-563` likewise emits one numbered list.
- `os/modules/services/livepatches/live_patches.py:180-240` accepts only manager
  schema 1, requires list position to equal the ordinal, and requires each
  rollback release to equal the previous list member's published release.
  `:1718-1755,1933-1974` recognizes only an active prefix and admits only the
  next member.

There are already values called `variants`, but they have a different contract.
`os/livepatches/lib.nix:1297-1485` defines retained-artifact equivalence for one
canonical batch. The retained manifest may differ only in the declared builder
identity, and the sole supported equivalence scope is an exact release-1
filter-object builder change. The manager's `Batch` at
`os/modules/services/livepatches/live_patches.py:936-1027` chooses at most one
such artifact for the same ordinal, release, function closure, and manifest.
It cannot describe a different fix set or an omitted predecessor.

## Minimum variant shape

Keep the canonical `.1` through `.5` catalog and artifacts immutable. Add a
sibling registry for complete variant plans. The exact field and directory
names are implementation choices; the following identity is required:

- native kernel release and exact kernel build/target identity;
- logical target release `6.12.113.5` and opaque registered variant ID `b`;
- track/lineage ID and immutable coverage/plan digest;
- ordered selected source ordinals `[2, 3, 4, 5]` and omitted ordinals `[1]`;
- per-stage track index, source ordinal, exact predecessor, module name and byte
  digest, input/manifest digest, function closure, and included fix IDs;
- plan-level omitted fix IDs with reasons, including
  `nfs-sysfs-client-lifetime` and the fact that its prevention is absent; and
- exact published and rollback labels for each stage.

Internally, manage this plan as four contiguous track stages while retaining
the source ordinal on every stage. Do not overload one integer with both
meanings. The existing prefix load/unload algorithm can then remain conceptually
unchanged: stage 1 carries canonical payload `.2`, stage 2 carries `.3`, stage 3
carries `.4`, and stage 4 carries `.5`. Operator and evidence output must show
both `stage 1/4` and `source ordinal .2` rather than relabeling `.2` as ordinal
`.1`.

The release-level framework must accept explicit track labels and predecessor
labels rather than constructing `base + ordinal`. The current framework in
`os/livepatches/framework/release-level.patch:30-77,98-110,129-168` embeds the
canonical predecessor ordinal, checks the previous KLP state plus exact uname,
and publishes the canonical release on convergence. A variant-aware generated
header/callback must bind the track/variant, stage, predecessor, and exact
labels. Cross-track coexistence remains rejected.

The manager configuration needs a new schema that identifies one selected
plan, its coverage digest, and its contiguous stages. `status` and operation
receipts must carry the plan identity and both stage/source ordinals. The
manager must still reject unknown modules, gaps inside the selected plan,
mixed tracks, wrong digests, `replace=1`, and a next stage whose exact
predecessor is not the stable active tip.

## Artifact reuse and qualification cost

The canonical source inputs for `.2` through `.5` can be referenced rather than
copied:

- `os/livepatches/batches/6.12.113/{2,3,4,5}/series.nix`, `patches/`, and
  `fixes/` define the payloads and fix IDs;
- their `qualification/` trees define the existing payload-specific oracles;
  and
- the expected function/import/relocation closures in each `default.nix` remain
  useful expected inputs.

The built modules cannot be reused.
`os/packages/livepatch-module/default.nix:29-84,222-299` packages the generated
framework header and release-level patch
into the same build as the payload, derives the module name from the normalized
batch, and validates callbacks, functions, states, module identity, and
manifest together. Changing the root/predecessor or published label therefore
changes the module, manifest, and digest even when the payload patch files are
byte-identical.

An apparent shim that impersonates canonical `.1` merely to reuse `.2` is not
acceptable. Canonical `.2` requires both predecessor state 1 and uname
`6.12.113.1`; satisfying that guard would make old consumers infer the NFS fix
which is deliberately absent. Publishing canonical `.2` after a selective root
has the same false-coverage problem. Honest labels require rebuilding `.2`, and
then the exact predecessor labels require rebuilding `.3`, `.4`, and `.5`.

The `.3` and `.4` boundary is substantive, not bookkeeping. At this revision,
`os/livepatches/batches/6.12.113/4/fixes/tcp-reqsk-lookup-refcount-lifetime.nix:14-17`
names both fixes from `.3` as
prerequisites. Fully converge the variant's `.3` payload before admitting its
`.4` payload, and reverse `.4` before `.3`.

Arbitrary runtime skip sets turn a reviewed plan into an unreviewed build and
qualification matrix. With `N` independently optional groups there are up to
`2^N` coverage combinations, before ordering and dependency constraints; each
selected stage also needs lineage-specific callbacks, identities, manifests,
forward/reverse checks, and mixed-state recovery evidence. Dependencies reduce
the set of valid combinations but do not make an arbitrary subset safe.
Therefore expose a registry of qualified variants, not a skip-ordinal option.
This proposal adds exactly one combination and four new modules.

## Version parsing, vpsAdmin, and advisory evidence

The structured identity must be authoritative. Suggested human display is:

`6.12.113.5 (variant b; includes .2-.5; omits .1)`

Do not use `6.12.113.5b`, `6.12.113.5-b`, or `6.12.113.5+b` as the reported
release. At security-advisories
`5edb29b36cde83750663d6810120209932f192be`,
`lib/security_advisories/evaluator.rb:706-774` selects `reported_release` before
`booted_release` and its regex is anchored only at the start. All three labels
can therefore be parsed as canonical `6.12.113.5`, silently discarding the
variant suffix.

Use a nonnumeric-leading exact uname label so old evaluators fail closed, for
example final stage `lp-6.12.113-t5-vb-s4` and corresponding `s1` through `s3`
stage labels. This syntax already fits the current manager's allowed release
character set. The user-facing target remains the structured tuple
`target=6.12.113.5, variant=b`; no consumer should recover it by parsing uname.

Current vpsAdmin at `ddfc1510b31c5023205f36deb52b47813c86d28a` cannot preserve
that tuple:

- `libnodectld/lib/nodectld/system_probes/security_evidence.rb:403-519` reports
  only module ID, kernel version, scalar patch version, patch rows, and
  loaded/enabled/transition state. It accepts plural monitor schema 2 and has no
  plan, variant, omission, digest, `replace`, or force provenance.
- `api/lib/vpsadmin/api/kernel_evidence/payload_parser.rb:211-230` validates the
  same scalar livepatch shape; `report.rb:135-153` normalizes only those fields.
- `api/lib/vpsadmin/api/resources/node_kernel_livepatch.rb:5-14` and
  `node_kernel_livepatch_patch.rb:5-9` expose module state and carried patch
  name/version rows, with no snapshot-level omission identity.

The smallest honest additive contract records the plan target/variant and
coverage digest on the boot-scoped evidence snapshot, the configured selected
and omitted source ordinals, each omitted fix ID and reason, and each observed
module's byte digest, stage/source ordinal, included fix IDs, `replace`, and
activation state. Existing patch rows may remain legacy evidence; omissions
need a snapshot-level relation because no loaded module owns them. Field names
and schema numbering remain implementation choices.

Security-advisories currently matches an accepted livepatch using the exact
module ID, patch version, kernel version, kernel source revision, and vpsAdminOS
revision (`lib/security_advisories/advisory.rb:376-390` and
`evaluator.rb:1089-1154`). Its collector exports the same scalar shape
(`evidence_collector.rb:503-527`). Add a structured path that matches the exact
boot/track/variant/coverage digest and evaluates required fix IDs against the
union from stable, enabled, non-transitioning, exact-digest modules. Evaluate
native kernel version rules from `booted_release`; treat the nonnative uname as
display/predecessor evidence. Keep the existing accepted-livepatch tuple only
for canonical legacy reports.

## Exact behavior of forcing `.1`

Authority: Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa`.

1. `kernel/livepatch/core.c:423-449` accepts a force write only for the one
   current transition patch. Linux permits only one livepatch transition at a
   time.
2. `kernel/livepatch/transition.c:719-751` iterates every process thread and
   every idle task and calls `klp_update_patch_state()`. It is global to the
   transition, not scoped to a PID, stack frame, object, or replacement
   function.
3. `kernel/livepatch/transition.c:177-207` says a non-current task must be
   inactive before its patch state is changed; force intentionally bypasses
   that condition. It clears `TIF_PATCH_PENDING` and assigns the global target
   state without establishing that the task left an affected frame.
4. The next completion pass observes every task at the target, clears the
   transition bookkeeping, resets task patch states to idle, and runs the
   post-patch callback (`transition.c:443-523` and `:110-156`). For `.1`, the
   callback in `os/livepatches/framework/release-level.patch:146-156` publishes
   `6.12.113.1` and predecessor state 1.

If the cited tasks never resume, no instruction in their old native
`nfs_free_server`/`kernfs` frames executes after force. Native kernel text is not
freed, so merely leaving those frames quiescent does not create a module-text
use-after-free. That narrow statement does not prove they will remain
quiescent, repair their NFS/RPC/client state, or make the boot healthy.

If a task resumes, force has not rewritten its instruction pointer or stack. It
continues the old function from the point at which it slept, while the
livepatch core now treats the transition as complete. The `.1` ordering fix
cannot retroactively restart that teardown or restore state already released;
the old failure path can continue. Future calls enter the currently redirected
code, producing exactly the mixed old-frame/new-global-state condition that the
normal consistency check was meant to prevent.

After mechanical completion, canonical `.2` sees the expected uname and KLP
predecessor state. The manager sees `.1` as `enabled=1, transition=0, replace=0`
with expected function coverage and can publish its applied marker; it has no
force field. Because `.2` through `.5` replace functions disjoint from the
cited NFS frames, their own stack checks may also converge. This establishes
mechanical possibility only. `Documentation/livepatch/livepatch.rst:154-171`
warns that force can harm future livepatch applications and says to plan a
reboot and apply no more patches.

One source nuance matters: a forward force of this additive, `replace=0` `.1`
does not set `.1`'s `patch->forced` flag; `transition.c:743-750` sets that flag
when forcing an unpatch or when a replace transition strands older patches.
Thus a later ordinary reverse transition may still mechanically release `.1`
if it safely converges. Forcing the reverse `.1` transition would mark it forced
and retain its module reference. Neither nuance restores the invalidated
forward-transition proof or makes later patching supported.

Tracking after any force must be boot-scoped and persistent until reboot. At a
minimum record the transition/module identity, direction, time/receipt source,
and a stable `forced transition` health reason; mark the boot degraded and
ineligible for additional livepatch activation. Do not claim the `.1` NFS fix
as effective for that boot merely because uname, sysfs, and the manager prefix
say `.1`. Later disjoint module state may be reported factually, but it does not
make the boot healthy or the force-supported activation policy valid.

## Recommendation

Implement one registered variant plan only if follow-up implementation is
authorized: target `6.12.113.5`, variant `b`, four new native-rooted stages
carrying source ordinals `.2-.5`, explicit omission of `.1` and its fix ID, and
new structured vpsAdmin/advisory evidence. Qualify every forward and reverse
stage on the exact native build. Do not expose an arbitrary skip set, do not
reuse the canonical `.ko` files, do not publish a canonical-looking numeric
uname, and do not force `.1` on the affected boots.

All evidence here is static source inspection. No build or runtime operation
was performed. Exact field names, directory layout, and schema version numbers
remain implementation choices.
