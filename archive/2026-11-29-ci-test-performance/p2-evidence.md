# P2 mock browser and real protocol evidence

Owner: implementer2. Initial base `8df386afd5c32d8c03589fa4bd60f77509780a90`;
P2 commit/shared HEAD `5abf58b988589eb24477fbc61f5bf8e8cd2277ab`, parent
`ca1d37e1419451582e1df80afe489d1dcf5789b0`.
P2 source/quick packet is committed; exclusive index/commit window released.
No production
code/API declaration/schema or migration change, no deployment or integration.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-29-ci-test-performance/>

## Runner access and ordinary recovery boundary (0369, 2026-12-02)

READ/access assessment complete; no HTTP probe or runtime ran. After accepted
0368 closure, current session/capacity/fresh roster42 and saved settings were
confirmed. Exact failed runner is ID4793,
`gh-runner2.int.vpsadminos.org`, group `vpsadminos runners`, labels[self-hosted],
for job143521013101/run46898410424attempt1 at653edcb6,14:49:25–15:57:02UTC.

Immediately relevant host mapping exists in
`vpsadminos-org-configuration` at
`c1d70e170ec10a5e53f46163f1dec2cbeaaecd5d`:
`cluster/org.vpsadminos/int.gh-runner2/module.nix` names that host and primary
address172.16.4.22; adjacent `config.nix` sets the exact GitHub runner name.
`configs/gh-runner/README.md` documents job cleanup and `/ci` state, not an
authenticated remote command interface. Reviewed workspace access guidance
provides no exact runner access route; `/home/aither/.ssh/config` is absent.
No established remote username, authentication or bastion interface was found.
The host mapping alone does not justify guessing root, a key, socket or proxy.
This concrete access boundary was reported promptly; dependent access/probes
stopped. No other-host result substitutes for this runner.

Thus neither failed mirror nor security-mirror control was contacted in0369;
there are no present-time runner-host status/exit/elapsed observations. The0368
transport findings remain historical guest evidence, not current host
reachability or proof of a transient cause. No guest/cluster/helper/workflow
was created to work around access.

Ordinary recovery syntax was derived from the exact pinned
vpsAdminOS6bdf458fd9105379860234ff33d352e55844f08f CLI source, without listing,
evaluating or rehearsing tests: `cli/command.rb` selects `args[0]` and
`test_script.rb:40` uses `File.fnmatch?` with `File::FNM_EXTGLOB`. One quoted
brace pattern therefore selects all four failed KVM scripts together, in one
existing invocation from the fixed canonical653edcb6 checkout:

```sh
./test-runner.sh test --fresh --jobs auto 'kb/kvm#{libvirt,networking,nfs-locking,storage}'
```

This is **UNRUN**. It excludes the passing platform-defaults script and other
seven accepted scripts; their original eight-pass evidence remains scoped and
unmodified. It is not a new hosted qualification result or imported aggregate.
This replaces0368's historical proposed new-guest/single-libvirt sequence; no
serial probe→one-script→remaining-scripts campaign is proposed.

For green qualification in the existing GitHub workflow, the failed-job retry
must repeat all twelve scripts: `page-runtime.yml` has no dispatch inputs,
one job and an unfiltered `./test-runner.sh test --state-dir ... --fresh --jobs auto`.
Its existing interface does not import a local four-script result. Ordinary
hosted recovery command, also **UNRUN** and lead-owned:

```sh
gh run rerun 46898410424 --failed --repo vpsfreecz/vpsfree-kb-contracts
```

No retry, dispatch, cancellation, source/pin/expectation edit, workflow or
framework change, guest probe, package operation, screenshot or expensive
verification occurred. Hosted vpsAdminfull46893630151 was not polled or
controlled.0368 raw private evidence remains retained. All own reads/messages/
prose/tool effects joined; read/prose windows and capacity released. Lead owns
the recovery choice and any next allocation; no automatic continuation.

## Failed canonical managed runtime diagnosis (0368, 2026-12-02)

READ diagnosis only. Exact [run46898410424/attempt1](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/46898410424)
and [job143521013101](https://github.com/vpsfreecz/vpsfree-kb-contracts/actions/runs/46898410424/job/143521013101)
failed at canonical commit `653edcb62ad44afa664e7cade1ae3f4545748515`,
base `cd939375d64870264f2a934125001326699771e7`. API identity confirms
workflow336079991, push event and that exact head. Runtime-ci0092's terminal
event `b6730ea3f73efe76e0f62e3bb943846b` remains a failed outcome.
Steps6/Run tests and8/Evaluate test results failed; upload and cleanup succeeded.
The evaluator at pinned OS6bdf458f rejects the native unexpected-failure count;
its failure is consistent with the original KVM result, not a separate cause.

First enumerated available artifacts: exactly one unexpired
`kb-test-logs-46898410424`, ID15626164641,839417bytes, created15:56:54UTC,
bound by its API record to this run/head. Downloaded only that bundle. ZIP
SHA256 `ba373079f7bdb015ccb5ef04ad4bbe37cd49fa086ad2e977f9a1aee2823e1d7b`.
Raw evidence is retained under the verified ignored/untracked canonical
worktree `tmp/p2-0368/` (directory0700/files0600); no raw credentials or
request dumps are copied here. Selected native summary `native-test.log` is
8592bytes/SHA256
`654450422b53961ec58729d6492c8c247a40e3ff4b3f575257e6fa32ff907f9e`.

| Actual script outcome | Cases |
| --- | --- |
| PASS8 | All five `kb/firewall` scripts; `kb/gre#tunnel`; `kb/guix#reconfigure`; `kb/kvm#platform-defaults` |
| FAIL4 | `kb/kvm#networking`, `kb/kvm#storage`, `kb/kvm#libvirt`, `kb/kvm#nfs-locking` |
| Not run0 scripts | All twelve selected scripts reached terminal results. Networking/storage/NFS example bodies remain unreached after setup failure. |

Three test parents succeeded, KVM parent unexpectedly failed. Both
platform-defaults examples passed, including KVM/TUN feature flags and device
access. Libvirt's two examples failed: installation exits100; the following
`virsh ... domcapabilities` exits127 (`virsh: command not found`) after that
installation failure. These are native failures, not skipped or qualified cases.

The shared proximate cause is APT transport to `ftp.cz.debian.org:80`:
IPv4 `78.128.211.127` times out and IPv6
`2001:718:1:1f:50:56ff:feee:127` reports connect101/network unreachable.
The same native intervals show successful downloads from
`security.debian.org/debian-security` for trixie-security, so total DNS or
Internet loss is not established. Networking/storage/libvirt fail their
`install_libvirt` fixture; NFS fails its package installation through
`container_apt_get`. Existing retry handling exhausted; no package, assertion,
mirror or retry repair was made. Relevant native line boundaries are40527–40534,
41212,41333–41336,44074–44083,46798–46801 and46823–46826. Private selected
intervals5485bytes/SHA256
`3bf13b9bf970d8c65117cae9cb6ca6a64e2ca9e77c50fa77137b7506593b20e0`.

Immediately owning source is byte-exact between canonical base and head:
`tests/suite/kb/kvm.nix` (SHA25625f83d66…),
`tests/fixtures/kvm/install-libvirt.sh` (1e34d628…), runner extension
`tests/runner/extensions/vpsadmin_services.rb` (5f4b4f97…), `test-runner.sh`
and the managed runtime workflow. The fixture runs ordinary `apt-get update`
and installation before `virsh`; KVM source lines96,933,955,1038 and1673–1680
identify these setup boundaries. All lock nodes/edges except the vpsAdmin
revision metadata remain exact; vpsAdmin is `b0f677f4…`, OS is
`6bdf458fd9105379860234ff33d352e55844f08f`. Native runner/source paths include
`/nix/store/z98vlwd6pwfhsfa408mvb4qifr1h422i-test-runner` and evaluated test
`/nix/store/9wj5jf9z7hzkavg1sj8j7m92nr5dz4a9-os-test-kb-kvm.json`.

This establishes an external-mirror transport failure in inherited bootstrap
at the new product pin, not a wrong-pin or advisory contract assertion. It does
not distinguish mirror outage from route/policy affecting that destination,
prove predecessor runtime success, or exclude every indirect product-input
effect on guest networking. The dynamic `Debian (latest)` image and ultimate
network cause are not fully identified by the uploaded log/txt inventory.
No source correction is supported yet; do not change the five pins, fixture,
fingerprints, timeouts, assertions or package expectations on this evidence.

Historical next-package proposal, superseded by0369 above: bounded runner/guest mirror-egress diagnosis,
preserving the working security-mirror control. Existing native transport
errors already explain this failure without a test replay. If an allocated
fresh diagnostic guest is necessary (the hosted state was cleaned), one
package-download probe using its actual VPS ID can separate present mirror
reachability from libvirt behavior. Proposed commands remain **UNRUN**:

```sh
osctl ct exec "$VPS_ID" env LC_ALL=C apt-get -o Acquire::http::Timeout=15 -o Acquire::Retries=0 download libvirt-clients
```

Plan15–45seconds for that command, excluding separately authorized guest
preparation; stop on its first transport/input error without mirror override,
forced address family, added retries or package installation. Success proves
only present download reachability. Once a concrete environment correction or
transient resolution is established, the smallest ordinary verification is
`./test-runner.sh test --fresh 'kb/kvm#libvirt'` at this fixed canonical head,
under a fresh monitor. Budget roughly8–15minutes cached, not a guarantee;
stop correction decisions at the first new boundary. Original libvirt runtime
was461.6seconds and the failed KVM parent3320.25seconds. Other failed KVM
guarantees remain unqualified until their separately selected verification;
eight passing scripts retain only their actual scope. No whole-job retry now.

Local strict0090 and canonical hostedCheck46898410372 retain static/synthetic
scope; they do not prove managed runtime. vpsAdmin local19 remains separate;
hostedfull46893630151 was not inspected or polled. No source edit, runtime,
Nix/check invocation, retry/dispatch/cancel, screenshots, service, wiki,
deployment, lifecycle or cleanup occurred. Current/capacity/fresh roster42 and
settings were confirmed; all reads/downloads/parsing/messages/prose joined and
read/prose windows/capacity released. Lead owns acceptance and any next package.

## Canonical final-pin commit (0367, 2026-12-02)

**Committed locally; canonical feature publication remains lead-owned.**
Accepted0366 is closed. Current session, fresh roster42 and retained settings
were confirmed at preparation and same-package finalization. Lead supplied
successful push40930 and exact SSH remote
proof57470 for published vpsAdmin
`b0f677f4e858bd26d80522b1ec9c23956b2b53f8`; the earlier push30043 signature
failure remains historical. Hosted full46893630151/attempt1 is independent.

Fresh canonical fetch41610 exited0. No branch, worktree or registration existed
for this session; installed `dev-session worktree add`9056 exited0 and created
the registered branch `2026-11-29-ci-test-performance` at
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsfree-kb-contracts`.
Exact fresh remote-default base:
`cd939375d64870264f2a934125001326699771e7`. Its AGENTS and complete updated
workflow were read; it pins original vpsAdmin `8df386af…`, superseding the older
local-master observation in0366. Peers and their refs were preserved.

Only five allocated pin files changed. Four literal substitutions inverse
exactly to the base; `nix flake update vpsadmin`20271 exited0 and changed only
`nodes.vpsadmin.locked.{lastModified,narHash,rev}` and `original.rev`.
All other lock nodes/edges remain exact. Final NAR hash is
`sha256-7Ud6wHVaxh+Lxt6DZuV/6SUyf4QoTnM5xKTqzwpllOs=`.

| Candidate file | SHA256 |
| --- | --- |
| flake.nix | ea0d01e433c051bd5e56bbfdb96bafb1dac7c80582989ac765843b41d08306ed |
| flake.lock | 44e7fa40855f9441fee0757c21cad39c5ffec77e8ecf1f83cff2a79db6d3e976 |
| captures.json | 6aaacfcbc16ced10e2071875b7a16b4224821e42774cef3fbe8f4675d391dd14 |
| contract/navigation.yml | ff9a4530b05c2b879f97b21c72549cb82c5ed7f88ed6d846786f303a399a8bbd |
| contract/pages.yml | d447c826aa74af95b824ffa970731d9f748d88e7dd11946d83f3da2df64956b6 |

Complete ordinary diff: 2514 bytes, SHA256
`6edb3098a27be97527aa8eda6fc1265e55a13ee23bb212d9d80ef39aac5926a4`.
Quick native Nix parse, diff whitespace and supplied-file pin/scope/lock
assertions exited0. Index remains empty; no declared hook framework or active
repository hook was present, and no hook was bypassed. Early unsupported
worktree help/list probes and a missing optional Python YAML import were
nonmutating preparation errors; installed top-level help and standard-library
metadata reads resolved them without candidate or runtime changes.

Lead accepted actual0090 as
`a35e0090-acce-46c1-8a4c-a89067410090`: source30681 exited0, event
`29b6468a2eb1280d5e62a9be0c73bdc0` was delivered at13:57:49UTC, reporting
exec completed, task_complete (transcript134) closed at13:57:57.595 and runtime terminated
at13:58:00.091. Reported command elapsed about402seconds is not a speedup
measurement. The declared command was:

```sh
nix develop -c bin/check
```

The watcher outer exec omitted explicit `login:false`; its inner pinned Bash
used `--noprofile --norc` and the declared Nix shell ran. This preserves the
actual invocation distinction from the preparation brief. Full log:
`kb-contract-check-0090.log`,22218bytes/SHA256
`2726e489086ceedf9b3c4fdddb487b03b4cda3994b8b7b24015a3c7087d14325`.
The log reports valid documentation47controls/38paths/35captureconcepts/
3semanticselectors; annotations98bindings/9exceptions; pages4/8variants/
12tests/21samples; managed pages valid. Four Ruby groups report8runs50assertions,
10/22,38/112 and4/10, all zero failures/errors/skips. Final inventory is
60concepts/120variants/66CSrefs/61ENrefs/120PNGs. No drift was reported.
Its synthetic capture/lease tests are not fresh real screenshots or cluster
proof. No check replay occurred during finalization.

Finalization re-read the actual log and current metadata. The47controls are
the tested fresh-base observation;0366's45 belonged to older local master.
The additional existing IDs are `vps.incidents.menu` and
`vps.incident-reports.menu`, with none removed. No current control/path/page or
capture binds the advisory form. The four managed CS/EN pairs remain as listed
in0366; no reported drift requires page/media edits. This is not advisory visual
coverage and no fixed-count rule was introduced.

All five tested file hashes and the full diff above were unchanged before
staging only those paths. Normal `nix develop -c git commit -F`64487 exited0
using `/tmp/0367-kb-pin-commit.jBUzLk`; no hook framework/active hook was declared,
invented or bypassed. One coherent mechanical commit:
`653edcb62ad44afa664e7cade1ae3f4545748515`, tree
`17cf18c539bafead9d33ac390a39a110ade56fae`, parent/base
`cd939375d64870264f2a934125001326699771e7`. Committed diff remains2514bytes/
`6edb3098a27be97527aa8eda6fc1265e55a13ee23bb212d9d80ef39aac5926a4`,
five files,+8/-8. Source/index clean. No migrations, obsolete intermediary pin
stream, feature push or default integration.

No fingerprint, label, page, screenshot, scenario, policy, schema or runtime
change. Retain0366's explicit absent advisory mapping; local19 browser evidence
is separate from canonical KB acceptance. Review every actual reported CS/EN
page/concept, without blind fingerprint acceptance or a capture campaign.
Technical/source and prose windows and capacity are released;0367 finalization
is complete with all own cells, children, messages and prose effects joined.
No production, staging, cluster, deployment, lifecycle or cleanup action or
automatic successor. Hosted full46893630151 remains separately observed; lead
owns canonical feature publication and eventual joint readiness.

## Final-product KB impact preparation (0366, 2026-12-02)

READ/preparation only; all proposed commands below are **UNRUN**. Capacity,
session identity and roster42 were confirmed; retained implementer2 settings are
Sol/xhigh/implementation/workspace_write/full_access. Lead accepts current local19
at `b0f677f4e858bd26d80522b1ec9c23956b2b53f8`, tree
`7f5dc6b67331139d50cffc7cbc81deb25245c82b`; full-CI qualification remains false.
Owner1/0365 confirms publication/dispatch preparation only: the feature remote
still names `9eaa09f0df4693372b407f6ba176e10af8aea650`. Final KB execution is
held until lead supplies actual committed-and-pushed revision/ref proof.

Canonical owner is `vpsfreecz/vpsfree-kb-contracts`, SSH origin
`git@github.com:vpsfreecz/vpsfree-kb-contracts.git`. Both supplied bare paths
refer to this renamed repository. Its observed local master is
`873758fd6aec0c03f50a94600e0ceab97946f255`; this is not a fresh remote-base claim.
There is no same-session contract worktree. A later allocated pin package needs
its own branch `2026-11-29-ci-test-performance` and worktree
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsfree-kb-contracts`,
registered normally from a freshly fetched canonical base, preserving peers.

Read canonical `AGENTS.md`, `README.md`, full
`docs/webui-change-workflow.md`, `flake.nix`, `bin/check`, capture arguments and
the existing navigation/page/capture registries at that contract revision.
Workspace projects/Git/verification/KB procedures and vpsAdmin
`AGENTS.md`/localization also apply. The actual fixed product diff changes only
the advisory editable row's hover class and seventeen lines of its existing
browser regression (retained patch-id `83ab94c0bd12b3f77094151877d7ed346239ccc0`).
Intent, labels, routes, translations, layout and normal highlight remain the
same; conditional date requirements now survive hover. Design0236 already
requires the final pin/contract assessment and rejects a blanket capture campaign.

Supported inventory dispositions, not a fresh contract result:

| Scope | Czech/English disposition |
| --- | --- |
| Advisory node-status form | No registered advisory control, navigation path, page binding or capture scenario/checkpoint. Coverage gap; no page ID or capture command can truthfully be invented. |
| Managed firewall, KVM, Guix, GRE pairs | `navody:server:firewall` / `manuals:server:firewall`; `navody:vps:kvm` / `manuals:vps:kvm`; `navody:distribuce:guix` / `manuals:distributions:guix`; `navody:server:gre` / `manuals:server:gre`. None binds the changed advisory form; no edits proposed. |
| Existing sixty capture concepts, both languages | None captures the advisory form. No regeneration selected by this row-local patch; review any additional concepts/pages actually reported by the final pinned contract. |

The observed contract pins vpsAdmin
`b4ef8535a629ee8c9cd753afecdb05e0895d0eea`. The smallest next package is one
literal final-revision pin stream in five files: `flake.nix`, generated
`flake.lock`, `captures.json` (`vpsadmin_commit`), `contract/navigation.yml`
(`vpsadmin_revision`) and `contract/pages.yml` (`revisions.vpsadmin`). After
actual publication, set the exact full revision in those declared fields and
regenerate the lock through the existing command. From the new contract worktree,
with nonlogin execution, the exact existing commands are:

```sh
nix flake update vpsadmin
nix develop -c bin/check
```

The second command is the canonical contract/check, including pinned source
landmarks, bilingual page/capture bindings and existing static validation; it
does not launch a capture cluster. Plan roughly 1–5 minutes with cached inputs,
an estimate rather than a measurement. Reassess at five minutes; preserve and
report the first pin, input or contract gap without blind fingerprint acceptance,
retry or campaign. Use the installed monitor skill for this uncertain-duration
future operation; unexpected kernel compilation follows the normal stop rule.
No vpsAdmin test replay is needed. Commit with ordinary hooks; independent review
of substantive contract changes precedes long captures/runtime, without reopening
the accepted vpsAdmin branch review. A pin-only mechanical change retains the
review skill's mechanical-content rule and complete-history obligations.

If the actual report selects an existing screenshot concept, a separately
allocated capture package uses its exact manifest scenario/checkpoint and a
dedicated repository-owned bridge cluster. Existing capture syntax is:

```sh
nix develop -c bin/capture --cluster 2026-11-29-ci-test-performance-kb --language cs --scenario "$KB_SCENARIO" --checkpoint "$KB_CHECKPOINT"
nix develop -c bin/capture --cluster 2026-11-29-ci-test-performance-kb --language en --scenario "$KB_SCENARIO" --checkpoint "$KB_CHECKPOINT"
nix develop -c bin/validate --update
nix develop -c bin/check
```

`KB_SCENARIO`/`KB_CHECKPOINT` must be actual reported manifest values; there is
currently no advisory value. No cluster or capture is allocated here. Its cost
cannot be bounded honestly before a real concept and cached cluster are selected;
report that dependency rather than schedule all sixty concepts. Adding advisory
coverage would need a separate bounded design decision, not a fabricated mapping.

No production-page change is currently supported. If real drift requires one,
the established workspace `kb-contract-fetch`, `kb-contract-build` and
`kb-contract-manifest` workflow prepares complete bilingual candidates; managed
pages require the committed contract revision and explicit full pre-change base.
Staging ownership and exact production approval remain separate later gates.
No wiki read/write, staging claim, worktree/pin edit, commit, push, dispatch,
check, capture or runtime occurred here. Old0281/scoped HTTP evidence does not
qualify this canonical KB assessment. All reads and peer delivery joined; read
and prose windows/capacity released, with no automatic successor.

## Accepted canonical authoring successor (0354, 2026-12-02)

Lead accepted 0354 as runnable **UNRUN**, identity
`a35e0354-acce-46c1-8a4c-a89067410354`. The sealed packet is
`R/.gems/p2-0354`, where R is this session's vpsAdmin worktree. It binds accepted
0353-r1 HEAD `b0f677f4e858bd26d80522b1ec9c23956b2b53f8` and tree
`7f5dc6b67331139d50cffc7cbc81deb25245c82b`. Eight literal substitutions inverse
to the complete accepted 0343 script; all thirteen helpers remain byte-identical.
Declared Bash syntax, eight embedded Python AST checks and eleven supplied
metadata rejection controls passed. No recipe, source guard or runtime ran.

The full current protected dictionary comes from the accepted source contract
(3388 entries observed); the technical record's inherited 3197-entry dictionary
retains historical scope. Complete aliases, refs, helper maps and eighteen
consumer obligations remain intact. Historical consumer source boundaries are
retained separately from current 0353/0354 guards. Counts are observations, not
limits. The exact command and declared fresh output are in the sealed receipt;
the output was never created or read.

The complete 58069-byte interface, SHA256
`d0d0286627f53c97c0530b66d1e9b583b4dd27eacd2881cc2f0217aa70a4c061`,
was delivered to implementer4/current0355 in five accepted DIRECT parts carrying
the exact lead identity. This satisfies its canonical binding gate without
duplicate confirmation and grants no execution or preparation. All delivery
commands joined; private technical windows and capacity remain released.

Measured `changed_consumed_fields=[]` does not qualify current parser or fresh
preparation, which remain pending. HTTP input equality remains false under the
scoped asset admission. All original failures, old-input qualification limits,
known-warning distinctions and 0350 UNBOUND monitoring limits remain intact.
Affected final independent review still precedes long execution. No successor
or session lifecycle action was started.

## Current source-generated preparation package (0028)

Source/quick ready at unchanged base `016f79fc031ace9332dca1182ca3e4d0c8874778`;
uncommitted, index empty. This replaces the historical snapshot/refresh contract
below. Lead owns build registration, commit/review and subsequent runtime work.
No generation, database, build, guest, CI or watcher was launched by P2.

The new `tests/webui-prepared-suite.nix` and
`tests/playwright/webui/prepare_fixtures.rb` produce one flat suite root for the
fixture service, browser checks and existing CI component check. Flake export:
`.#webui-prepared-suite`. Both Nix consumers import the same producer with the
same pinned package set; the test-only module argument `webuiPreparedSuite`
passes it to the service. The entire suite is rooted in guest dependencies,
including `php/webui-metadata.php`; the existing guest-config autoload validation
is preserved. CI/Node binds `VPSADMIN_WEBUI_AUTH_SOURCE_ROOT` to
`$prepared_suite/product-source`, using absolute `$prepared_suite/lib/...`
test paths. P1/P5 received the stable interface and own their disjoint mappings.

The builder uses frozen packaged API default/test/development gems, writable
current API/config/plugins, current spec helpers/core schema/plugin migrations
and seed, MariaDB with networking disabled, and Rack in process. Both YAML and
DATABASE_URL explicitly retain its builder-owned Unix socket. Ordered RSpec
render_auth -> render_webauthn -> render_recovery -> capture_metadata runs before
Node imports factories/projects consumed actions. Actual full-plugin IDs and
role levels are checked; effective seed database IDs are recorded separately
from browser scenario IDs. Current family manifests bind source/profile/seed,
lock/dependency identity and output hashes without Git history or prior-record
self hashes. Raw descriptions/DB remain temporary; generator scripts/API runtime
and Ruby bundle are not installed as guest services.

All 35 original generated files were byte-compared with HEAD, copied and
rechecked under ignored `.gems/p2-original-generated-016f79fc`, then removed
from tracked source. All 20 specs and 19 runner identities remain unchanged.
Wire setup now explicitly loads the normal configured API plugin component
before the required UserAccount fixture. No product/API/schema/migration/pin or
lock edits. `tests/README.md` documents automatic preparation, common local/CI
commands, ownership and coverage/cache limits.

Determinism: render contexts supply fixed synthetic CSRF cookies through normal
cookie/context inputs and a finite reset-token string. No rendered HTML is
normalized. The existing spec seed creates a random encrypted transaction signing
key; each generated output preserves it. Fresh-stage semantic equality excludes
only `core.transaction_key.value`, checks a nonempty string, and compares all
other fields including type/localized_value and all other configuration rows.
Any further volatile value must fail the build and be assessed specifically.

Quick evidence: root RuboCop all 5 touched Ruby helpers clean; 5 Ruby syntax,
5 Nix parse/Nixfmt, 3 JS syntax, PHP syntax and diff whitespace pass. Before
snapshot removal, all 14 API/session units passed (284ms), proving unchanged
finite contracts against preserved historical inputs only. Against current
source after removal, 3 pure tests pass (251ms): changed consumed parameter/type/
default preservation and missing-action rejection; narrowly bounded signing-key
equality and drift negatives; auth provenance missing root/input/manifest and
changed-source/view negatives. Full current generated 18-unit/actual PHP result
remains pending the build; historical inputs are not substituted for that proof.

Exact P2 boundary: 15 live source paths +35 generated deletions. Full per-path
hashes/original hashes/lock guards are in ignored
`.gems/p2-generated-suite-source-receipt.json`, SHA256
`8d9cf3dc1f79b27487d7789b72f7056c9376681e6271e5c9f3eb74b2d27f8af8`.
Peer workflow/qualification/selector edits are excluded. All original capture
records remain intact. Source implementation is not sandbox/runtime acceptance.

Lead-authorized staging checkpoint: HEAD remains `016f79fc031ace9332dca1182ca3e4d0c8874778`;
initial index empty. Exactly the accepted P2 50 paths plus P1/P5 four accepted
paths are staged: 2 additions,17 modifications,35 deletions, no extraneous paths.
`git write-tree` is `8775608aab12de3458ecd4137bc38b700e379a3d`.
Owned worktree bytes and absence equal the index; all accepted full hashes,
original file modes, locks, protected refs and preserved originals passed.
Staging receipt `.gems/p2-generated-suite-staging-receipt.json` SHA256
`c17409adbfe39e093592b41fd2fa68c55f071bd35abfb52a603228ac2105f0d2`.
An initial post-stage verifier assumed every mode100644; the existing executable
peer Ruby files were reconciled against HEAD without restaging or source edits.
No commit, build, generation, database or guest launch. Exclusive mutation window
released with the staged tree held stable for lead-owned no-guest preflight;
this package preflight precedes final commit/review, while the VM campaign remains
after both. Launcher unchanged SHA256
`fbb1b49a7b0a2737228468b994c2773379c5a15acbc1fa28b58ae3d3eb22a3e2`.

Prepared single lead-owned no-guest batch:
`bash .gems/p2-generated-suite-acceptance.sh` from the reviewed/complete repository
source view. It builds `.#webui-prepared-suite` and its
`.reproducibilityCheck` (two additional fresh stages), runs all three Node files,
checks current source/profile/output inventories and identities, evaluates actual
webui JSON (19 scripts/fixture-only topology/shared parser/current auth root),
realizes the actual fixture system toplevel and checks its recursive closure for
the prepared suite/parser. Each preparation stage runs the actual packaged PHP
parser and an independent core-only bootstrap -> configured plugin load ->
account create/readback/rollback process. The batch requires the guest kernel
via substitution only (`--max-jobs 0`, no builders), and stops if a new kernel
build would be required. No guest is launched. Bash syntax of the prepared batch
passes; the batch itself has not run. New producer files must be present in the
reviewed Git source view before ordinary flake evaluation.

Cost is uncertain and cache dependent, potentially multiple minutes plus package
or fixture-toplevel realization. Stop at first preparation, semantic, input or
closure failure and return it to P2; preserve diagnostics. No replay of the121
previously passing backend cases or the descendant PASS is needed. Sandbox/test
gem/bootstrap/Unix socket validity, actual fresh semantic reproducibility and
actual guest closure membership are the remaining acceptance questions. There
is still no measured browser speedup or successful new19-script browser pass.

## Canonical acceptance 0343: accepted identity successor, unrun

All three accepted0342-r1 DIRECT parts carried source acceptance
`a35e0342-acce-46c1-8a4c-a89067410342`; lead then accepted0343 as
`a35e0343-acce-46c1-8a4c-a89067410343`. HEAD is
`fa42ce022cfd87d04ce671f3e078005c70de4b53`, tree `271e6b9f…`, fixed base
`9b913695…`. Complete accepted interface, including helper basename and
repo-relative path hash maps, reached owner4/0344 as
`6bd90343-0d67-4ebd-a812-caa3b317757e`; session71148 joined exit0.

| Sealed artifact under `.gems/p2-0343` | SHA256 |
| --- | --- |
| `acceptance.sh` | `9cd528bbd3a77b417cce0913f2a0bd53ebdf696b8cc4b8550c55395a10383415` |
| `recipe-receipt.json` | `e773d9310e5510d3c9f1531e21e1540ac245a63f1b328d42871d37cbb1e0c267` |
| `source-contract.json` | `24ce7e2505728d5019ad04859bad0e58ca2413ee25371ebe8808b0f8067002f7` |

Eight literal bindings invert to the complete0334 script. All13 helpers and the
complete consumer interface,38guard meanings/33prepared/fiveouter, historical
product equality and operational semantics remain unchanged. The entire3197-literal
authority dictionary retains all prior3040 entries/aliases;218 refs are observed,
never fixed rules. Cached Bash syntax/eight embedded Python parses and11 changed
supplied-binding negatives pass; unchanged semantic proofs are reused.

Exact future command/argv/cwd/login:false and exclusive declared-only output are
sealed with existing16+2 receipts/18 strict consumers, payload19HTML/12metadata,
actual future Node/product/locale measurements, roots, privacy and FD/original-status/
guard/finalizer gates. Runnable remains UNRUN; no future-output/source guard/Git/
Node/PHP/projector/parser/Nix/preparation/HTTP/CGI/guest/browser/runtime action.
`changed_consumed_fields=[]`; parsing/fresh preparation remain pending by assigned
boundary, with no old0081 input57d417fc reuse.0345 is scoped pinned asset admission;
full current HTTP-input equality is false, and no fresh HTTP execution is claimed.
0341 retains two known bootstrap diagnostics versus zero unexpected/runtime warnings,
never zero total;0332's eight known diagnostics stay separate. Initial0342 failure,
0082 monitoring/native limits,0340's scoped scanner proof and older failures remain.
All own authoring/control/delivery/wait/prose effects joined; private window and
capacity released. Affected review and execution remain lead-owned; no runtime
grant or automatic successor.

## Canonical acceptance 0334: accepted identity successor, unrun

Both accepted0333 DIRECT parts carried source acceptance
`a35e0333-acce-46c1-8a4c-a89067410333`; lead then accepted0334 as
`a35e0334-acce-46c1-8a4c-a89067410334`. HEAD is
`aec1734b7f51deccc2266bc45d516db005ef07c8`, tree `9ce7616e…`, fixed base
`9b913695…`. Complete accepted interface, including helper basename and
repo-relative path hash maps, reached owner4/0335 as
`6bd90334-5773-4a63-a5da-4c54b58babfc`; session70920 joined exit0.

| Sealed artifact under `.gems/p2-0334` | SHA256 |
| --- | --- |
| `acceptance.sh` | `6defc753ba2c7d6d90d012611fe952956bde403b549320b2f9f139641de9cae4` |
| `recipe-receipt.json` | `aae20575d1726ada159efb1f107f7a06e9f9c110ebd42400f3ced8d8dc8e6d5a` |
| `source-contract.json` | `39695453a1793f4790f2d6e37e859ca31926ddee1c0f25e5194802c60ef073f1` |

Eight literal bindings invert to the complete0326 script; all13 helper bodies,
38guard meanings/33prepared/fiveouter, product/historical42+41 equality and
operational semantics remain unchanged. The entire3040-literal authority
dictionary retains every prior2900 entry/alias;208 refs are observations, never
fixed rules. Cached Bash syntax/eight embedded Python parses and nine changed
supplied-binding negatives pass; unchanged semantic proofs are reused. The
earlyHOLD/unbound draft remains retained.

Exact future command/argv/cwd/login:false and exclusive declared-only output
are sealed with existing16+2 receipts/18 strict consumers, payload19HTML/
12metadata, actual future Node/product/locale measurements, roots, privacy and
FD/original-status/guard/finalizer gates. Runnable remains UNRUN; no future-output,
source guard/Git/Node/PHP/projector/parser/Nix/preparation/HTTP/CGI/guest/browser/
runtime action. `changed_consumed_fields=[]`; current parsing/fresh preparation
remain pending by assigned boundary, with no old0079 input35498cfb reuse.
0332 retains exactly eight known bootstrap deprecations, zero unexpected/runtime
warnings, never zero total warnings; canonical gates are unchanged. Its scoped
page/Client result, failed0080 and0330 observation/timing limits retain their
separate meanings and all older failures remain. All own authoring/control/
delivery/prose effects joined; private window and capacity released. Affected
review and execution remain lead-owned; no runtime grant or automatic successor.

## Canonical acceptance 0326: accepted identity successor, unrun

Both accepted0325 DIRECT parts carried source acceptance
`a35e0325-acce-46c1-8a4c-a89067410325`, satisfying final binding without a duplicate
gate. Lead then accepted0326 as `a35e0326-acce-46c1-8a4c-a89067410326`. HEAD is
`2b8c7f213ad04f67221433dc5e4b64b43a26eaec`, tree `1f252e00…`, fixed base
`9b913695…`. Complete accepted interface, including both helper hash maps,
reached owner4/0327 as `6bd90326-9eb3-4996-a6b8-a5f6fb88af5b`;
session74192 joined exit0. All passive waits are also joined.

| Sealed artifact under `.gems/p2-0326` | SHA256 |
| --- | --- |
| `acceptance.sh` | `d1e2d5ff88ba40a4524bee80ea8873c06417d897c83e52bebd10b73e8acc50c1` |
| `recipe-receipt.json` | `30d8c9087264b7852b95e7e720dd033610f12827423194dca25f326dacf8fc66` |
| `source-contract.json` | `34fde8ff961c1ece05e82c40afd13d60739cb478b02ef47ffefc44ffacde4ff0` |

Eight literal bindings invert to the complete0311 script. All13 helper bodies,
38guard meanings/33prepared/fiveouter, actual product/historical42+41 equality,
schema/policy/five locks/raw13 and operational body remain unchanged. The entire
2900-literal authority dictionary retains every prior2760 entry/alias;198 refs
are observations, never fixed rules. Cached Bash syntax/eight embedded Python
parses and11 changed supplied-binding negatives pass; unchanged semantic proofs
are reused. EarlyHOLD and preseal annotation drafts remain retained.

Exact future command/cwd/login:false, exclusive declared-only output and all
16+2 receipts/18 strict consumers, payload19HTML/12metadata, actual future Node/
product/locale measurements, roots and FD/original-status/guard/finalizer gates
are sealed. Runnable remains UNRUN, with no future-output/source guard/Git/Node/
PHP/projector/parser/Nix/preparation/HTTP/CGI/guest/browser/runtime action.
`changed_consumed_fields=[]`; current parsing/fresh preparation remain pending
by assigned boundary and old0077 input66214 scope is not reused.0322 retains
four known bootstrap deprecations, zero unexpected diagnostics/runtime warnings,
never zero total warnings; no canonical warning-gate change.0317FAIL/0318STOP,
0321/0323 setup failures,0320/0324 scoped proofs,0078 and earlier failures retain
their limits. All own authoring/control/delivery/prose effects joined; private
window and capacity released. Affected review and execution remain lead-owned;
no runtime grant, broader promotion or automatic successor.

## Canonical acceptance 0311: accepted identity successor, unrun

Final binding followed the complete DIRECT0310 authority-v2 interface and
explicit lead gate `a35e0310-acce-46c1-8a4c-a89067410310`. Lead then accepted
the exact0311 seals, full identity diff and preservation/controls. HEAD is
`ca8288e7a4addc0581f7d9bc41024c39d53152fb`, tree `9c721104…`, fixed base
`9b913695…`. Full accepted interface reached owner4/0312 as
`af5eb2b2-7f2d-4c1c-bae0-813b3cd2bd1d`; session28836 joined exit0 after
ordinary lock refusals and unchanged retries, without lock repair.

| Sealed artifact under `.gems/p2-0311` | SHA256 |
| --- | --- |
| `acceptance.sh` | `86801230d357069cd4e9a48be2fe37ec78181e33ccb3c97648ae6da7840a322a` |
| `recipe-receipt.json` | `ea1252b0167628091c497e87c5ca8f3fbc134d37a53a009af57ff325b73afbe5` |
| `source-contract.json` | `65675614641ccca86521a5b1816b2b5bef6ea7d9fc231f3406f6bc595a45e5d2` |

Eight literal bindings invert to the complete0299 script; all13 helper bodies,
38guard meanings/33prepared/fiveouter, product-form392360b6, historical42+41 and
same-selected-product semantics, schema/policy/five locks/raw13 remain unchanged.
The entire2760-literal authority dictionary retains every prior2621 entry/alias;
188refs are observations, never fixed rules. Cached Bash syntax/eight embedded
Python parses and11 changed supplied-binding negatives pass; unchanged semantic
controls are reused. Independent stopped draft and initial metadata versions
remain retained.

The exact future command/cwd/login:false and exclusive declared-only output are
sealed with existing16+2 receipts/18 strict consumers, payload19HTML/12metadata,
actual future Node count/version/executable, locale, roots and FD/original-status/
guard/finalizer gates. Runnable remains UNRUN; no future-output/source guard/Git/
Node/PHP/projector/parser/Nix/preparation/guest/browser/runtime action. Reconciled
`changed_consumed_fields=[]`; current parsing and fresh preparation remain pending
by assigned boundary, with no changed-payload premise or old0075 input reuse.
0303/0307/0309 Client proofs retain scoped identities; generic parsing is not a
substitute. Original0076/0074/0295/0297 full-stream failures and0308 failed checker
remain. All own authoring/control/delivery/prose effects joined; private window
and capacity released. Affected review and execution remain lead-owned; no runtime
grant or automatic successor.

## Canonical acceptance 0299: accepted identity successor, unrun

Lead accepted the exact0299 seals/diff/inverse/controls, binding DIRECT accepted
0298 HEAD `ec6cd6a42e83879dc70405a98bbb12be8ab4d565`, tree `7b139675…`, fixed
base `9b913695…`. Full accepted interface reached owner4/0300 as
`83f02fba-d82d-4ed8-be95-0921fcda2e40`; delivery session68121 joined exit0.

| Sealed artifact under `.gems/p2-0299` | SHA256 |
| --- | --- |
| `acceptance.sh` | `75b53a671ac2072b2be12487d08a60c43c80cc1bc427c9f83fe17762470fb23b` |
| `recipe-receipt.json` | `af46b3e32c8f3d02e31874f0beffc294e44856521f7fd0223047cb4f78d48700` |
| `source-contract.json` | `41221c0001c86f9e4320dac08289768802985d590d3e5efc334087f617e5e805` |

Eight literal identity/path substitutions invert to the complete0283 script.
All13 helper bytes,38guard meanings/33prepared/fiveouter, product-form392360b6,
0246 historical/selected-product semantics, schema/policy/five locks/raw13 remain
unchanged. Complete2621 supplied protected literals retain every prior2483 and
alias;178 refs are observed, never fixed-count logic. Cached Bash syntax/eight
embedded Python parses and14 changed supplied-metadata negatives pass; unchanged
semantic controls are reused without replay.

The exact future command/cwd/login:false and exclusive declared-only output are
sealed with unchanged16+2 receipts/18 strict consumers, payload19HTML/12metadata,
future actual Node count/version/executable, locale, roots and FD/original-status/
guard/finalizer gates. Runnable remains UNRUN; no future-output/source guard/Git/
Node/PHP/projector/parser/Nix/preparation/guest/browser/runtime action. Current
admin payloads changed for actual captured Show: current parsing and the separate
finite EN/CS Show Client association proof remain unrun/deferred; generic parsing
does not discharge that Client proof. No old parser/0073 preparation/139 quick
result import. All own authoring/control/delivery/prose effects joined; private
window and capacity released. Original0074/0295/0297 full-stream failures and all
predecessors remain; affected review/fresh qualification/execution stay lead-owned.
No runtime grant or automatic successor.

## Canonical acceptance 0283: accepted fifth-outer successor, unrun

Lead accepted the exact0283 seal/diff/inverse/controls, bound to corrected0282
authority-v2 HEAD `53f266d7be2a5271cee02019aa826143050dcfa0`, tree `c9c6703b…`
and fixed base `9b913695…`. Full accepted interface reached owner4/0284 as
`19b5d176-2bab-46f8-bb92-214b3f36b0d8`; session71870 joined exit0 after
ordinary lock refusals and unchanged retries, without lock repair.

| Sealed artifact under `.gems/p2-0283` | SHA256 |
| --- | --- |
| `acceptance.sh` | `739f61fe40ea7a374a6f0100f0a3e85a98b5850a4257d259a492bc42f42a95ba` |
| `recipe-receipt.json` | `77a6786c208c6bdc8f10716adb1e2fb88c7f742a45aaaa341272f663f7cbd63c` |
| `source-contract.json` | `a8d3d7cf85dd01507cd7bd7952ed100cfd5bdfa0d0bfb10f2e6c65ce6cbf01a8` |

Nine literal identity/path/policy substitutions and exactly one semantic chunk
add `tests/ci-selection.yml` to the four existing permitted outer paths. This
is an explicit allowance, not identity-only body equality. Its exact inverse
restores the complete0262 recipe; all13 helpers and0246 actual-product/historical
equality semantics remain unchanged. The entire2483-literal supplied protected
dictionary retains all prior2349 entries/aliases;38guards/33prepared/5outer and
168 refs are observations, not fixed-count logic. Schema/five locks/raw13 remain;
the accepted current policy digest is bound and the product form stays ordinary
nonprepared source.

Cached Bash syntax/eight embedded Python parses,20 supplied binding negatives
and four isolated outer-loop negatives pass. The new path passes, the old
classifier rejects it, and other YAML/unknown/prepared alternatives fail.
Unchanged semantic controls are reused. Exact future command/cwd/login:false,
declared-only output,16+2 receipts/18 strict consumers, payload19HTML/12metadata,
future actual Node/product/locale measurements, three roots and original-status/
FD/finalizer gates are sealed. Runnable remains UNRUN; no future-output access,
source guard/check/Git/Nix/preparation/guest/browser/runtime action. All own
authoring/control/delivery/prose effects joined; window and capacity released.
Old outputs/roots/failures remain; all19 needs fresh qualification and affected
review precedes any lead-released execution. No automatic successor.

## Canonical acceptance 0262: accepted authoring, unrun

Lead accepted the minimal0243 successor bound to DIRECT accepted0261 HEAD
`11f983f5b70a502b87519867ad8e68a693a66371`, tree `9f9cb15e…`, fixed base
`9b913695…`. Full owner4/0263 interface delivered as
`4dfd5343-1937-4295-b12d-270081d23393`; delivery session50434 joined exit0.

| Sealed artifact under `.gems/p2-0262` | SHA256 |
| --- | --- |
| `acceptance.sh` | `ed184810baed19f3e6311c71c643894c7de2d1b20d31c26ea11c52a5a81debd2` |
| `recipe-receipt.json` | `22e47d94d467a38856d4724f51ff2d607b79835ae1bbbdf96eff9acad2bb6a00` |
| `source-contract.json` | `edcdd4a3c343ebbae4cdecf16c89e15e9805fbc1209a48068dd6bf05d98653e0` |

Eight enumerated literal identity substitutions invert to the complete0243
script bytes. All13 helpers and accepted0246 one-form source/same-selected-product
semantics remain exact. The complete0261 protected dictionary is copied unchanged,
including all prior2011 literals/aliases;2349 literals/158 refs/37 sources are
observations, not cardinality logic. Same schema, five locks, raw13,33prepared/
fourouter records and actual nonprepared product form392360b6 remain bound.

Cached Bash syntax/eight embedded Python parses and17 bounded supplied-metadata
controls pass; unchanged semantic controls are reused without replay. Exact
future command/cwd/login:false, declared-only output,16+2 receipts/18 strict
consumers, payload19HTML/12metadata, actual future Node measurements, locale,
three retained roots and FD/original-exit/guard/finalizer gates are sealed in
the receipt. Authoring remains runnable but UNRUN; future output is uncreated
and unread. All own authoring/control/delivery/prose effects joined; window and
capacity released. No live guard/source/Git/helper/Node/PHP/Nix/preparation/guest/
browser execution or automatic successor. Prior scripts,0065/0066, roots and
failed/partial proofs remain; affected review and any execution stay lead-owned.

## Networking continuation 0256: finite chain passed

One approved private assertion correction replaces the content-in phrase check
with existing `hasNotice(blank, 'Enter a reason')`. Exact diff SHA256
`1c6a9e994c736652e3b150991452663ad12579f0ce5f151dcfcf41c8dc335b23`;
its inverse restores every original0255 driver byte. The PHP handler is unchanged;
only the new0256 directory derives separate inputs/output/native sessions.
Original0250/0255 artifacts and failures remain immutable.

One fresh ordinary networking CGI chain passed in5.428s:13 PHP invocations,
60 accepted calls, zero new warnings or fixture rejections, original exit0.
It covers genuine navigation/full filters/default preview/four-address selection,
create/normal notice/list/linked four-row detail, expected blank-reason API error
in normal perex with checked selections, then first valid exemption and returned
four admin-exempted rows/escaped reason/Total4/Kept4/ToBeReleased0. Existing
native cookie, session, CSRF, redirects, strict warning handler and finite guards
remain; only create, expected blank-error and first exemption mutate, each once.

Immutable `.gems/p2-0256/final-receipt.json` SHA256
`22916fa6b12707e315570009b343669c0af7a3e6b0e1d7de1e003b745b68f5fc`
binds exact frozen0250/actual0065 inputs, one syntax pass, private diff, actual
command/results/DOM and all13 PHP joins. Tool session64150 joined exit0; complete
tool results are retained. Technical seal `1e544e21…` preceded this prose; all
own effects joined and no further execution follows. Whole-scenario minima,
later campaign/member/DNS steps, admin CRUD browser acceptance and all broader
browser/backend/security/preparation guarantees retain their separate limits.
No source/shared/Git/Nix/guest changes or automatic next package.

## Networking continuation 0255: partial proof, cached driver assertion stop

Exactly one fresh networking CGI session used byte-identical0250 driver/PHP,
the frozen0250 overlay and bound actual0065 product/Client/fixture. Originals
remain untouched; new ignored evidence is separate under `.gems/p2-0255`.
No source/shared edit or check, focused/interface/admin repeat, preparation,
guest or browser execution occurred.

The chain reached normal navigation, filters/default preview, genuine four-IP
selection/create302, notice/list/linked details with the editable four-row bulk
form, and the expected blank-reason API failure. Eleven PHP invocations and52
accepted calls produced zero warnings and zero fixture rejections in4.668s.
The cached driver then failed its assertion that content-in contains the error
phrase. Retained actual perex contains Action failed, Enter a reason and required;
the returned bulk form retains all four checked choices. This is a driver DOM
region mismatch, with no new product/query defect established. The first valid
exemption and final table/count acceptance remain UNRUN. No driver rewrite,
repeat, ledger reconstruction, session priming or new login followed.

Immutable `.gems/p2-0255/final-receipt.json` SHA256
`995272d2b12421674288177403fb904d6701546e18822e17509db32799d76673`
binds input identity `91c57ee5…`, exact argv/cwd/login:false, original driver
exit1, complete retained results and all11 PHP child joins. Tool session64039
joined exit1; technical handoff `e5dce17d…` preceded this prose. All own effects
are joined. Unvisited minima and the separate0250 admin warning remain; no full
scenario/browser/backend/security claim or automatic successor follows. Lead
owns disposition of the returned driver interface and any further execution.

## Fixture correction 0250: source frozen, actual continuation stopped

Exact two local admin-only list-query alternatives and two DELETE response
namespaces are implemented within the assigned three paths, +133/-3. All old
statements and the complete201310-byte `0c7f2906…` shared predecessor remain;
the append is8175 bytes/two focused groups. Final shared SHA256 is
`17b3290d59a3e0311fa48d414041a81edcf5e58df120b6901a69cdfff3546118`
(209485 bytes,0644/inherited100644). No cardinality, legacy query, helper,
product, descriptor or warning-policy change.

Syntax/whitespace/mode/prefix checks pass; focused2PASS/0FAIL took407.54ms.
Actual0065 Client serialization proves both exact GET tuples in EN/CS; the
two old missing DELETE namespaces fail at Response.php59, while the corrected
typed empty objects decode without new warnings or fixture rejections. An
initial private driver input-merge failure and copy-permission setup failure
are retained; the bounded driver correction was reported before its one retry.

The one ordinary fresh admin CGI session stopped at its first new strict gap:
native-cookie login302 → package list200 → actual New package link GET200
raises E_WARNING/ErrorException at product `page_cluster.php:403`, accessing
absent POST label. Three PHP invocations/12 accepted requests/zero fixture
rejections/zero mutations; all children joined, driver exit1/1.366s. No warning
allowance, product repair, seeded session or continuation retry followed.
Networking CGI remains UNRUN after this stop; neither full continuation nor
whole-browser acceptance is established.

Immutable `.gems/p2-0250/final-receipt.json` SHA256
`f79419ba959371cfb991b034918be414e9d836ea7a9fc6b466e9515e258cfb5d`
binds source diff `494ef2b4…`, exact source hashes/modes, checks, failed attempts
and actual stop ledger. Technical report `90d86fdb…` explicitly froze/released
source/shared after all own effects joined, before this prose; direct architect
gap `851a3bf3…` was delivered. Lead/architect own the returned warning boundary
and any further release. Original0066 failures remain separate; no replay,
fresh preparation, browser or backend claim and no automatic next package.

## Completed-script diagnosis 0248: accepted, correction unreleased

Lead accepted `.gems/p2-0248/diagnosis.json`, SHA256
`645fcf2deb02e9bac139a5ab9631fc404c299ff3e6289dd21a64cfebc124274c`,
with source association `d27078ec…` and private authored contracts `6842321a…`.
The final receipt pointer reached architect0249 as
`745f6b2e-39b8-42f2-b449-e600f7b76fdc`, following the complete finite facts.

Only completed current0066 networking and expressly added admin intervals were
examined, bound to input `2333f531…` and actual0065 product/prepared sources.
Networking first fails at `networking.spec.cjs:413`: the expected exemption form
is absent after campaign creation/list/details; teardown records two rejected
campaign-address list queries. Admin first fails at
`admin-cluster.spec.cjs:516`: the notification assertion after package creation;
teardown records one rejected package-item list query. Remaining minima follow
serial abort and are not separate causes.

Actual caller/Client/descriptor association supports two exact local query
alternatives, preserving legacy requests. The same package CRUD continuation
also predicts two DELETE object-namespace response omissions; those were not
reached natively. No common serializer/helper repair or optional-row change is
supported. Native raw query bytes, HTTP status, returned DOM and first PHP
exception remain unestablished. Private evidence and original failures remain
retained; no artifact absence is inferred.

No source/shared edit, check, probe, PHP/browser replay or runner/watcher control
was performed. All own diagnosis, delivery and prose effects are joined; capacity
is released. This does not settle original0066 tool93531 or its other outcomes.
Architect0249 owns the combined finite brief; lead retains source/shared and
correction/check release. No implementation or automatic next package follows.

## Canonical acceptance 0243: accepted authoring, unrun

Lead accepted the exact0243 seal/diff/controls, then the full DIRECT owner4/0244
interface was confirmed delivered as `6e47d32c-04a8-452b-b970-6e22e6eac5ae`.
All authoring/control/message effects joined; window and capacity are released.
No source/index/protected-artifact guard, helper/test, PHP/Node, parser/projector,
Nix/preparation/root/browser/runtime or future-output action was performed.

The successor binds accepted0242 HEAD
`be2d11b0f6433aba4d3a618d6ac1ee632d28b8f8`, tree
`0cc94e46cfa2120dbdad498b382d82a5d22ffdee`, base `9b913695…`.
Canonical source schema stays unchanged; the complete2011 literal authority
dictionary is copied unchanged, retaining all prior1504 keys/aliases. Source
guards are37=33prepared+4outer. Counts are observed, never fixed-size logic.

| Sealed artifact under `.gems/p2-0243` | SHA256 |
| --- | --- |
| `acceptance.sh` | `134a453e4f39b8e6875a35d7edd744b54b300636506554fb68d1d6446ba4d028` |
| `recipe-receipt.json` | `3014b8c0c086c834e5ea7205dc14b04532cd2f048fe78a33597f903076ba9523` |
| `source-contract.json` | `6ea90f153e818bbca71c4ed8c4c5b117652fe61be7f9f77c3292dcbd1a737dd3` |
| `recipe-changes.diff` | `4a9629aa69a9ea33ce46287b7aeb815e937ea350e54657a39e909105c99842de` |

Three explicit0246 semantic changes accompany ordinary identity substitutions:
the exact fourth outer literal; receipt argument/load in the existing product
block; and the one-form equality substitution in the existing historical loop.
The latter requires the old historical form entry unchanged, then compares both
current source and that same uniquely selected fresh package with the accepted
canonical form hash. Every other historical/helper/vendor equality remains.
Only the exact approved unique chunks and identity substitutions are reversed
for normalization; the complete remainder equals0228 byte-for-byte. This is
not a metadata-only body-equivalence claim. All13 helpers stay byte-identical.

Cached Bash-n/eight embedded ASTs and14 final supplied-metadata negatives pass;
15 supplied-fake-byte product negatives and eight exact outer-literal controls
are honestly reused from byte-identical draft chunks. Existing18 strict
consumers,16+2 receipts, payload19HTML/12metadata, actual Client/PHP/native CS/EN,
UTC/both archives, three roots and FD/original-exit/guard/capture/finalizer gates
are preserved. Future Node count/version/executable and fresh product equality
must be measured by the later invocation; prior125/116, raw generation and
qi3-plus-overlay evidence do not discharge them. Exact command string, workdir,
login:false and declared-only output/status/root paths are in the sealed receipt.
Original0228/0063 and all failures remain untouched. Lead owns affected exact-diff
final review and any execution release; no next package or run is inferred.

## Fixture corrections 0238: location identity and exact campaign reads

Technical work is frozen and all source/shared/check/PHP effects are joined.
Lead received explicit source/shared release as
`074c1a8b-25c0-4bde-bffa-82cf15d48ef6`. Only the two assigned scenarios and
shared-test append changed (+133/-1), based on reviewed `d877d4de…`/`a05ced11…`.
Lead accepted receipt4282b854 and the complete scoped source/quick/actual proof;
all closeout effects joined and capacity is released, with no next work queued.
The entire181440-byte `dc3cb00d…` incoming shared prefix is preserved; no old
statement changed. All three physical0644/inherited100644 modes remain.

Location creation now gives its own ID precedence after inherited attributes;
seed rows, exact create/update contracts and help111 are untouched. Networking
adds only the three complete admin-only campaign query alternatives on existing
routes, requiring null parsed/raw-empty body and the owning Bearer. Legacy
predicates, typed rows/namespaces, roles/actions, minima/maxima/order/state remain.
No common helper, product, spec, metadata or auth/action change was made.

Two focused groups pass (457.418ms), including fresh negatives, created-row/
path/envelope identity, seed immutability and old-ID update rejection, all three
exact new shapes and legacy positives/subsets. Syntax, added-line whitespace,
modes, prefix and exact owned overlay equality pass. Checks used immutable0063
lib plus only owned overlays; moving owner0 sources were not read or copied.

Both actual0063 PHP/Client/native-cookie CGI proofs pass on their first attempt.
Admin9 PHP/49 accepted calls covers the actual create form/CSRF submission,
native redirect and notice, returned new-row edit link/form, exact new-ID update,
second redirect/notice and typed list/form readback; both seeds stay unchanged.
Networking6 PHP/29 accepted calls covers normal cluster/campaign navigation,
all three filter multi-selects, original default preview, native selection-session
redirect and returned candidate form with five checked addresses and its real
CSRF token. All seven affected reads match the exact source-authored tuples.
There are zero warnings, stderr or rejected requests, and no campaign mutation.
Actual Set-Cookie values travel through subsequent HTTP_COOKIE; no manual
session ID or session contents are set. Native CGI Status/Location are observed.
The existing isolated loginUser bootstrap seam does not prove OAuth/API auth.

Ignored immutable `.gems/p2-0238/final-receipt.json` SHA256
`4282b854e0c26f133e71cc18961d09fcbd6115a50d9697e18674a5435e2880e9`;
`source.diff` SHA256
`ea3eefd111f7dd12014f0fb0e5b8fc8e60c1d63663e97476c2407b9b3ad86546`.
Final shared SHA256
`59c1ebcf09775d09980fddfef15b9a98fc4c1aaa03bb253d851e583b31b33b80`
(189827 bytes). The packet holds full source hashes, frozen copies, quick results
and private consumer evidence under0700/0600. A preconsumer overlay permission
failure is retained separately; there was no failed actual consumer or retry.
Driver adaptation was reported before execution. Original0064 failures/status/
first-exception limits remain, and later whole browser/campaign actions and
unvisited minima are not promoted. No Git/Nix/capture/projector/parser/browser/
full-runtime or cleanup action occurred; no next work is inferred.

## Diagnosis 0233: later location edit and campaign-filter failures

Bounded retained0064/source diagnosis only; no source/shared/Git mutation,
check, probe or consumer/runtime execution. The current frozen0063 suite is
`8hw616bw…`, reviewed HEAD `d877d4de…`, input `071c9fc8…`, actual product `qi3…`.
Only the completed admin3780–4170/network2194–2580 native intervals and their
manifest-listed private copies were associated with immediate owning source.
All effects joined before lead report `bd4cf000-1fab-4d10-aa6a-4de5c8fc052d`
and DIRECT architect0236 input `0eff3ce7-6965-486d-9223-74d178ce1e0a`.

Admin's first later failure is location-edit notification (4 pass/1 fail/6
not run), with a PUT route rejection followed by help-query rejection. The
owning create constructor spreads an existing resolved location into new-row
attributes; `resourceRow` spreads those attributes after its new ID. Thus the
inherited ID overrides the new identity while wire path metadata retains the
new path. Product list/edit links use row.id, explaining the rejected seeded
location update. The supported correction is local created-row identity
precedence, preserving distinct seeded state and the strict created-ID edit
route. The help request follows the failed-update catch; successful update
notifies/redirects before footer, so no successful-path help tuple extension is
supported.

Networking's first later failure is the campaign filter's missing multi-select
(10 pass/1 fail), with one networks query rejection and DNS zero rejections.
The owning filter's fixed all-rows paginator emits a source-supported tuple
absent from that route. The immediately coupled location filter and first
candidate preview use the same paginator and have analogous finite omissions.
The proposal is exact complete admin-campaign tuple alternatives at these three
owning predicates, preserving legacy queries, roles, rows, actions, state and
counts. No global limit or generic query widening; candidate closure is source
inference, not native reached evidence. Later campaign actions were not audited.

The cheapest eventual faithful proof uses actual create/edit forms, normal
session/CSRF, native redirect/notification and typed returned state; the other
uses normal campaign navigation, full filter DOM, actual preview and its normal
session redirect to the returned candidate form. Fresh bounded negatives should
preserve counts/state and reject wrong identities/paths/methods/bodies/tuples.
Neither proof ran. Missing minima after serial abort are consequences, not
separate root causes. Owner4 confirms no returned-DOM/HTTP-status/trace/context/
screenshot artifact; first PHP exception/status and native serialized bytes
remain unknown. Prior passing evidence retains its original scope.

Ignored safe `.gems/p2-0233/diagnosis.json` SHA256
`650d80c88a71527ea794dab9b42dbaffdd1d8eab273175eb98bd8086a26e0f6d`
binds exact frozen sources, private source-authored tuples and safe native
boundaries. Directory0700/files0600; no captured values or request secrets in
this record. Lead retains correction/replay release; no automatic next work.

## Canonical acceptance 0228: sealed, unrun

Minimal successor to sealed0210 binds accepted0224 HEAD
`d877d4de479738c1c407786258c043285f99a2c1`, tree
`a05ced11015d9c3165651005526e4f48da436b01`, base
`9b913695f58789a5d6cf1e10f2b587e101e696fc`. Both owner1's direct corrected V2
handoff and lead acceptance were received before final binding. No source/shared,
Git, helper/consumer, Node, parser/projector, Nix or runtime action was performed.
The declared future `.gems/p2-0228-acceptance` was neither inspected nor created.

| Sealed artifact under `.gems/p2-0228` | SHA256 |
| --- | --- |
| `acceptance.sh` | `078885976fac70881545951965265c14d4dc5929a56870119f4335ffe49d82e9` |
| `recipe-receipt.json` | `e2e6bccf5bc8639a2fdd417649cf54ea52e1750537e390221a8ca3194a07d71c` |
| `source-contract.json` | `c45d6706a5b06783aebebac1d9a52667b4aa962ff460fa081774722527231d54` |
| `recipe-changes.diff` | `806b997dde58c4dffcf09ab273a97df1111686f8f0ae8e6f9b41bbef33915776` |

The full normalized script is byte-identical0210. Only package/header/expected
identity/contract/map references change; all13 helper bytes,18 strict consumers,
16 primary+2 auxiliary receipts,19HTML/12metadata payload obligations, native
PHP/Client+CS/EN/both locale archives, UTC, three roots and FD capture/original
exit/guard/finalizer gates are preserved. Future Node count/version/executable
are measured by that invocation;106/116 results and0226 authoring assets are
not imported as fresh preparation evidence.

Current34 source guards are31 prepared+3 outside, with all old32 retained.
V2 authority `f254d9c4…` is copied exactly, including its entire observed1504
literal protected entries and aliases. No dictionary merge, normalization,
deduplication or fixed-cardinality logic is introduced. The first comparison
`3aec045f…` and original authority remain immutable; owner1's accepted V2 restores
all prior canonical literals and guards the correction evidence. Cached Bash-n,
eight embedded Python AST parses and bounded supplied-metadata controls pass,
including each added spec's missing/hash/classification negatives and dynamic
extra alias-key preservation. No actual source/Git guard or helper was executed.

Exact command/workdir/login:false, prerequisites, retention and stop/finalizer
filenames are in the sealed receipt. Technical report
`bd090ed8-0488-494a-aec5-2aa590250b24` was confirmed after all authoring effects
joined. Lead accepted the canonical seal, then the full DIRECT owner4/0227
interface was confirmed delivered as `c0da7c0d-e8cd-42c6-a9cd-1732bf07d803`.
All handoff/prose effects joined; capacity is released and no further work is
queued. Affected review and every preparation/runtime invocation remain
separately owned; this packet claims authoring fidelity only.

## Authoring projection 0226: final accepted scenario source binding

Exactly one existing `project-metadata.cjs RAW_DIR PROJECTED_DIR` invocation and
one existing six-role/locale PHP metadata/configuration parser passed (1.107s
and0.318s). All effects joined before direct technical handoffs to owner1/0224
(`171c74dd-afda-43cf-a590-ed195cb737bc`) and lead
(`fa83197e-e654-4b1f-b122-5d28dd262ff2`). Owner1's coherent checks/history remain
lead-acceptance gated. No source/shared/Git mutation or raw capture occurred.

Raw0059 reuse was verified against all940 current and immutable producer files,
the exact scoped inventory, retained13-entry raw and20-entry auth manifests,
five locks, actual0060 packaged product/client and auth product source identities.
Profile, seed, dependency and raw source identities remain unchanged. Originals
and retained failures were preserved; no raw private values were printed.

Frozen `.gems/p2-0226/snapshot` contains the derived actual25 provenance sources
(20 scenario/registry files plus five producer helpers), complete26-file static
import closure including `mock/console.cjs`, actual19 auth HTML files and their
provenance, and the unchanged parser. The shared test was neither read nor a
projector input. Owner1's immutable assessment3f7811cd and accepted0220/21/22
receipts are bound in `snapshot-inputs.json`; current/snapshot hashes matched
before and after execution. The producer now records all eight changed scenario
hashes. The measured consumed union is unchanged from0060; all12 metadata
payloads match0208, and six descriptors match0060. These equalities establish
only their stated authoring scope.

Actual outputs are `snapshot/lib/mock/metadata` (12 payload files plus
provenance) and `snapshot/lib/mock/auth-views` (19 HTML files plus provenance).
`VPSADMIN_WEBUI_AUTH_SOURCE_ROOT` retains the actual `x89bjj5v…` product source;
UTC and both actual0060 locale archives were bound. Commands, executable hashes,
cwd/login:false, original exits, logs, full inventories and provenance are sealed
in ignored `.gems/p2-0226/final-receipt.json` SHA256
`2486beb0d41ffac7eac2aebed771acd49eea206d498492328b47c1b124bff9e5`.
Output manifest SHA256
`f3728b55d02817be246c0082772826784bf7e7919d67a247eb5e5ebbd669b83e`;
metadata provenance SHA256
`7eb36eb7eac709fb8e61232f89607ed3ec4121a459e2563388c7356347e0f8f1`.
Directories0700/files0600. This is authoring output, not fresh Nix preparation,
runtime/browser/backend success, or a replay of earlier passing domains.

## Fixture corrections 0220: two config writes and complete networking landing

Technical work is frozen and all source/test/PHP effects are joined. Direct
shared release to owner1/0221 was delivered as `b7337145-f55d-4c5e-86a3-b99bc640b179`;
lead received `fe7ae406-9126-4d01-a6f1-3657b40ba4c5`. Source is based on accepted
`9eaa09f0df4693372b407f6ba176e10af8aea650`, tree
`99a6f2c5a642a09c8b730f1c3d692579f49c1609`. No Git/index/history/hooks,
capture/projector/preparation, browser, guest or service action was performed.

Only the two assigned scenarios and shared unit test changed (+122/-5). Config
saves now model changed→restored PUTs; unchanged form submission has no API
write. Networking retains all 13 statistics under the actual `cluster`
namespace and adds one admin-only, empty-query/body `node.overview_list` read
with the explicit typed existing-node13 row. Original permissions, DNS/UserTop,
campaign state/counts, help111 and browser assertions remain intact.

| Final source | SHA256 | Bytes |
| --- | --- | ---: |
| `admin-cluster.cjs` | `db13f87519029708717e20172e9846367eb6fe6cc4be7f88631688c44aed2bbe` | 26496 |
| `networking-dns.cjs` | `17d1ba96dcebfad99df27278837040a4c3f16610f2176236ace990e5387cc6f1` | 33995 |
| `mock-session.test.cjs` | `83c782331da2c978511ab2ffbb8ce9305424f6bf288282c333275cd853396da4` | 162701 |

All three paths retain physical0644/inherited100644. The complete incoming
155691-byte `ce5d04a6…` shared prefix is byte-preserved; only two focused groups
were appended. Focused2/0 (385.586ms), syntax, added-line whitespace, modes and
exact owned overlay equality pass. No broad Node or locale-cycle replay.

Actual0060 product/PHP/HaveAPI consumers pass through the normal entrypoint,
real serializer, loginUser, session and CSRF handling with finite IPC transport.
Admin:16 PHP invocations/78 accepted calls, cancel/unchanged/changed/restored
writes0/0/1/1, three native302 Locations and returned save notifications, final
mode observe/full state restored, warning_limit5. Networking:3 PHP invocations/
14 accepted calls (login4, landing6, linked empty-campaign list4); the landing
includes two domain reads plus four shared/bootstrap calls, exact summary/node
table and sidebar. Both have zero warnings, stderr or rejected requests.
Actual Response decoding preserves the expected old-flat `Response.php:59`
failure and accepts all13 unchanged typed nested statistics without warnings.

Private failed harness attempts remain separate: fixed submitted session ID,
incorrect get_prev_url redirect observation, CGI argv capture, and prematurely
authenticated login metadata. The final driver follows actual regenerated
native session IDs without manual session contents; browser cookie-jar behavior
is not claimed. A retained-output check corrected its expected ARC rounding to
PHP's actual half-up0.13; no page was rerun for that correction. Startup151 is
separate; warning policy was not expanded. Original0062 HTTP status/first
exception remain unknown, monitorINCOMPLETE/nine failures remain unchanged,
and later campaign actions, fresh preparation and backend behavior are unproved.

Ignored immutable `.gems/p2-0220/final-receipt.json` SHA256
`ad714ba4c7533ba0f4018f23c13b0c7646d7d9f4f5effbda9e7877e7af3af36b`;
`source.diff` SHA256
`0253f253bcd10d83bc908cad2ca720374f825c8a785892bb3f57dc104a169a40`.
The packet retains frozen source, exact inputs, raw private results, failure
attempts and safe summaries. This fixture-only correction needs no product
documentation change; source comments and this record preserve its rationale.

## Diagnosis 0218: admin config order and networking cluster landing

Read-only diagnosis binds reviewed `9eaa09f0…` / `99a6f2c5…`, actual 0062 input
`09c3507c…`, the retained native record, current prepared source and packaged PHP.
No source, test, consumer, producer, service or runtime action ran.

| Failed interface / native offsets | Supported cause and smallest proposal |
| --- | --- |
| Admin-cluster changed save, spec328 / native3696–3722 | Unchanged-value POST and notification already passed at spec321–322. Product equality deliberately makes no API PUT; the fixture instead requires a same-value PUT before the changed PUT, causing the observed order rejection. Remove that invented mutation obligation; retain exactly one changed and one restored PUT in strict order, preserving all three browser POSTs, notices, choices, CSRF, state and assertions. |
| Networking campaign's admin cluster landing, spec352 / native1138–1187 | Ten preceding examples passed, including DNS and UserTop. Navigation fails with zero fixture rejections. Bound source shows flat full_stats data where the real descriptor/client requires response.cluster; the subsequent node overview action/route is also omitted locally. Propose the exact nested stats response plus a finite admin-only overview contract and typed existing-node row. Existing values/bounds/member/index/UserTop/DNS/campaign effects stay intact. |

The admin error-path help GET is secondary: the catch renders `sysconfig_save`,
which is absent from the finite footer tuples. Exact native query/body/header
bytes are unavailable; no positive-flow footer widening is proposed. Networking
HTTP status and exact first PHP exception remain **unknown**, never inferred as
500. Owner4 confirms no retained host returned-page/trace/screenshot/video/status
artifact; private schema excludes request query/body/header fields. No private
extraction or recorrelation occurred.

Cheapest later proof: complete real form/session/CSRF cancel→unchanged-save with
zero PUT→changed/restored saves with two strict PUTs and normal notices/returns;
then strict real decoder and complete cluster landing through its normal campaign
sidebar link, with typed stats/node DOM and exact finite request negatives. Stop
at the first new unsupported consumer gap. No proof ran here. Fresh 0060, pair
0061, ten earlier networking examples and eight passing 0062 scripts retain
their scopes; native_complete remains false and whole-operation reconciliation
belongs to owner4/lead.

Safe ignored receipt `.gems/p2-0218/diagnosis.json` SHA256
`80e077474b17021628fcc54455a61d9d96b17491dda0d0f3d05dad7efb3968bf`.
Direct architect final `6d5994fb` and lead technical `106a080e` preceded prose.
All owned effects joined; capacity released. Original failures and packets remain
intact. Lead owns sufficient design, source/proof/runtime releases; no automatic
next package.

## Canonical acceptance 0210: sealed, unrun

Minimal successor to frozen 0196 binds accepted HEAD `9eaa09f0…` / tree
`99a6f2c5…` after DIRECT owner1 0209 handoff and explicit lead acceptance.
Authoritative source contract `10aed945…` supplies exactly 32 guards:
29 prepared and 3 outer inputs, retaining all old 29 names. Additions are
`mock-auth.test.cjs` and the storage/users-admin specs. Canonical artifact guards
retain the strict union of owner1's 831 inputs and older canonical aliases
(865 keys), without dropping checks or changing schema/locks/policy.

| Sealed artifact under `.gems/p2-0210` | SHA256 |
| --- | --- |
| acceptance.sh | `1492b2d58707fbf35fde70eeb2067d348bc7047a19eccec15da1b442124e51e0` |
| recipe-receipt.json | `d25c718e595949207356c8c17cf157051734b75c9b954eb5776d224ce74a9f74` |
| source-contract.json | `92906326ee35c38ef5fe3f73cae0ad2bdc7037d2e6aa28c0dfccf6911d1eadfa` |

All 13 helper bytes are unchanged. Normalizing exact identity/path/map bindings
reproduces the rest of 0196 byte for byte. Cached Bash syntax, eight embedded
Python AST checks and nine supplied-contract negatives pass. No actual source/
Git guard, helper, consumer, projection, capture, Nix or runtime execution.

The recipe retains 18 strict consumers, 16 primary plus 2 auxiliary receipts,
strict payload inventories of 19 HTML and 12 metadata files, actual PHP/native
Czech+English and both locale variables, UTC before consumers/imports, original
exit/FD capture/finalizer behavior and all three retained roots. Future full
three-file Node count/version/executable is measured, not imported from 0209.
Exact argv/cwd/nonlogin environment and log/status/root paths are in the receipt.
Future `.gems/p2-0210-acceptance` was neither inspected nor created; 0208 authoring
metadata/page proof is not fresh preparation or output equivalence.

All effects joined; authoring window and capacity released. DIRECT owner4 0211
handoff `7972b21b` (technical-hash spelling clarified in `bb206e25`) and lead
technical terminal `a2c22625` preceded prose. Original 0196 and all old packets
remain intact. Lead owns affected review and separate preparation/runtime
release; no automatic next command.

## UserTop 0208: source and authoring proofs frozen

The exact admin-only UserTop declaration and strict GET route are implemented
in `networking-dns.cjs` (`460ef3af…`). Two focused groups are appended to the
shared test (`afac0882…`, 153590 bytes), preserving every incoming 147643 byte
of `9458a55b…`. Both files retain mode 0644. The complete DNS branch is byte-
preserved; original accounting index/member/state contracts remain intact.

Fresh-instance request guards/typed positive/excess-second-call controls pass
1/0 in 314ms; captured custom-action/member-index projection controls pass 1/0
in 316ms. Syntax, added-line whitespace and modes pass. Negatives test guards
before exhaustion. No broad Node or locale replay.

Lead-owned capture 0059 completed once after prerequisite restoration 0058;
failed 0057 stays separate. All capture exits are 0 and children joined. Its
13-entry raw manifest is
`bcc9764b67698822aaaf9d87682dc101483bf60e24ae04a544b04d82e5e3da2b`;
20-entry auth manifest is
`58d3fe0606446e904732086edd49bde5303b88f03e0c6786b2c70851fc037f3a`.
Raw authority remains the bound 940 producer inputs, not final prepared identity.

After owner0's DIRECT post-correction auth source freeze `4cb6ece2…` /
`86a8898a…`, one existing-projector pass and one real PHP six-role/locale parser
pass succeeded. The 45-source snapshot binds actual auth-source and the final
scenario union; shared tests are not projector inputs. Derived authoring metadata
is private and separate from raw capture, with provenance SHA256
`b7ba4d86a1f7b91c1f688d4fb6aab85ed56207f589ebd45aee4729e2a4b31423`.
No capture/DB repeat or final preparation equivalence.

The complete strict actual admin page passes one PHP invocation / four GETs:
three filter lists and one UserTop. The real parent HaveAPI serializer runs to
Httpful's existing callback before curl initialization. Its emitted path, exact
four-key query, admin credential and empty body pass; actual filter options,
heading, typed table, member link, 2026/11 and 1/2/3 KiB cells pass. Consumer
warnings, rejections, mutations and state changes are zero. The 255-byte startup
pagination151 deprecation is byte-equal to the original baseline and separately
labelled. Original false-Action failure/native HTTP-status unknown remain intact.

Final receipt `.gems/p2-0208/implementation/final-receipt.json` SHA256
`db4f52d4636d53b36c66360cc3577c2e21285dafe4956c9167eddeba84a9da9d`;
exact two-path diff SHA256
`2da24945b7a36a3f60bbdc450177fb473380a82302d9b38134b7e7acce20ac5c`.
All effects joined; source/shared ownership and capacity released. DIRECT final
shared handoff `6cc5dbf5` to owner0 and technical lead report `90d13580` preceded
prose. Owner0 is the sole preauthorized successor for its revoke regression.
Original capture/recipe/proposal/failed packets remain immutable. Lead owns
acceptance/history/review/publication and fresh preparation/runtime; no browser,
backend-authorization or new prepared-output claim, no automatic next package.

## Fixture corrections 0204: DNS ownership and payment presence frozen

Exactly two one-line scenario additions against `955c6342…` / `5ff181f7…`:
only named DNS zone 916 becomes `user:null,user_id:null`, retaining every record
owner and all other zones; self-service adds local `user_payment:[]`, retaining
the real resource with no actions or added routes/permissions. Two focused groups
are appended after the entire incoming 114262-byte shared-test prefix
(`7d1e8809…`), with no predecessor edits. Three owned files remain mode 0644.

Focused actual-dispatch controls pass 2/0 in 324ms; syntax, added-line whitespace
and modes pass. They retain strict requests, original finite bounds, role/list
semantics, forbidden finance/DNS mutations and unchanged counts/state. The first
test failure is preserved: its assertion incorrectly expected derived `user_id`
on the wire; the correction follows the existing serializer.

Complete actual 0054-compatible DNS consumers pass eight invocations / 20 GETs:
admin zone 916 new-record and record 1005 edit expose one User input each, with
edit value 2. Admin-owned, member-owned and member-unowned forms keep it absent.
Typed fields, record TTL/content and retained ownership pass; consumer warnings,
rejections and state changes are zero. The unchanged startup pagination151
deprecation is recorded separately.

The accepted 0202 same-session payment profile→returned-link→instructions proof
is reused through exact source/definition/callable, input-description,
product/client/metadata/helper and session/link equivalence. Its 5+2 GETs retain
two profile links, instructions count 1, zero rejections/mutations, only known
profile103/125 warnings and zero target consumer warnings. No unchanged PHP or
locale replay; no fresh preparation/browser claim.

Final receipt `.gems/p2-0204/final-receipt.json` SHA256
`bfbc9eb8718e1e66896feb8807981aee43a86c46e56ca4b3458e01aaeaa735be`;
exact three-path diff SHA256
`d5e392a56275494a95d322de9d95f64ea7574953ea34b6bc4df8dddf1d6c84e6`.
All effects joined and source/shared-test ownership explicitly released directly
to lead in `e4e53e7b` before prose. Missing user_top remains held: the old metadata
is a consumed-action union projection, so absence does not prove a raw API
capture/producer defect. Original failures and packets remain intact. Lead owns
acceptance/history/review and future preparation/runtime; no next task inferred.

## Diagnosis 0202: networking/DNS and self-service boundaries

Bounded diagnosis against HEAD `955c6342…` / tree `5ff181f7…` and accepted 0054
immutable suite/product/PHP/client inputs is technically terminal. Native 0056
remains 14 failed / three passed; accepted 0054/0055 retain their scoped results.
All isolated consumer and communication effects joined; capacity released.

| Completed failure / evidence offset | Demonstrated cause and actual consumer evidence | Smallest next boundary |
| --- | --- | --- |
| Networking admin `user_top`: native line 3402 / spec line 314 | Native response-code failure does not establish HTTP 500. The frozen admin descriptor has accounting `index` only. Complete exact admin page stops at `pagination.lib.php:151`, called from `page_networking.php:482`: Action expected, false supplied; zero API calls/rejections. | Authoritative captured-action/producer disposition for declared UserTop before deriving its emitted query/output and finite admin response. Native HTTP status/server exception remain unknown; no index alias. |
| Admin DNS record-user input: native line 3342 / spec line 404 | `showDnsRecordUser` requires admin and an unowned zone; named zone 916 is owned by user 2. Complete zone/new-record and record 1005 edit consumers make 4+1 GETs, with no user input, warnings or rejections. | Proposed only zone 916 `user:null,user_id:null`; record ownership and other zones stay intact. Candidate not executed. Later proof needs admin positives plus owned-zone/member negatives and existing list/role semantics. |
| Self-service payment link: native line 2237 / spec line 384 | `payments_enabled()` tests resource presence. Frozen member metadata contains `user_payment`, omitted by the scenario projection. Presence-only private `user_payment:[]` uses the real captured resource with empty actions. Complete same-session profile→returned instructions link makes 5+2 GETs; two links, instructions count 1, rejected 0, zero mutation. | Local presence-only projection candidate; retain empty action map, forbidden admin-finance controls and existing routes. No payment collection request or added permission. Browser visibility remains unproved. |

The payment profile observation retains only the explicitly authorized native
`page_adminm.php:103/125` warnings; instructions have zero consumer warnings.
The existing pagination line 151 startup deprecation is recorded separately. No warning
suppression or strict-warning success is claimed. The initial independent-session
target proof remains reachability-only; the later actual same-session flow is
separately preserved.

Earlier PTR/primary-zone proofs omitted admin user_top and the conditional
record-user control. Earlier profile/MFA/timezone proofs omitted the payment
resource gate and followed link. Complete rendering alone did not establish
those DOM conditions. Canonical consumers and 0055 are not whole-page/browser
coverage.

Safe ignored receipt `.gems/p2-0202/diagnosis.json` SHA256
`aa13f89b05d5bc9dfc3bda4c26b5c3b7a34f02b202486de39fac4d0d0e75f23b`
binds inputs, source offsets and actual proof limits. Decisive facts and receipt
were sent directly to architect 0199 and lead; technical terminal `49c03c35`
preceded this prose. No source/helper/spec/test edit, preparation, browser or
service action; all original packets and failed proofs remain intact. Lead owns
correction release; no automatic next package.

## Preparation authoring0196: corrected0195 identity sealed, unrun

Final technical terminal/all authoring, syntax, supplied-contract controls and
communication effects joined before prose; window/capacity released. The direct
0195 interface and lead identity acceptance preceded dependent binding:
HEAD`955c6342c982a47513bda6ba1fd340e957835bf0`,
tree`5ff181f7138de516246eea2db4aa4bb0830cc084`, base9b91,
contract`69b58162…`, map`f1c87363…`, technical receipt`418d7a60…`.

One ignored `.gems/p2-0196` successor is frozen/runnable but **unrun**:

| Artifact | SHA256 |
| --- | --- |
| acceptance.sh | `ddc79a9ba8a28ed941c927cb572563db2eb7be6dd2647f6bd87c11c77ef82560` |
| recipe-receipt.json | `2a8f1caf5167de25e6d439ff85d6866d057fdd53ffd16dd7330854f018192ec0` |
| source-contract.json | `9b2ae611b4b745ce59dc65ca972df581f3880848eb7e74df475dc26d6a648ba6` |

The sole declared-source addition is `scenarios/index.cjs`, giving29 guards:
26 prepared members and three repository-only inputs. All old28 names, five
current locks/API2fe, policy51040/schema1, raw13 and protected inputs remain;
120 named refs are bound. Other changes are exact identity/map/hash/local-path/
provenance bindings. Normalizing these reproduces0190's entire recipe byte for
byte; all13 helper bytes are unchanged. Cached Bash syntax/eight embedded Python
AST checks pass. Six focused supplied-contract negatives pass, including missing
or wrong index guard and incorrect prepared classification. No actual source/Git
guard or helper/test/consumer execution.

The same18 strict consumers,16 primary+two auxiliary receipts, full actual PHP/
native Czech+English locale, both archive variables, fresh owned session, current
closure/provenance and current-output contracts remain. Future full three-file
Node TAP count/version/executable is measured, not copied from older results.
Exact future argv uses the pinned Bash, `--noprofile --norc`, this worktree's
`.gems/p2-0196/acceptance.sh` and the HEAD above, CWD this vpsadmin worktree,
`login:false`; the receipt contains all literal arguments.

Future `.gems/p2-0196-acceptance` was neither inspected nor created. Early
0700/0600 FD `operation.log`, `original-exit.txt`, `finalizer-status.json`,
suite/kernel/fixture roots and retention, original/finalizer status distinction
and UTC-before-consumers semantics are unchanged. No EXIT root disposal or old
output/prepared equivalence. Original0051/0052/0053/0190/0191 and0194 evidence
remain intact. Direct owner4/current0197 seal`bd5c54fd` and lead terminal
report`0468c4c0` preceded prose. No pending placeholder/hash edit, source/Git,
Nix/build/root, preparation, guest/browser/runtime or cleanup action. Lead owns
publication and fresh acceptance; no automatic next package/run.

## Review remediation0194: transaction identity boundary frozen

R0192-I1's local fixture correction is implemented against HEAD`5b458f25…`/
tree`0338271d…`, following the complete0193 brief and accepted registration
addendum. All source/check/PHP/communication effects joined before prose;
exclusive source/shared-test window and capacity released directly to
owner0/0195 in`b2c19c49`. Lead acceptance still gates owner0's history/hooks.

The local resolver now uses the session's Bearer-first precedence and accepts
only authored admin1/member2. All13 owning chain/transaction reads validate
identity before accepted counts, and wire copies use the same resolved role.
The transactions-only registration composes once and attaches that existing
pure guard to the existing shared sidebar, closing the exact limit10 overlap.
No resolver export, shared callback/interface, shadow route, engine/session,
product, metadata or spec change. Rows, EN/CS labels, numeric language sequence,
chain-ID matching, query/body/count/state contracts and type input stay intact.

Exactly three paths changed (+169/-7, all100644): `transactions.cjs`,
`scenarios/index.cjs`, and `mock-session.test.cjs` under the existing WebUI lib.
All predecessor tests remain except valid member headers on four existing
method/query/body negatives; two focused identity groups were appended.
Initial affected role/locale-readback/matrix controls PASS3/0 (809ms). Final
production-factory controls PASS2/0 (916ms):21 credential cases cover all13
owning reads and the exact sidebar overlap, including session metadata/current
precedence, no payload/count/state effect on rejection, both transports and
known conflicts. Ordinary dispatches reach owning80 then empty sidebar400;
the next request rejects, and invalid identities also reject while fallback
is eligible. Three touched syntax/whitespace/mode checks pass.

Complete actual EN member811 and admin811 details pass with three accepted PHP
calls each, real emitted authorization checked, zero consumer warnings and zero
rejections. Existing pagination151 startup deprecation is retained separately.
The registration-only extension leaves these consumed detail routes unchanged;
the accepted proofs were retained without replay. No unchanged locale cycles,
full Node campaign or browser/preparation run. Compatible0051 overlays remain
scoped evidence, not fresh prepared/browser or production API authorization proof.

Safe final receipt `.gems/p2-0194/final-receipt.json` SHA256
`ac40f59550ff53596314c80b45ed3a9bfa028bf485a649c177d71f75c5e4434f`
binds full three-path hashes/modes and input/proof inventory. Diff SHA256
`131f06fd93ccaac42e8b4013a3eefb40a1be25a4d78749c841886ff2152990dd`.
The newly guarded index is the sole inventory addition for later0195:
29guards=26 prepared+three repository-only, preserving all old guards/locks/
policy/helpers/18 consumers. Original0186/0190/0191 and all retained proofs stay
intact. Technical report`bb1cf5dd` preceded prose. No Git/index/history/hooks,
Nix, root, guest, runtime or cleanup action; lead owns finding closure,
publication and fresh acceptance. No automatic next package.

## Preparation authoring0190: accepted0189 binding sealed, unrun

Final technical terminal/all authoring, syntax, pure-control and communication
effects joined before prose; window/capacity released. Lead accepted owner0's
direct0189 immutable HEAD`5b458f2579937f0050e779a7226caa9357d14aad`,
tree`0338271dbc10dbb5321b7af381700934fa656b98`, base9b91, contract`d1a7136d…`
and map`5f42407b…`. Exactly28 guards remain25 prepared members plus three
repository-only wrapper/inventory/selector inputs; five current locks/API2fe,
policy51040/version+schema1 and111 named refs are bound. No moving source/Git
read or output/prepared reuse was used for authoring.

One ignored `.gems/p2-0190` successor is frozen/runnable but **unrun**:

| Artifact | SHA256 |
| --- | --- |
| acceptance.sh | `c6c5672f38f8d948c93efb89aa7219b9d9a3d941f4623e89b0e035b78246f8e7` |
| recipe-receipt.json | `73b6b87d90b1baaa0c93317a8c8bb9e9c8f5e0deb37b865297632bb231a3105f` |
| source-contract.json | `dac3faad6e820feea2b6e22c96669fc6a7a2b8e01a3fd00dbe56bf494b5ce6e6` |

Only exact identity/map/hash/local-path/provenance bindings change. Normalizing
those changes reproduces0178's entire recipe byte-for-byte; all13 helpers are
unchanged. Cached Bash syntax/eight embedded Python AST checks and six focused
supplied-contract authoring negatives pass. No actual source guard, helper,
test, Node campaign, Nix/build, root, service, guest or runtime invocation.

The same16 primary+two auxiliary receipts,18 strict consumer obligations,
full actual PHP/native Czech/English locale checks and current-output schema
remain. The future full three-file Node TAP count/version/executable is measured,
never copied from0051's67. Fresh actual suite/fixture/product/PHP/locale/dependency/
manifest/source binding is required. Scoped0186 consumer evidence remains quick
overlay evidence. Original0178/0051/0052/0053/0186 packets stay unchanged.

Future `login:false` argv is the pinned Bash from0178, `--noprofile --norc`, this
worktree's `.gems/p2-0190/acceptance.sh`, and the exact HEAD above; CWD is this
initiative's vpsadmin worktree. The receipt gives the complete literal argv.
Future `.gems/p2-0190-acceptance` was neither inspected nor created. Its same
0700/0600 early FD `operation.log`, `original-exit.txt`, `finalizer-status.json`,
named suite/kernel/fixture roots, retention, original/finalizer status distinction
and UTC-before-consumers contract are preserved, with no EXIT root disposal.

Direct sealed handoff`bcbac6e8` reached owner4/current0191 before lead terminal
report`bd475a3f` and this prose. No pending code/hash edit or stop placeholder.
Lead owns complete committed-batch review/publication and fresh preparation/
runtime release; this authoring seal proves no new preparation or browser pass.

## Fixture corrections0186: source frozen and consumer evidence joined

Final technical terminal/all owned effects joined before tracking prose;
capacity released. Baseline `a6a7a400…`/tree`6c063fb5…`. Exactly three allocated
scenarios plus the shared session test changed (+255/-8, all100644):
`networking-dns.cjs`, `users-self-service.cjs`, `transactions.cjs` and
`mock-session.test.cjs`. No product, metadata, permission, helper, registry,
spec, dependency or migration change.

The corrections add the exact PTR include and DNS member-only finite VPS
selector601–608; strict empty/count MFA shapes with state-derived counts and
four own-identity no-device reads for tip21/22; ordered numeric transaction
language writes2/1/2/1 with four owning shows; explicit member wire exclusions
and finite EN/CS concern labels. Canonical/admin rows, input type filter,
method/query/body/state/order/count and privacy assertions remain intact.

Owner0's direct0185 release/hash`4b93…` preceded the shared-test write. Its entire
test prefix is byte-preserved, with five appended0186 groups. Focused actual
dispatch checks PASS5/0 (577ms); the strengthened owning-show assertion then
PASS1/0 (244ms). Four cached Node syntax/own whitespace/mode checks pass.
No unchanged67Node replay. Shared test final SHA`b041ddae…` and all source/check
effects were released directly to owner0 in`b8080cd0`; owner3 follows owner0's
necessary follow-up release. Remaining profile observation used immutable owned
overlays without retaining the source window.

Compatible0051 actual product/client/PHP/suite/archive inputs, UTC and strict
Scenario transport proved six complete PTR forms, two complete DNS forms
(member selector/empty option0, admin text field/zero selector calls), nine
stateful MFA helper invocations, and five complete transaction member/admin
candidate renderers after reproducing the baseline member810 failure. The
released fixture then completed two actual CS→EN cycles in11 invocations with
CSRF/session, metadata reload, numeric writes, redirects, localized list/detail/
dashboard output and EN restoration. These consumers have zero rejections and
zero consumer warnings; the existing pagination151 startup deprecation is
retained separately. Dashboard browser AJAX remains unproved here.

Complete profiles2/21/22 were separately observed under lead-approved normal
E_ALL handling: five accepted PHP calls each, correct `edit_personal`, MFA Off,
base counts0/1 and both tip counts0/0, SET timezone Europe/Prague and other
profiles at server-default UTC. Each retains native warnings at page_adminm103
(missing member input descriptor `object_state`) and125 (privilege-map key1).
The original strict failure and first normal stopping result remain preserved.
This is normal-behavior evidence with known warnings, not warning-clean success.

Safe final receipt `.gems/p2-0186/final-receipt.json` SHA256
`63d9e0159572390688660ee24fad12fd82675d9eafd0beefeccc9ff3892bc51f`
binds full source/input/proof hashes. Source freeze SHA`a7ed45fd…`, diff
SHA`5e1b838d…`. The receipt explicitly discloses that the provisional first
locale-stop result filename was reused; its compact reconstruction and prior
primary-failure report remain, without claiming original probe-byte retention.
All original0051/0052/0053/frozen packets and13 helpers are unchanged. No Git,
history, hooks, fresh preparation or browser/runtime campaign. Lead owns final
batching, committed review and fresh rooted acceptance; no automatic next work.

## Completed-failure diagnosis0181: operation0053 remains lead-owned

Technical terminal and all owned read/receipt/communication effects joined before
this prose; capacity released. Source `a6a7a400…`/tree`6c063fb5…` unchanged.
Only seven supplied completed failures were diagnosed. Latest lead status still
has command20385 running; its premature terminal slot remains **INCOMPLETE**,
not native completion. No runner polling or whole-operation accounting performed.

Offsets below are lines in the already-completed native `test-runner.log`
sections. Unvisited minima after the first failure are downstream observations.

| Completed script/group | Earliest evidence and supported category | Smallest owning correction/proof boundary |
| --- | --- | --- |
| auth | 317–361: login fails; `auth.languages` GET maximum8 exhausted, count8/rejected1. | Architect0182 owns complete source-flow language budget and actual login proof; no count inferred from favicon allowance. |
| vps-user-ops / admin-ops / admin-core | 1170–1189 /1920–1939 /2612–2631: step2 location12 absent; each `resources-2` query rejection. Product requests includes`cluster_resource`; fixture permits only `environment,cluster_resource`. | Exact shared resource-query contract and complete actual wizard renderer; preserve bounds/state. |
| networking-dns: PTR | 1566–1588: host807 PTR form absent; `host-807` query rejection. Product uses exact includes`ip_address__network,ip_address__network_interface__vps`, omitted from fixture variants. | Add demonstrated exact variant; faithful real PTR form and strict negatives. |
| networking-dns: primary zone | 1516/1531: form HTTP failure, rejected0. Resource seed selector invokes `vps#index`; actual user metadata contains it but fixture projects show only. | Consumed action plus exact finite selector/rows, complete real primary-zone form proof. |
| users-self-service | 2266–2287: profile form absent; two unknown route GETs, then `totp-list` query rejection. Product uses enabled=true/limit0/meta.count=true; fixture expects empty query. | Typed filtered total counts and complete profile renderer. Adjacent passkey mismatch is source-supported, not a fourth observed rejection. Two route identities require owner4/lead bound safe facts. |
| transactions: detail | 682–704/737–754: USER chain content/HTTP failure, rejected0. USER metadata omits user while fixture emits it and renderer unconditionally reads user_id/user.login. | Complete real USER renderer proof before role-aware product/fixture correction. Exact FPM exception unretained; never grant admin fields to pass. |
| transactions: locale | 785–797/834–847: EN cleanup timeout can mask initial CS/body error. Source omits consumed language index/user update and typed language PUT/state persistence. | Complete real Lang.change/return renderer for authored CS/EN cycles; retain cleanup/assertions. Four intended writes are source-derived, not measured browser calls. |

0053 captured input SHA`82f54d66…` equals0051 saved webui.json, binding actual
suite`5qm42…`, fixture`b7pgh…`, product`qi3bz…` and PHP`cc1v…`. Accepted0051's
67Node/full real PHP+locale/current closure proof and0052 support+incident+parent
success/private binding retain their scope; neither certifies these browser
failures. Supplied jumpto/userns passes preserved without rediagnosis. Actual
serialized boolean spelling remains unestablished; only PHP arguments were read.

Safe ignored receipt `.gems/p2-0181/diagnosis.json` SHA256
`dccca65ae5dc347784b99c90ea80fe166be76487b939477457dafbbe7595ba4b`,
dir0700/file0600, retains offsets/source seams/limits without private payloads.
Decisive facts reached lead and architect0182 directly. No source, test, helper,
preparation, runtime or history change; no rerun/probe/private extraction. Lead
owns further design/source release, private dependencies and0053 reconciliation.

## Preparation authoring0178: new prepared-source guards sealed, unrun

Final technical freeze/all authoring/syntax/pure-control/peer communication effects
joined before tracking prose; authoring window/capacity released. Retained live
roster Sol/xhigh/workspace_write confirmed; unchanged procedures/full0176 reused.
Only13 exact helper copies preceded owner0's direct0177 handoff; final recipe,
contract and runnable freeze waited for that immutable identity. One ignored
`.gems/p2-0178` successor is frozen/runnable but **unrun**, no pending hash/code
edit or stop placeholder.

Canonical `acceptance.sh` SHA256
`e3aaef3db512efce7e2a22857e1d30d5d8b50a918bbe3b0f338b69c60e041783`;
`recipe-receipt.json` SHA256
`0832af8177870d3e3fff92a7fc6890b8053f8ebd3f52c3fb532e91faefe835f8`;
`source-contract.json` SHA256
`25cee23341836086471f4adc23fa785335c35a94d392435bd14a3491779ff851`.
Receipt catalogs13 unchanged helper hashes,18 semantic receipt paths/schema,
full guard partition/environment/root/capture contracts. Future `login:false`
command, CWD this initiative's vpsadmin worktree:

```sh
/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash \
  --noprofile --norc \
  /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin/.gems/p2-0178/acceptance.sh \
  a6a7a4005e2cd02daf7b04935810ddc4c94ba62c
```

Direct0177 map`42f2b713…`/contract`43eb462a…` bind HEAD`a6a7a400…`,
tree`6c063fb5…`, base9b91/current five locks/API only2fe/policy5104/version+schema1.
Established dynamic dictionary handles28 guards:25 prepared members plus exactly
three repository-only wrapper/inventory/selector inputs; selector100755, other27
100644. No interface/framework/schema expansion. Named owned maps only; no global
refs/mutable receipt freeze. `recipe-changes.diff` SHA`7f816140…` limits change
to current guards/maps/local paths/provenance.

All13 helper bytes/18 semantic receipts, strict API/method/query/body/minmax/state
assertions and full real PHP/locale consumers unchanged0164. Baseline12/75/
support-only178/member6/52plus7setup; combined18/127/134dispatches/126PHP/8setup/
9owners/6changes retained. Future full-three-file Node count/version is measured,
never copied61. Same canonical UTC before first PHP/Node/import, both locale
archive variables/native gettext, source/dependency/manifests/closure/no-fallback
and root/capture/status lifetime under new `.gems/p2-0178-acceptance` prefix.
That future prefix was not read/resolved/created; old roots/18 receipts remain
immutable. Whole-input and prepared reuse are false; new suite/actual fixture/
current output/consumers require fresh acceptance, never0044/0048/0170 identity.

Cached Bash syntax/eight Python AST fragments and six minimal supplied-contract
negative controls PASS; unrelated simulated ref ignored. EmbeddedJS/helpers and
normalized remaining recipe semantics are byte-identical0164;19 semantic receipt
groups preserved. Syntax receipt SHA`9f603bd8…`, controls`4ce8e22b…`,
origin`5d0c7a63…`. No actual Git guard/moving source/Git/index/ref/Nix/helper/
consumer/root/runtime/future-output action or unchanged broad campaign occurred.
Owner4 direct seal`912fb882…` and lead terminal`90cb5efc…` confirmed. Lead owns
acceptance/affected committed review/publication/fresh preparation/runtime; actual
new output/private binding/browser proof and cost/cache uncertainty remain.
No operation or next package queued; concrete correction ownership retained.

## Source/quick0175 + accepted0176: finite icon contracts for20 factories

Final technical freeze/all source/check/direct-handoff effects joined before
tracking prose; exclusive source window explicitly released to owner0/0177,
capacity released. Saved live roster Sol/xhigh/workspace_write confirmed; full
0174/0176 briefs and safe0173 diagnosis`dc7a7351…` read. Lead explicitly extended
the same0175 window after accepting the stable three-path candidate. No final
source edit/reapply/check remains; no automatic next package.

Exactly21 source paths, all100644, frozen on supplied base`0005bb367f79…`/
tree`9a52ead8…`. Full accepted path/hash/mode inventory is in ignored
`.gems/p2-0175/final-receipt.json` SHA256
`120a93899a0434070cd9c9053bcc68bac92fdefd56bc28d9938b29f583e1b0be`;
`combined.diff` SHA256
`438a8737ecad7200b92be045db7daade340d965df2acf9ac2750a4454b07edf9`.
Shared session SHA`be0a0d5d…`, support`ecd5d0ce…`, shared test`5d128a9e…`.
Owner0 direct final seal`171c5c6e…` and lead technical freeze`2cc3f20a…`
confirmed. Owner0's preauthorized normal-hook history follows this seal; no
Git/index/ref/history/hooks action was performed by owner2.

Shared static seam adds only optional supplied positive-safe-integer
`session.faviconMax`; absent means no route. Exact GET `/favicon.ico`, query{},
parsed body null plus empty rawBody, min0/maxconfigured returns404, empty body,
`text/plain; charset=utf-8`. Literal allowances follow accepted0176: admin-cluster13,
auth31, incident2, jumpto4, misc5, navigation6, networking11/DNS4, security18,
storage3, support8, transactions5, userns3, users-admin6, self-service13,
VPS admin-core3/admin-ops6/lifecycle3/user-core4/user-ops2. Networking's separate
returns and all five concrete VPS definitions own their values; shared frame,
default, registry and specs are unchanged. These are source-derived optional
auth-document budgets, not historical endpoint/caller or fetch-scheduling proof.

Initial accepted four direct-source actualScenario groups PASS4/FAIL0 in261ms:
exact response/zerooptional obligation/eight genuine positives/ninth maximum599,
strict method/path/query/body including JSONnull/unknownAPI, absent opt-in and
invalid settings. Shared interface/support and these test bodies stayed byte-
unchanged; passing controls were reused once without replay. Extension's actual
registry20factory dispatch and networking/DNS independence PASS2/FAIL0 in486ms:
150 genuine budget404s,20 excess599s, two isolation calls; unrelated missing
obligations, domain state and API counts preserved without counter assignment.
Shared frame lacks a default; every concrete VPS factory is covered.

Extension tests use copied compatible preparedlib8rv plus exact21 candidate
overlays; immediate engine/metadata/accounts/http/registry equal current source.
`focused-input-receipt.json` records hashes. This is compatible focused evidence,
not fresh prepared output equivalence. All21 syntax/owned-diff whitespace/modes
PASS. Only authorized21 tracked paths changed; all API/role/action/header/query/
body/order/count/state/redaction/private capture logic and original packets/
helpers/recipes/private evidence remain. No Nix/eval/build/install/root/realprepared
recipe/service/guest/browser/runtime action or broad replay occurred.

Initial accepted candidate/diff/receipt remain intact. New source is inside the
prepared fileset: normal history/hooks, affected independent review/publication,
new rootedUTC suite/actual fixture/complete consumer binding, then affectedtwo/
remaining17/hosted qualification remain pending under lead authority. Old0044/
0048 cannot certify changed preparation inputs; native failures/historical
support8/incident2 unknowns remain unchanged. No readiness/browser/private-binding
or fresh-output success claim follows from these focused checks.

## Completed incident0045 diagnosis0166: verification GET gap, private capture unavailable

Bounded incident-only diagnosis terminal/all owned reads and peer communication
joined before tracking prose; capacity released after report. Retained live roster
Sol/xhigh/workspace_write confirmed, current guidance reused. Current published
c5d4/tree47d7/frozen0164/0165 unchanged. No source/artifact/launcher/Git/index/ref
mutation, helper/test/selector/adapter/list/Nix/eval/build/install/root/guest/
browser/runtime action, rerun/cleanup/cancellation or watcher takeover. Initial
bounded snapshot incidentally contained later terminal files/lines; no subsequent
parent/support polling or support diagnosis was performed. Lead supplied final
0045INCOMPLETE; owner4 retains support/private/accounting0167.

First reported incident failure is completed `test-runner.log:2069`, afterAll
verification, within incident interval1805–2098. Actual journey17–27 verifies
after the test; controller189–203 distinguishes strict verification, reset and
private capture errors. Safe actual diagnostic: missing[], rejected2, ordinals1/2,
dispatch/route/GET, candidates[], omissions0. Separate generic second verify
error maps to `Private fixture capture incomplete` at controller202; it is not a
third rejected call. No reset/disposal or browserbody assertion failure is
reported. Final authored CS policies/ENswitch/logout precede this hook; no whole
journey PASS or per-navigation trace proof is claimed. Earlier negative
`fixtureResult` output belongs to Node unit cases, not these browser rejections.

Native incident event was read as one complete JSON snapshot under its `.tmp`
filename, not assumed final by name: attempt0/successfalse/script131.937759854s,
example101.32s, inputSHA`3fc3ec73…`; snapshot SHA`063e00f6…`. Captured native
input is byte-equal0044's saved WebUI configuration, naming suite8rv/fixture rzkl;
seven actual prepared source hashes match immutable0164 contract.0044 current
output SHA`ce5e74999fd1a72d427378d0d916b77498a8daae19f59eb4e1606b09c8479d98`
binds61Node/12baseline75/support-only178 plus member6/52/separate7setup,
combined18/127/134dispatches/126PHP/8setup/9owners/6changes hostPHP/locale/closure
scope. Guest setup also reports six role/locale packagedPHP parsing passed.
These proofs do not cover every browser-originated API request or private transfer.

Incident private host receipt/captureline1808 is unavailable, binding/diagnostic
false; no host private-copy path was established. The twoGET endpoints, query and
time within the browser journey remain unknown. Guest-relative trace/error-context
references do not prove host exports. No raw request/body/token/session/path
fingerprint or private payload was copied into this record or ignored diagnosis.

Smallest supported correction boundary is capture/evidence: owner4's already-
assigned0167 reconciliation must establish endpoint-bearing private evidence or
the concrete capture/export failure before any domain route correction. No
speculative endpoint, method/query/count relaxation, historical2GET equivalence,
unchanged rerun or new framework is justified. Later exact strict consumer check
requires identified endpoint and separate release; no correction authored here.

Compact ignored `.gems/p2-0166/diagnosis.json` SHA256
`db2b4d580c22d3f580d2d433d6c7a17c88d15d90e31e1f2a5c3bb6444028928e`
binds incident snapshot/input/preflight/source seams and limits. Owner4 factual
handoff`c0a6de07…` confirmed; no new work allocated. Technical lead report
`cc4836fb…` delivery was unconfirmed after retries; final disposition
`267f1c61…` was confirmed after the tracking update.
No automatic next package or guest/browser success follows.

## Preparation authoring0164: UTC consumer environment sealed, unrun

Technical terminal/all authoring/pure-control/peer communication effects joined
before tracking prose; capacity released after final report. Full design0163 read,
retained roster Sol/xhigh/workspace_write confirmed; applicable unchanged guidance
reused. One ignored `.gems/p2-0164` successor of immutable0160 is frozen/runnable
but **unrun**, with no pending hash/code edit or stop placeholder.

Canonical `acceptance.sh` SHA256
`cdda33644d9156934ebe6d1bde18d6a7ba17fd5dedc2d9e57c51840d7fc78ca8`;
`recipe-receipt.json` SHA256
`f3b6a375d4278de1c7c29ba17b243dc79407992834c180f59098595dd0c632fe`;
`source-contract.json` SHA256
`6da3d23cde3a01169ae297bfec76e13e93c175e7720ef1cb0276719af95847f5`.
Receipt catalogs13 unchanged helper hashes,18 semantic receipt paths/schema,
environment/root/capture contracts and exact future command/CWD/login:false:

```sh
/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash \
  --noprofile --norc \
  /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin/.gems/p2-0164/acceptance.sh \
  c5d4b6c15f3f6ea3131796db94cea155034ade8c
```

CWD is this initiative's vpsadmin worktree. Future prefix
`.gems/p2-0164-acceptance` is unaccessed/uncreated. Same owner2 roots/log/original-
exit/five-field finalizer contracts move only to that prefix; lifetime through
two/17/accounting/diagnosis and separate disposal authority remain unchanged.
Sourcec5d4/tree47d7/current five locks/policy5104/ten source guards unchanged.
Original0160 packet bytes and0042/0161 receipts/root links are untouched.

Only executable semantic delta is `export TZ=UTC` plus bounded log fact
`Consumer calendar TZ=UTC; PHP helpers retain explicit UTC`, immediately before
locale precondition (first hostPHP consumer), before every hostNode/scenario
import, inherited through subsequentNode/PHP/Python children. Earlier producer
environment stays unchanged. PHP explicitUTC, both locale archive variables/native
gettext, exact query/method/bounds, all13 helpers/18 schemas/count criteria and
root/capture safeguards remain;25 source/semantic groups compare equal0160.

Cached Bash syntax/eight Python AST fragments PASS. Pure actual export-order/
inherited-child control overrides hostile callerEurope/Prague and reachesPython→
Node/PHP andNode→PHP. At fixed `2026-12-31T23:30:00Z`, UTCNode and explicitUTC PHP
produce2026/12; PragueNode produces2027/1. Syntax receipt SHA`f237afac…`,
controls`cd394379…`, origin`50d043dd…`, diff`7a994409…`. No helpers/consumers,
selector/adapter/list/Nix/eval/build/install/root/service/guest/runtime/source/
Git/index/ref or future-output operation; no full control replay or fakeclock.
TrueUTC rollover residual remains; no wildcard/time framework.

Owner4 sealed handoff`e7fc53b7…` and lead technical terminal`046ad3b1…` confirmed.
0039 historical pass/0042FAILED/0162 partial scope retained; future fullNode count
is measured, never copied61. Lead owns acceptance/fresh complete preparation/
runtime; actual output/root retention/private transfer/browser parity and cost/
cache uncertainty remain. No automatic next package/run queued.

## Completed0042 diagnosis0162: UTC PHP versus local Node accounting month

Bounded diagnosis terminal/all owned commands and communication joined before
tracking prose; capacity released after report. Retained Sol/xhigh/workspace_write
confirmed. Current c5d4/tree47d7/source/contracts/locks/policy unchanged; no live
source/Git/index/ref operation, helper/test/adapter/selector/list/eval/build/
realise/install/service/browser/native rerun or root mutation. No future artifact
inspection or successor authoring;0042 and all raw/frozen originals retained.

First failing command is frozen0160 recipe264, `full-info-user.cjs`. Its private
own result and bounded `full-info-user.log` show five GETs200, then sixth GET
`/v7.0/network_interface_accountings`599 for VPS101/year2026/month11. Sole safe
rejection detail: ordinal1, dispatch/candidates/GET, candidate `vps.accounting`,
query mismatch, min0/max100/count0; exact expected month12. PHP child exited0
after catching `ActionFailed` at Client.php344/product page1513; Node wrapper
correctly exited1 on incomplete render, warnings[]. No completed USER101 HTML/
heading/Hostname/maintenance assertion is claimed.

Frozen `full-info-user.php:32` explicitly selects UTC; actual packaged
`pages/page_adminvps.php:1515`/`:1516` sends `date('Y')`/`date('n')`. Actual prepared
`support-pages.cjs:70` builds the strict expectation with Node local
`new Date().getFullYear()`/`getMonth()+1`. These calendar bases produced11 versus12.
Effective Node timezone/clock was not captured; no exact hostzone/clock-change
attribution. Existing admin and member-locale PHP helpers also explicitly useUTC.
No actual guest/service timezone fact was established;0042 launched no guest.

Smallest correction proposal is canonical consumer environment timezone alignment
with the frozen UTC PHP helpers (for example `TZ=UTC` before Node/PHP children),
subject to lead/architect disposition. Preserve strict query/year/month/method/
bounds,13 helper bytes/18semantic receipts/source/full-render criteria and both
locale archive bindings; do not broaden date acceptance or force modeled green.
Later focused pure environment/calendar control and actual complete USER101/
admin/locale acceptance need separate release; none ran under0162.

All three named roots resolve to actual recorded suite8rv/fixture rzkl/kernelhmji;
one exact `nix-store --check-validity` for all three passed. No `--roots` query or
cleanup. Root/capture contracts are not the failing boundary. Source77383 exit1/
runtimeFAILED and reported165000ms remain; saved status is original1/guard0/
capture0/finalizer0/final1. Outer log has no consumer error because existing
redirection sent it to retained `full-info-user.log`, not because capture failed.

Current0042 partial scope: builds/root validation, source/manifest inventories,
actual fixture closure/product/PHP/locale provenance, native Czech precondition,
61Node PASS, login/session/CSRF, eight default consumers34accepted calls and two
recent visits8accepted calls plus separate third599/bounds passed. FullUSER101
then fails; ADMIN102/create, support178 transcript, six member-locale stages/
captured policies and aggregate `current-output.json` were not reached.0039's
historical full pass is not imported as current evidence.

Compact ignored `.gems/p2-0162/diagnosis.json` SHA256
`a860e34d05c3697ecf9c0293d076d49a4dbf116d932d279a07de6d68ff4512f9`
binds exact current receipts, rejection, roots, partial scope and limits. Lead
first cause`455cfeec…`, calendar seam`bc6ddd1b…`, technical terminal`a2bac5b1…`
and architect existing-fact handoff`bdabf1ec…` confirmed. Lead retains correction
scope/acceptance/runtime; no automatic next package or browser claim.

## Preparation authoring0160: owned roots and early capture sealed, unrun

Technical terminal/all authoring/control/communication effects joined before
this tracking update; capacity released. Accepted design0159 read, retained live
roster Sol/xhigh/workspace_write confirmed. One ignored `.gems/p2-0160`
successor is frozen/runnable but **unrun**, with no pending code/hash edit or stop
placeholder. Current published c5d4/tree47d7/base9b91/current five locks/policy5104/
ten source guards unchanged. No source/Git/index/ref or helper/test/adapter/list/
Nix/eval/build/install/root/runtime operation; future output unaccessed/uncreated.

Canonical `acceptance.sh` SHA256
`7e086a4c7929dcf9e3ec15ca5038d3ef3dc33231c81113cfb683fa379c6dc15d`;
`recipe-receipt.json` SHA256
`398d6cae7da9ee93dd069f307413585899c5dd2e33df9c5bd72ad8883e735e1a`;
`source-contract.json` SHA256
`de50be4d5edc8d7b1c1af82dde5208b67e8ab1a0e542926cdc8ffe5624320b79`.
Receipt catalogs exact13 unchanged helper hashes,18 semantic receipt paths/schema,
root/capture contracts and limits. Exact future command, `login:false`, CWD this
initiative's vpsadmin worktree:

```sh
/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash \
  --noprofile --norc \
  /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin/.gems/p2-0160/acceptance.sh \
  c5d4b6c15f3f6ea3131796db94cea155034ade8c
```

Future prefix `.gems/p2-0160-acceptance` owns `roots/prepared-suite`,
`roots/kernel`, `roots/fixture`; implementer2 retains ownership through producer,
two/17/accounting/diagnosis. Same suite/fixture builds now use ordinary
`--out-link`; existing kernel step adds `--add-root`/`--indirect` while retaining
`--max-jobs 0`/empty builders. Runtime validates named symlink targets against
actual build outputs, Nix validity and actual fixture closure. Kernel target is
the existing `webui.json machines.fixture.kernel` store root (first four slash
components), matching `closure-paths` line2; fixture/suite targets match their
build receipts and existing runtime identities. No EXIT root removal or missing-
root fallback; later disposal needs separate lead release.

Exclusive0700 operation directory/0600 `operation.log` established before source
guards, announced once on original stdout, then direct FD capture. Integrated
EXIT writes exclusive `original-exit.txt` and `finalizer-status.json` with integer
fields `original_exit`, `guard_exit`, `capture_exit`, `finalizer_exit`, `final_exit`.
Original nonzero status wins; original0 with guard/capture failure exits1.
Unwritable/colliding status capture remains incomplete, never an invented success.
No tee/collector/follower or root cleanup was added.

Cached Bash syntax/eight embedded Python AST and nine focused isolated exact
shell capture/finalizer cases PASS. Cases cover success, early guard/body/final
guard failure, preserving nonzero, exclusive original/status/directory collisions
and log-write failure. Static supplied-contract/root-registration/kernel/closure
controls PASS; actual source guard/Nix/root/helper/runtime never ran. Initial
control-harness slice mistakenly omitted the finalizer; retained failure evidence
and corrected harness only. Syntax receipt SHA`803b9791…`, controls`6da99a99…`,
origin`8c773c47…`; diff`e8075cf2…` limits change to roots/capture/local paths.
Whole original0156/0143/0137 packets preserve21/21/19 regular files;25 source and
semantic receipt groups match0156. All13 helpers,16primary+2auxiliary schema,
support-only178 and combined18/127/134dispatches/126PHP/8setup/9owners/6changes
remain; future Node count measured, never copied61.

Owner4 canonical handoff`6cc38815…` and lead technical terminal`35230fac…`
confirmed.0039 historical pass/0041 pre-native exit1+wrapper incomplete/0158
unknown deletion cause remain unchanged. Lead owns acceptance/fresh realization/
runtime; cost/cache, actual rooted output/guest transfer/browser proof pending.
No operation or next package queued; concrete fix ownership retained.

## Pre-native failure0041 diagnosis0158: accepted outputs unavailable

Bounded diagnosis terminal/all owned commands joined; capacity released after
report. Retained source identity is published `c5d4b6c1…`/tree`47d7f440…`,
policy`51040a9a…`/current five locks; no live Git/index/ref/source poll or change.
No helper/test/adapter/eval/build/generation/realise/GC/root-creation/service/
guest/browser/retry was executed, and frozen packets/raw inputs are unchanged.

Exact launcher `.gems/p5-focused-runtime-2-0154.sh` SHA256
`5e306eea25de9025a70db2e0a2a67dec4ab1c28518abede0dc4e8ecd5824a933`
launched once as source22055. Same-session watcher transcript confirms terminal
call`cbad9bf9…`/chunk`46a39d`, exit1, Ruby-:72 = launcher246:
`File.realpath(File.join(prior_suite, 'product-source'))`. The entire accepted
suite `/nix/store/8rvamd9iq1appzzyfzicpkx5cip499j1-webui-prepared-suite`
is absent/Nix-invalid, as is accepted fixture
`/nix/store/rzklzppwq9bybn6gp6q4m9aj8pqv3q75-nixos-system-nixos-26.05pre-git`.
Both recorded derivations are invalid too. This establishes unavailable parent
output, not a demonstrated dangling child link. Recorded auth product-source
`x89bjj5v…` and packaged WebUI`qi3bzgr2…` remain present/Nix-valid.

Source output confirms guards passed. Failed packet
`.gems/p5-local-focused-2-0154-c5d4b6c15f3f.BzjDJtfG` retains two selected IDs,
142-case inventory/policy, filter, runner/start/state pointers and empty results.
Runner resolution/listing built
the recorded repository-source derivation. `/tmp/p5f-c5d4b6.Fv1wqTWR` is empty;
its `/state` does not exist. Native receipt write289 and native test command293
were not reached: no `local-native.json`, native records/test.log/runner exit,
guest work, private transfer or accounting. Source FAILED exit1 and runtime
wrapper INCOMPLETE are separate outcomes; lead owns evidence-resolve.

Requested operation0041 log/exit were never captured (lead-confirmed watcher
defect). Only source tool output was reconstructed from29 launch/poll pairs,
three nonempty chunks; no whole transcript/status/private payload was copied.
`.gems/p2-0158/source-output.reconstructed.log` SHA256
`7e9e1794a698218fd5d3babf04e0c7a8ba0e4a29ed54f81ad05ebea21702d32c`
is labeled reconstruction, not new execution/full native test.log; reconstruction
receipt SHA`6feaa778…`.169s remains watcher-reported; transcript observation
timestamps are not asserted as exact process duration. Lead-supplied runtime
has one accepted terminal event/no durable escalation; differing reporting
attempt strings are preserved as a limit, with no report/operation repair.

Exact validity/reference/root queries confirm current unavailability and no
reported roots for suite/fixture. Root queries incidentally caused the daemon
to remove four stale auto-root bookkeeping links (runner-source/coordination
notifications); no explicit GC/root/store mutation was requested. No further
query is needed. When/how/by whom outputs disappeared remains unknown; this
evidence does **not** attribute historical GC/pruning or output corruption.

0039 exit0/61Node/complete PHP+locale/current closure proof remains valid for
that execution. Its closure receipt contains suite/product/auth-source/PHP/
locale, but the recipe used `--no-link` for both producer builds and wrote path
strings without durable roots. Small correction boundary: separately released
normal current preparation plus operation-owned output/fixture retention through
downstream terminal/accounting; rebind actual manifests/closure, retain strict
guards, no old output fallback or source/scenario/count fix. Architect0159's
ordinary output-link/kernel-root design and original-status log/exit capture
have no material conflict with these facts; authoring/execution remain lead-owned.

Compact ignored diagnosis `.gems/p2-0158/diagnosis.json` SHA256
`c725e1e870529645071d8aa291b159facc99db69bc0e2acd7952eeca3968adee`
binds identities, availability, effects and limits. Lead first cause`e4e6f4a8…`,
query caveat`fa063ef6…`, source reconciliation`8734aba4…` confirmed. No next
executable successor or current browser/private-transfer/speedup claim follows.

## Preparation authoring0156: JSON compatibility input successor sealed, unrun

Authoring-only terminal; all owned effects joined and capacity released after
communication. One ignored `.gems/p2-0156` successor is frozen/runnable but
**unrun**, with no pending hash/code edit or stop placeholder. Capacity/settings
were confirmed against the live roster: Sol/xhigh/workspace_write. Guidance and
accepted design0153 were read; artifact writes began only after owner0's direct
final0155 handoff. No moving source/Git/index/ref reads or operations, helpers,
tests, adapters, list/eval/build/generation, HTTP/service/guest/browser/native/CI
execution occurred. Future output was not read, checked, polled or created.

Canonical `acceptance.sh` SHA256
`3050543b2aa5f260f1e84ed9a14de2971ae0b3504f2232d0eb54fcc42dde4e6e`;
`recipe-receipt.json` SHA256
`6219e925ac2e6da4037dabf09c593ec8a3a71d45cb4eea9e401fed621b112977`;
`source-contract.json` SHA256
`0e3f707a8544df10191b54b8b6737a6c78231aff5d51e35aaf0d1a359630cee0`.
Receipt contains exact13 helper hashes,16 primary +2 auxiliary paths/schema,
future argv/CWD/login:false, criteria and limits. Exact future command:

```sh
/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash \
  --noprofile --norc \
  /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin/.gems/p2-0156/acceptance.sh \
  c5d4b6c15f3f6ea3131796db94cea155034ade8c
```

CWD is this initiative's vpsadmin worktree; output prefix is
`.gems/p2-0156-acceptance`. Immutable0155 map`ac63927d…` and contract`80c5ab10…`
bind HEAD`c5d4b6c1…`, tree`47d7f440…`, base`9b913695…`, strict current five
locks/API only`2fe3c394…` and policy
`51040a9a938c3fcb1533d660cae9242dd3effd9f273eb67e34aa0364ed127bd6`
(policy/schema version1). Ten source guards remain seven prepared members plus
three repository-only guards: wrapper, inventory and selector test. Selector
mode100755/other nine100644 are retained; inventory`d58f35e9…` and
selector`83a2d010…` are the new source hashes. Old identities/locks stay
historical only; named owned refs, no global or mutable-progress freeze.

`recipe-changes.diff` SHA256
`3b7118bce07803528a1c96e904ce16c5079fd6c896f39e572d502346acb21fc0`
shows only identity/guard/local-path changes. All13 helpers and18 semantic/schema
receipt fields match0143; whole original0143/0137 packets preserve21/19 files
(`origin-preservation.json` SHA`345e77a1…`). Baseline12/75/support-only178;
member6/52 plus seven separate setup; combined18 invocations/127 positives/
134 dispatches/126 PHP/eight setup/nine owners/six language changes remain.
Actual fresh fixture/product/PHP/closure/archive, both locale variables/native
Czech gettext/fresh private sessions and source/dependency/manifest/no-fallback
safeguards remain unchanged. No old prepared producer identity is required.

Cached Bash syntax/eight Python AST fragments PASS (`syntax-receipt.json`
SHA`479dcd50…`);13 supplied-contract negatives PASS and unrelated simulated ref
ignored (`pure-controls.json` SHA`445c2f59…`). No actual Git guard ran. Owner4
canonical handoff`bd404842…` and lead freeze`be0f9667…` sent; lead retains
acceptance/affected review/publication/execution. Cost/cache uncertain; current
prepared-output/private guest transfer/browser proofs and historical8/2 endpoints
remain pending. No new roots/images or run queued; concrete fix ownership retained.

## Aligned preparation authoring0143: corrected input guards sealed, unrun

Authoring-only terminal/all effects joined; capacity released. One ignored
successor `.gems/p2-0143` is frozen. Original0137's19 files and all13 copied
helper contents remain byte-identical; no source/Git/index/ref operation,
helper/test/adapter execution, Nix eval/build/generation, HTTP/service/guest/
browser/native/CI or future-output read occurred. Existing documentation and
handoff procedures are applied through this concise evidence record; lead owns
state/publication/review/runtime coordination.

Canonical `acceptance.sh` SHA256
`fe31fa3f902f9856d41eb2b2cc8695e8665dd307e9f145a76a6ed2037dea45c3`;
`recipe-receipt.json` SHA256
`0034f29457169a26ace70ce16a3e71b1944d111baaad676237019e729666462c`;
`source-contract.json` SHA256
`6f0a26a6f2cd00a12bb0f809f29212680757ca8f4f5ca7c8136b6fb3e73f7341`.
Receipt contains exact helper hashes, output paths and field names.
`recipe-changes.diff` SHA256
`b42f222be0491bbd9fd23abc802412fb6a4388c092de56137dd45b604fe650ce`
limits changes to local paths and corrected identity/source/history/current-lock/
policy/mode guards. `origin-preservation.json` binds unchanged0137 bytes.

Exact future argv, **not run**, with `login:false` and CWD
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin`:

```sh
/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash \
  --noprofile --norc \
  /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-29-ci-test-performance/vpsadmin/.gems/p2-0143/acceptance.sh \
  120499fd55201564d0180bf403c0c8b8ddbea178
```

Future `.gems/p2-0143-acceptance` is absent; no placeholder or deliberate stop
remains in the recipe. Identity derives solely from final0147 immutable
map`30d01bca…`/contract`82ef7c3d…`: HEAD`120499fd…`, tree`0840eaa1…`,
aligned base`9b913695…`, strict current five locks/API`2fe3c394…`, policy
`0ad03c02039564a6b2dcca4692f1086af56c80ae6353988d0a8c7ce4c0ec41c1`
with policy/schema version1. Old API`6c7c3507…` is historical only. Ten guarded
paths comprise seven prepared members and three repository-only paths:
`tests/suite/webui-mock.nix`, `tools/ci_inventory.rb`,
`tests/ci-selection-test.rb`. Selector mode100755 is retained; other nine100644.
Named refs only; no unrelated global-ref or mutable-progress freeze.

Unchanged schema:13 helpers,16 primary +2 auxiliary receipts, future measured
full-three-file Node TAP identity/count; baseline12 consumers/75 positives/
178 **support-only** model/seven owners/four changes. Member locale retains
six stages/52 PHP calls (48GET/2OPTIONS/2numericPUT), seven separate authored
setup dispatches,28 unvisited minima and two zero-request validators. Explicit
combined totals remain18 invocations/127 positive consumer calls/134 dispatches/
126 PHP calls/eight setup/nine owners/six language changes. Fresh fixture
closure/product/PHP/locale provenance, both archive variables, native Czech
gettext precondition, fresh private sessions, warnings/minima and no fallback
criteria are unchanged. New API MIME dependencies are producer inputs; old
output identity is not required. Historical PHP/client integrity and equality
guards remain limited to unchanged inputs.

Bash syntax and eight embedded Python AST checks PASS. Helpers and embedded JS
are byte-identical to0137, retaining prior scoped syntax evidence. Ten pure
supplied-contract negatives reject old/provisional heads/tree, old/dual API
locks, wrong selector mode/prepared membership/policy/version/owned ref;
unrelated simulated ref is ignored. No real Git/runtime guard executed.
Owner4 final handoff`820493db…` and lead freeze`5f1a9257…` are confirmed;
all owned communication joined. Cost/cache remain uncertain. Lead acceptance,
review/publication and explicit execution release remain; aligned fresh output,
private guest transfer and browser proof are pending. Historical8/2 endpoints
stay unknown. No new roots/images or run is queued.

## Preparation authoring0137: member locale and capture inputs sealed, unrun

Authoring-only terminal/all effects joined after handoff; capacity released.
No real source/Git/index/ref reads or mutations, helper/test/adapter execution,
Nix eval/build/generation, HTTP/service/browser/guest/native/CI or0035 diagnosis.
One ignored derivative of accepted0121 and copied exact owner3 helper criteria
were authored; originals0121/0033/0035 and failed locale probes stay unchanged.

Canonical `.gems/p2-0137/acceptance.sh` SHA256
`4c5d4ca1781fee29715aef2a39408e561ee04e8eb720ec6aabe2f358fc7b4f4c`;
`recipe-receipt.json` SHA256
`a6993b594dabc0ac6f061d31e22988bef2cfeb9d0fe0001d367e5d13b1afcdd5`;
`source-contract.json` SHA256
`a69e290cc7c02e21de872e9b8546a7bc467202e18a43f30f9726946512461280`.
Receipt gives all13 helper hashes and exact schema. Future nonlogin argv:

```sh
/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash \
  --noprofile --norc .gems/p2-0137/acceptance.sh \
  040592322f7e52000e3d8923c8ec7bbbc933b979
```

CWD: this initiative's vpsadmin worktree. Future output
`.gems/p2-0137-acceptance` is absent. Final0138 facts come only from immutable
map`85147a04…` and source/input contract`2aaa1473…`: clean committed tree
`a319f01d…`, five locks, six changed files/eight source guards. Seven prepared-
subtree files are compared to the new suite; separate `webui-mock.nix` is guarded
as host source, never compared as a prepared file. Named recovery refs only;
no global digest or mutable progress receipt is frozen.

Future run retains one normal prepared-suite build, actual fixture-toplevel
closure/product/PHP equality, normal builder six profiles/bootstrap, measured
full-three-file Node TAP identity/count, real login/CSRF, existing12 consumers/
75 positive calls/four language changes and178 **support-only** modeled requests.
The copied actual0134 sequence adds six PHP stages/52 calls (48GET/2OPTIONS/
2numeric language PUT), with seven separate authored create/permission/settings
setup dispatches and28 unvisited minima. It follows actual CSRF language links,
real redirect-exit/targets, own-user typed readbacks and localized member policy
DOM/absence assertions. Captured DOM validator retains exact four tables/eight
period/count/limit/action rows. No state/counter assignment or arbitrary calls.

Baseline fields stay12/75/178/seven owners/four changes. Nested
`incident_member_locale` keeps6/52/+7/three entrypoints/two changes; explicit
combined fields derive18 invocations,127 positive consumer calls excluding new
locale setup,134 all positive dispatches,126 PHP-emitted calls/eight setup,
nine distinct entrypoints/six language changes. The baseline75 already includes
one admin create. Native-locale and captured-DOM checks are two zero-request
validators. Seven core +nine consumer receipt files =16 primary, plus existing
`product-path`/`runtime-inputs.json` auxiliaries. New locale results live under
`member-locale/`; full schema/paths are in the sealed recipe receipt.

PHP is selected from the NEW evaluated support script and required in that
same fresh fixture closure. Locale archive resolves that actual fixture's
`etc/set-environment` through its profile, not the host profile; both
`LOCALE_ARCHIVE` and `LOCALE_ARCHIVE_2_27` bind it. Actual native `cs_CZ.utf8`,
emulation0 and gettext `Incidenty`/`Pravidla incidentů` are mandatory before
consumers. No retained p0dm/product/PHP fallback. The old fixture profile was
read only as an authoring layout example, not new proof. Per-sequence fresh
output/session directory and umask077 keep emitted calls/CSRF/session600/700;
public producer logs show counts only. Original exact scripts c775f327/210682b5
and accepted resultc11214f2/env04445d67 are bound in `locale-helper-origin.json`;
previously uncaptured helper hashes are honestly recorded at copy.

Syntax14 standalone +nine embedded fragments PASS; only changed final shell/
Python fragments were reparsed afterward. Five pure locale negatives reject
nativeC/emulation1/host versioned archive/English gettext; supplied identity
controls reject oldHEAD/tree/owned-ref and ignore an unrelated ref. No runtime
guard or producer was executed. Owner4 received the frozen packet `26771445…`;
lead first freeze`5318ba56…`. Fresh generation/closure cost remains cache-dependent.
Affected review and lead-owned current-output/native release remain pending;
actual private guest transfer and historical8/2 endpoints stay unproved.
No new roots/images or operation is queued by P2.

Lead post-freeze disposition (supplied facts only): review0140 PASS/no new
findings. Architect0141 established upstream9b913695 API lock/gemset changes
prepared-producer identities, so lead will align before any04059 preparation or
browser operation.0137 remains immutable; a later bounded identity/lock refresh
requires explicit allocation after the new immutable history handoff. No new
source read/check, rebase or execution follows from this disposition.

## Completed support0035 diagnosis0127: eight unmatched GETs, paths unavailable

Read-only package terminal/all owned communication joined, capacity released.
Source remains held at supplied reviewed `6be0a453…`/tree `2bd42ba3…`; no Git/
index/ref operation, source/raw/recipe edit, test/probe/helper/build/generation,
HTTP/service/browser/guest extraction/retry or watcher was performed. No incident
or parent status was monitored. Owner3/owner4 retain their independent scopes.

Requested `.gems/p5-0122-operation.log` was absent. The unique packet is
`.gems/p5-local-focused-2-0122-6be0a4535e9f.sn3oK6Hf`; its `test.log:15`/`:16`
records the completed support example143.88s/script205.29s. Owning retained
`/tmp/p5f-6be0a4.Lpl4Kl0A/state/os-test-webui-fd1a3b33/test-runner.log:1800`
begins support; `:1874`/`:1882` record40 Node PASS and six PHP profiles PASS.
Playwright `:1886`–`:1923` reports seven passes (user/admin incidents, user/admin
OOM, public/user+admin outages, user monitoring). The eighth admin-monitoring
body has no reported assertion failure; the recorded failure is afterAll
verification at`:1896`. It is still a failed example/script.

Exact diagnostic: phase`verify`, class`Error`, `missing:[]`, `rejected:8`,
`omittedMissing:0`, `omittedRejections:0`. All ordinals1..8 are
`stage:dispatch/category:route/method:GET/candidates:[]/omittedCandidates:0`.
Engine `mock-api.cjs:118`/`:121` selects method+pathname before query/body/header/
state/cardinality/order checks; this fixture's only callable path matcher is a
plain numeric-touch regex. These eight recorded attempts therefore lacked an
authored GET path candidate. They are not eight proven distinct endpoints.
No per-target count/ID is available because there is no candidate. No reset or
dispose failure was reported. `mockJourney` at spec`:24`/journey`:17` spans the
whole file, so neither the last attachment nor8-versus2 counts localize requests
to the last support test or to owner3's separate incident failure.

Own native event `results/events/result-20261130-2896765-ykbvvw.tmp.json`, SHA256
`54f46584798e2abe9d1dbf56b42fd22447907b1676f44e9f5b1d4bd393abcaca`, binds
support attempt0/ordinary failure/205.288184481s to captured input SHA256
`c4be7eb7db8a153427140447a2dbaa6986bff03a1101ba34d593a33bb2acbb38`.
That attempt0 input's support script SHA256
`08b07b042ac13e072eca7e035babfea2112b1c0dbf805588e12066de8ea1e7da`
uses actual `/nix/store/yczd97230vjg462i6w544c8s9x9hmcgd-webui-prepared-suite`
and fixture `/nix/store/xxvm9i796477xl2qzfy7fg7q58j0z75c-nixos-system-nixos-26.05pre-git`.
Five immediate engine/controller/journey/auth-helper/support-spec files are
byte-equal current/actual suite (engine`ec519128…`, spec`fcd9f4fa…`). This binds
actual support inputs; no metadata-manifest/preflight equivalence is inferred.
Owner4 owns accounting/identity reconciliation independently.

**Exact stop/gap:** `Scenario.result():207` has private failed request paths, but
verify stdout`:279` deliberately emits only sanitized summary; controller`:53`
always resets afterward, clearing current state at engine`:286`. Owner4's existing-
knowledge reply confirms no known host private-verify/journal/path-bearing export;
guest error-context/trace paths in`:1910`/`:1913` are not host-export evidence.
The recorded entries cannot identify the endpoints or PHP/browser callers.
Direct shared owning reads show OAuth logout revocation is POST
(`login.lib.php:149`, OAuth2 client`:153`) and description reload is OPTIONS
(Client`:559`); these calls alone do not explain the unknown GETs. Owner3's
separate locale consumed-action/write gap and retired-visit contract findings
were exchanged directly without duplicate investigation or cause conflation.

No finite fixture/source correction is justified yet. Smallest faithful next
boundary is bounded private failed-path evidence correlated to these ordinals
and actual owning client/route, using a retained private artifact if one exists;
otherwise lead/architect must disposition a minimal capture before reset and
changed-input verification. No unchanged rerun, route fallback or count/minimum
relaxation follows.0033's isolated actual12-consumer/75-call/178-model proof
remains valid in its scope: it does not enumerate every browser/HTTP request in
the native whole-file journey. Original0031's nine causes remain unknown.
Remaining17/bootstrap await supported resolution; no new run is queued by P2.
Lead reports `292dd302…` and `d5967450…` retain the first boundary/disposition.

## Preparation authoring0121: canonical future command frozen, not executed

Technical authoring window terminal/all effects joined after communication;
capacity released, no queued task. No real Git/source/index/ref read or mutation,
acceptance/eval/build/generation/test/helper/service/HTTP/browser/guest execution
occurred. Only copied ignored recipe/helpers, syntax checks and pure supplied-
contract controls were authored/run. Source/history0120 was left to owner0.

Canonical derivative `.gems/p2-0121/acceptance.sh`, SHA256
`f4d85ba0341525d9e4cbd9879444569a683d1fb8bf0c41bc42a9c8c20dd28bdf`;
`recipe-receipt.json` **final** SHA256
`c3d52059a4cbc0deef1046ba263092a1857496aec9b72acd888c1624b0de1650`;
`source-contract.json` SHA256
`a0bc8c0e074c3da56a8f6ef2fef6855e4ef069b787fd009c8f0a5d2d8793f7dc`.
The receipt lists all9 helper hashes/result schema and exact future argv:

```sh
/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash \
  --noprofile --norc .gems/p2-0121/acceptance.sh \
  6be0a4535e9f03d891383d223c600d744e7fc56d
```

CWD is the exact vpsadmin initiative worktree; login:false. Future output
`.gems/p2-0121-acceptance` is absent and must remain absent until lead execution.
Guard requires clean committed tree `2bd42ba3…`, exact six accepted hashes/
modes100644, five saved lock hashes, immutable0120 map `73a36031…` and19 named
owned/recovery refs including retained older maps. No global-ref digest or
mutable history-receipt freeze. Lead supplied fifth `api/Gemfile.lock` from the
existing saved0120 receipt, resolving the old four-lock contract without a new
source check. Pure controls accept the supplied final identities, reject old
HEAD/tree/changed owned-ref values and ignore a simulated unrelated ref.
Runtime guards were not executed. Syntax:10 standalone checks +8 embedded
fragments PASS; final Bash-n PASS after only a contract-SHA string substitution.

Future operation reuses one normal `.#webui-prepared-suite` build and existing
actual derivation-context fixture-toplevel closure proof. The prepared
`product-source` is auth-only; copied full PHP/login helpers therefore select
one actual packaged product from that SAME fresh verified fixture closure,
compare current helper/template/vendor bytes and use required `P2_PRODUCT_ROOT`.
There is no historical cached-product fallback. New suite metadata/product/
parser/auth+metadata manifests/output inventories and actual Node identity are
bound; the normal builder keeps six PHP profiles/core bootstrap. Kernel
realization remains substitution-only (`max-jobs0`, no builders); first failure
or unexpected kernel compilation stops the future operation.

Seven core receipt filenames remain unchanged. Six consumer files under
`pages/` are `page-results.json`, `recent-two-visits.json`,
`recent-focused-result.json`, `full-info-user-result.json`,
`full-info-admin-result.json`, `support-transcript-result.json`:13 preflight
receipt files total. New full-user shape is0118; full-admin shape is0119 plus
per-GET route ID and explicit create method/route ID. Both assert complete
heading/exact Hostname/seven checked daily+unified controls/no function warnings/
strict requests; user retains absent incident link and member serialization.
Admin starts with the authored strict create, without state/counter assignment.
Unrelated isolated minima remain explicit. Two real CS/EN recent visits and
third599, export path/address, wizard form/radio and four language changes stay.

Expected75 positive consumer calls are derived/asserted as34 default +8 recent
+16 USER101 GET +16 admin102 GET +1 authored create. Twelve invocations and seven
owning consumers are distinct from request count. Login setup and third599 are
excluded. Modeled178 replaces only the old single user-info read with16 actual
NEW-run requests. Full three-file Node suite count/pass/failure/version/execPath
is measured from future TAP/runtime, never copied29. Fresh outputs/results only;
no old result file is consumed as current proof. Current-output retains prior
identities plus exact breakdown, Node summary, product/parser/output inventory.

Owner4 received settled interfaces before freeze and final packet `e42ba759…`.
The first descriptive receipt8964df82 used label `user_info_get`; finalc3d52059
corrects it to actual `user_info`, with recipe/source-contract/helpers unchanged;
owner4 was notified `8d594213…`. Original0097/0030/failed0031 and0113 archives/
path-map remain immutable; no old roots/images were recreated. New generation/
closure duration is cache-dependent and uncertain. Affected review and lead-owned
current-output execution/native release remain pending. The historical nine
support rejections/second incident rejection are unsolved by these models;
wire0027 PASS/backend/descendant and17 other browser statuses retain scope.

## Support member response0118: source, focused quick and full consumer PASS

Technical source/shared-test window frozen and released; all owned processes
joined, capacity available, no automatic next task. Exactly `support-pages.cjs`
and existing `mock-session.test.cjs` changed, unstaged/mode100644, index empty;
HEAD `e39ff2a620f8c1f8364ee50f927c348070ecc606`, committed tree `2822d238…`.

Only existing `support.vps` serializes a member copy without
`in_rescue_mode`, `autostart_enable`, `autostart_priority`, `map_mode`, `info`,
`remind_after_date`. Exact established bearer/HaveAPI fixture identities select
member/admin; unknown identities fail instead of receiving privileged data.
Canonical/admin row and the entire `supportSeed`/`supportVpsReads` prefix remain
byte-identical to0114. No route, general read helper, permissions, descriptors,
query/body/method/count/order or product change. Owner3 incident regression,
0114 maintenance regression, support spec and incident scenario are preserved.
The prior support include test now supplies the explicit member identity;
its actual/three old includes and strict negatives remain asserted.

Focused changed support tests: **2 PASS / 0 FAIL**, 709.478687ms, using copied
candidate sources plus retained actual jlci role captures. Both Index and Show
bind the exact six authored exclusions to actual user49/admin58 declarations;
admin-only `config/cpu_limit/onstartall` remain unauthored. Regression proves
member absence, full admin/canonical retention, envelope identity, both token
header conventions, unknown-identity rejection and strict query/body/method.
Support/shared/copied driver/PHP syntax and scoped whitespace PASS. Protected
fixture/PHP/Node roots from owner0 are reused; no new image/root or cleanup action.

**Complete actual USER101 info renderer PASS:** isolated copy of the original
0109 real38-include/client/template/full-page STDIO probe uses unchanged actual
user metadata (projected input byte-identical0109), accepted0114 rows, candidate
role response and frozen0111 engine `ec519128…`. Node and PHP exit0. All16
emitted GETs match strict Scenario200, rejected0; actual complete heading
`VPS #101 details [User mode]`, exact Hostname `support-vps.example.test`, one
maintenance form, seven checked weekdays0..6 with daily selects0/24, unified
selected1 and0/24, original new-incident link absent, render warnings0 and no
error render. Library-load deprecation remains separately recorded. The pure
read-only page probe leaves42 unrelated whole-journey minima untouched; it does
not claim whole-scenario completion. Existing42namedfile product/helper/Composer
equality is reused explicitly, without a new generated-output equivalence claim.

Copied model replaces only its old USER101 single info call with those16 real
emitted reads: **178 requests =163-1+16**, `ok:true`, `missing:[]`, `rejected:0`,
exit0. Other consumer read inputs reuse unchanged retained0030 results; two
CS/EN homepage visits and four language changes remain. Original163 model,
0109 warning result/input/scripts and all0114 records are untouched. This proves
modeled API consistency, not browser emission, redirects or lifecycle parity.

Frozen source SHA256: helper
`81a737f1462b3b25a66b4c7f56fb20297c1d6c29419c89f14f354b6e97d26539`;
shared test `2cd80c8da51f380a7c3b949e71ccfe5fc91c8de86265ad1cd68e01d2d9f008df`.
Packet `.gems/p2-0109-t52e49jo/role-response-0118` contains immutable source
copies, incremental diff, probe/model scripts, actual results and raw quick logs.
`receipt.json` SHA256 `97087b9a816efd19b01b086fd24f3f79c1cf575e1397f1092a3d809614b39523`;
full result `c81a2403…`, modeled result `e623853f…`, model script `55e33d7d…`.
Owner3 received immutable source/interface handoff `93dd864f…`; its separate0119
admin PASS used frozen0114 inputs and stays scoped independently.

The0109 role mismatch is resolved at this finite response boundary. Original
nine0031 support rejections remain unclassified. Fresh changed-input preparation,
normal hooks/history/affected review and browser acceptance remain lead-owned;
no launcher was changed or acceptance invoked. Wire0027 PASS/backend/descendant
proofs and other17 pending browser scripts retain their scopes. Cleanup0113
retained original runtime evidence in compact private archives; supplied mapping
`.gems/p0113-cleanup/path-map.json` (`3f540d15…`) preserves original paths and
whole-log anchors. No stage/ref/history/build/generation/service/HTTP/browser or
native action occurred in0118.

## Finite maintenance rows0114: source and focused quick PASS

Released0112/0114 boundary implemented in exactly `support-pages.cjs` and
existing `mock-session.test.cjs`, preserving the frozen0109 support/spec edits
and owner3 incident append. Both changed files remain unstaged/mode100644;
index empty, HEAD `e39ff2a620f8c1f8364ee50f927c348070ecc606`, committed tree
`2822d2385be80cb1f60f20be705e6b036023c819`. Source/shared-test window is frozen
and released for lead sequencing; no further P2 source/check action is planned.

Each existing `vps.<id>.maintenance` response now contains exactly seven rows,
ordered `weekday`0..6, `is_open:true`, integer `opens_at:0` and `closes_at:1440`.
Rows contain only these four actual API primitive fields plus
`_meta:{resolved:true,path_params:[vpsId,vpsId*10+weekday+1]}`; collection metadata
is `total_count:7,path_params:[vpsId]`. This follows the actual
`Vps::MaintenanceWindow` declaration/index weekday ordering/parent-model
resolution convention (`api/lib/vpsadmin/api/resources/vps.rb:1608`). Existing
GET paths, empty exact query, absent body, min0/max100, route ordering and
index-only action descriptors remain. No permission/metadata/product change.

Owner0 confirmed secure retention of existing f9h fixture's811-path closure
(including jlci suite, qi3 product and PHP) plus cached Node24.21 before checks;
P2 created no images or GC roots and did not interfere with cleanup. The focused
existing Node test ran **once directly from current repository source**:
`/nix/store/frlyjd2wya3rk8xmdc98yq3x0rhpkh9n-nodejs-24.21.0/bin/node --test
--test-name-pattern='VPS maintenance reads'
tests/playwright/webui/lib/mock-session.test.cjs`.
Result **1 PASS / 0 FAIL**, case365.905763ms / total1073.452598ms. It checks
support101, incident101/102 and security-advisories101: four strict200 responses,
exact row types/order/fields/parent identities/envelope, unchanged descriptors
and bounds, plus16 unknown-query/include, wrong-method and nonempty-body599
rejections. Both changed-source syntax checks and scoped whitespace PASS.
No generated capture/metadata load, complete PHP renderer or browser ran.

Frozen helper SHA256
`24b1833c076aad89829cad676ce54874aab8a8bb544417767c840090eabeb0d2`;
shared test `5f1b65bef6943b2b26e571972939f4ea18a3abf9a80e425df9a4299ca1a2c971`.
Removing only0114's test reconstructs exact0109 shared `2bb9a151…`, preserving
both earlier appended regressions. Support spec `fcd9f4fa…` and incident
scenario `860fe7bd…` remain unchanged. The focused test consumed owner4's frozen
current diagnostic engine `ec519128…`; diagnostics do not resolve domain causes.

Immutable incremental diff, before/frozen source copies and raw quick logs are
in `.gems/p2-0109-t52e49jo/maintenance-0114`. `receipt.json` SHA256
`cae635238ed45bca910931889957aab91b0a49d583a7c509f4d4629942ce0144`;
`source-0114.diff` SHA256
`2693a3e911e151c53482df6b471f220ae86475a4078942f7e2ab72576f9adc06`.
The original0109 probe/input/failure/receipt/candidate bytes remain untouched.
Full user info rendering remains stopped at its separate `in_rescue_mode`
role-metadata boundary. Owner3's full admin continuation needs separate lead
release after frozen-row acceptance. No model update, fresh-output, navigation,
whole-render or browser success is claimed. The historical163 proof, original
nine unknown0031 support rejections, wire0027 PASS and other17 pending browsers
retain their scopes. No stage/ref/history/build/generation/service/HTTP/guest or
native action; all P2 quick effects joined, capacity released after handoff.

## Support include and meaningful info assertion0109: bounded stop

Technical source/quick window stopped at the first new full-render boundary;
all P2 processes joined. Three owned source files remain **unstaged**, index
empty, HEAD `e39ff2a620f8c1f8364ee50f927c348070ecc606`, committed tree
`2822d2385be80cb1f60f20be705e6b036023c819`. No source expansion, history,
generation, service, HTTP or guest action followed the stop. Shared-test edit
window received explicitly from owner3; P2's current changes are frozen for lead
sequencing, with no other editor authorized by this receipt.

The support VPS route adds only actual include
`node__location__environment,user,os_template,user_namespace_map`, retaining
all three old variants. The existing user info step uses exported
`gotoVpsDetail` (same single navigation plus heading check), then exact
`detailValue('Hostname') == s.vps.hostname`, before its unchanged absent-new-
incident-link assertion. The nearest existing Node regression checks all four
includes and unknown include/query/method rejection. Focused support test:
**1 PASS / 0 FAIL**, 409.149557ms, using cached declared Node24.21 and copied
current prepared suite plus candidate files; spec syntax and scoped whitespace
PASS. These are retained original quick results, not a repeated batch or fresh
output/browser proof.

Source SHA256 (all mode100644): support scenario
`22f9d6872677b031496c814f99cac9f140bc65ac70f514b35ad1a8c88c5a95ef`;
support spec `fcd9f4fa68c3ab6353478a78a9b1ebfd2f618676a641dc57ac9d3987784ab596`;
shared test `2bb9a151d1e8864e186928014f4ec814ee6c68874c2b9e26f0c597dbbf0caec8`.
Removing only P2's appended support test reconstructs owner3's exact released
shared file `d6c6914fffced986611d95e0d74b789378bdec84790efbf8dc53dfea97fce911`;
its incident regression is preserved.

**Complete actual USER101 renderer stopped:** copied immutable owner3 PHP/client
probe into `.gems/p2-0109-t52e49jo`, changed only support/user101 context, and
removed the admin create step. It includes the actual38 owning helper/config
files and full `page_adminvps.php`, real template/client, projected current-
compatible jlci user metadata and candidate strict Scenario through STDIO.
Frozen42file product/helper/Composer equality receipt is reused explicitly;
original scripts were hashed at copy, with no invented historical script hash.
The single emitted GET `/v7.0/vpses/101` is accepted200 (`support.vps`), rejected0.
Then actual `page_adminvps.php:1316` reads `in_rescue_mode` and
`HaveAPI/Client/ResourceInstance.php:101` raises the first new warning,
`Undefined property: stdClass::$in_rescue_mode`, promoted by the warning-as-error
probe. Existing authored VPS row contains `in_rescue_mode:false`, but retained
actual jlci user.en VPS show/index metadata omits that field (49output fields),
while admin metadata includes it (58). The user projection also omits it.
This is an evidenced role/typed-response compatibility gap; no descriptor,
row, permission or product correction is inferred or implemented. Startup
library deprecation is separate. No completed HTML, heading, Hostname,
absent-link or full-render success is claimed. Probe driver exits1 after caught
PHP exception (child exits0), all processes joined in0.660s.

Exact stop receipt:
`.gems/p2-0109-t52e49jo/source-quick-stop-receipt.json`, SHA256
`0a3c86fd846a6b5b55944fec1922730a866ad609fc325b59f42ec9e4fb2c52e8`.
It binds source/base/candidate hashes, unchanged peer bytes, retained role input
hashes, copied probe and result hashes; `source-with-shared-peer.diff` labels its
included owner3 regression. Original failed `full-info-result.json` SHA256
`2ffbed2e5f3817f28974c11e809c575a3e467144407fcaaf84d3c132b3412872` is retained.
Lead notified `146b3a71-afd7-4fa3-bccd-8a33828d451a`; architect notified
`2b0ad7a7-11aa-4f5b-a487-aea3c4781641`. Smallest next boundary is a design/lead
disposition for the finite role-specific typed row, then the same complete user
renderer against changed inputs, stopping at its next actual gap. Owner3's
separate admin maintenance-window stop remains independently scoped. The
historical163 model was only copied, never updated/run; no complete new emitted
info sequence exists yet. Original nine native support rejections remain
unclassified; wire0027 PASS and the other17 browsers retain their prior status.

## Completed support0031 diagnosis0103: reached UI, rejected traffic unresolved

Frozen published e39ff2a6/tree2822; no source/index/ref/launcher changes. Lead
supplied0031 terminal96203 exit1/all joined, two scripts/one parent562.51s.
Support example111.71s/script198.11s FAILED. Incident diagnosis belongs to owner3;
accounting/input binding belongs to owner4. No preparation/Node/PHP suite replay.
0030 normal preparation remains scoped10consumers/42requests/163modeled.

Completed support segment only:
`/tmp/p5f-e39ff2.fJEitJjb/state/os-test-webui-fd1a3b33/test-runner.log:4303–4413`;
operation artifacts `.gems/p5-local-focused-2-0099-e39ff2a620f8.6IaP25ib`.
29Node PASS, packaged PHP all6profiles PASS, then all8Playwright bodies have no
reported assertion failure. Seven cases are reported PASS; last admin monitoring
is FAILED solely by afterAll, not a passed test. First visible error at4384:
verify/Error, missing[], omittedMissing0, rejected9, omittedFailures0. No reset
or dispose failure is reported. Known B1's public/user outage/localization case
now passes; no old begin/disposed-context cascade is shown.

The9 are stored failure/rejection entries, not9 missing obligations. Current
mock-api.cjs141–151 includes dispatch/preflight/transport failures in that count;
verificationSummary31–42 and controller31–35 expose only missing IDs/counts and
the rejection total. Methods, rejected route IDs, mismatch reason and chronology
are absent. Controller verify still attempts reset, journey still disposes its
owned context; the only reported failure phase is verification. This is a real
strict-contract failure despite reached visible UI, not evidence to ignore it.

One concrete authored support gap is now independently established, reusing
owner3's settled shared product-read proof without duplicating incident diagnosis:

- Support spec103–107 visits `adminvps&action=info&veid=101`, then only asserts
  that the new-incident link count is0. That negative assertion can also pass on
  an Action failed page; it does not prove a successful VPS info render.
- Actual page_adminvps.php1164–1168 calls vps.find with exact include
  `node__location__environment,user,os_template,user_namespace_map`, through real
  vps_incident_read_params. The existing support.vps predicate omits this value.
- One seconds-scale actual shared-expression/current jlci9napp Scenario probe,
  scoped to support user2/VPS101, emits only GET `/v7.0/vpses/101` with
  `_meta[includes]`; strict fixture599 then real HaveAPI ActionFailed at
  Client.php344,0function warnings. Stored failure identifies support.vps and
  the exact include mismatch. Its first case-sensitive display flag was false;
  the stored failure was checked against the actual lowercase queryFields literal.
- The unchanged163 modeled sequence instead requests the older pool include for
  this page. Its passing self-consistency does not cover this actual product read
  or the complete received browser traffic. No model/counter was changed here.

Scratch `.gems/p2-0103-18k2n72w` contains the extracted expression, copied finite
PHP transport/Node probe, exact current user metadata input and result.
finding.json binds hashes/current output and explicitly does not attribute the
original9 individually. Actual package qi3 is in the runtime closure per owner3;
its accepted11-file source/scenario/client equality and prior dependency equality
are reused. Source-equivalent cached helpers are not whole-runtime equivalence.
No candidate source patch or full renderer success was claimed.

Smallest supported source correction: add only the demonstrated include string
to support-pages.cjs's support.vps whitelist, preserving other variants, keys,
methods, body/roles/bounds. The next meaningful cheap check must continue through
the actual full VPS info renderer and expected VPS/hostname before retaining the
existing negative permission assertion, matching all emitted calls/real fields.
That can expose later actions/rows; do not substitute a successful read or old
163 count for complete render proof. No released implementation was performed.

This partial cause does not explain/allocate all9 runtime rejections. Native
console/shell/action logs contain no fixtureResult. Playwright trace/error-context
references are guest paths only. Owner4 confirms no known host trace/private
verify-response export or collector receipt; no claim that no file exists
anywhere. No guest extraction/download was attempted. If no existing private
receipt is supplied, exact remaining rejected calls cannot be recovered from
this safe aggregate. Stop at that evidence gap rather than guess query values,
raise maxima or fabricate extra modeled calls.

Minimal diagnostic follow-up proposal for lead/design disposition: at the existing
Scenario reject/verify boundary capture bounded validated authored candidate IDs,
finite rejection stage/category and counts, with unmatched/transport/preflight
categories where appropriate. No raw message, state, path/query value, headers,
body or token output; preserve strict failure status and cleanup. Existing Node
tests can prove classification and secret-sentinel exclusion in seconds. Once a
concrete call is known, actual PHP/strict-dispatch replay is the cheapest cause
check; any new support browser capture/run needs a separate lead release and
fresh monitor. No new diagnostic framework or source work under0103.

Owner4's supplied binding facts are retained without a duplicate audit: actual
jlci9napp suite/f9hpll20 fixture and configuration match0030; current19auth/
12metadata maps/source/dependencies are valid. Metadata manifest0030
10efcb178b5fb9a3bd78273bd2c8ad9224eaa304f76358c665d6d4f5c10e406f
differs from0031/current541e1ece09330274bbed505d767be18d346dd7723a4779ea5c3cee6b55b9a4eb.
Thus same output path is true but preflight_reuse false; no semantic/signing-key
equivalence or causal attribution follows. No historical reconstruction.

All P2 pure probe/communication effects joined; source remains frozen and0031
overall/support FAILED. UI body outcomes, valid preparation and real-wire0027
PASS retain their narrow scope;17 other browser status unchanged.0103 terminal,
capacity released, concrete fix ownership retained. An accidental No-op sent by
P2 with an incorrect sender label was explicitly corrected with lead and carries
no assignment or diagnosis evidence.

## Apply/preparation0097: exact B1 tree and frozen fresh-output command

Accepted0094 two-path source patchfedeaedd applied once on clean75d2786f/a95;
candidate bytes and100644 modes verified, actual diff whitespace PASS. Exactly
two paths staged,6 insertions/1 deletion, worktree=index/no extras. No unchanged
candidate tests repeated. Logical tree
`2822d2385be80cb1f60f20be705e6b036023c819`; staging receipt
`.gems/p2-0097/staging-receipt.json` SHA256
`0b9563227bbb595a21f5603e8978f69991497cfa49b2d90bcb8cb3fd76611bad`
binds both changed hashes, six-package inventory, modes, locks/protected inputs
and staging guards. Support282b73b5/shared024e9847 equal accepted0094 bytes.
The source/index window was released immediately; no P2 source/index/ref action
followed. Owner0 then reported0098 terminal/normal hooks PASS, exact clean tree
preserved at HEAD `e39ff2a620f8c1f8364ee50f927c348070ecc606`, parent8f5f4ba2.
These history facts use its supplied handoff; no history/status polling.

One ignored derivative of0088 is frozen, not executed:

```sh
/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash \
  --noprofile --norc .gems/p2-0097/acceptance.sh \
  e39ff2a620f8c1f8364ee50f927c348070ecc606
```

Workdir is the vpsadmin worktree; future monitor uses login:false and retains
full command output/authoritative exit. Script SHA256
`6028022b4c76186727f7f2ceaf962830e318cc9f70593e23faba61200ef64704`;
recipe-receipt.json SHA256
`c763b27a44b2c3755ef3a69f058940fd9f97d9be6062355127e98ad2111a7c60`
records exact argv, source/tree, helpers and output schema. Fresh output directory
`.gems/p2-0097-acceptance` must not exist before launch. Original89db6bb2,
0088/0094 helpers and all historical results remain untouched.

The required expected-HEAD argument is checked against the exact committed tree,
clean worktree/empty index/current branch. Logical index contents are compared
read-only with2822; no git write-tree or global ref digest. Guard checks six named
0091 recovery refs plus owner0's immutable0098 current-branch/recovery map:
`.gems/b1-history-7e3nw7i7/protected-ref-map.json` SHA256
`bebd9ad9c536890ff5a6d031539e12f50fcbe80e8e00e1ef151b9736120c4f0d`.
Mutable history receipt.json is not frozen. Unrelated shared branch creation
cannot repeat the0090 false source failure; exact owned/protected refs remain
guarded. Source modes/hashes, locks, immutable inputs, named product/dependency
bindings and six freshly packaged source files are checked.

Copied/derived ignored helpers under0097:

| Helper | SHA256 |
| --- | --- |
| page-check.cjs | 34a4e8eb9259367ac68dd2ee1dcc763ec838044c8c2c59e579c05ada37381a30 |
| page-check.php | f390ba532ef59ae57d05ecb980cae6f4f34f0359e4b2bd1c59d12ae5b2787485 |
| recent-check.cjs | 05bad24fb3e2a592830a9acaa0acd2867d4568542da5be9324885a1b41f2a9fc |
| support-transcript.cjs | e4b185e378e42017f361d2a1c04f2945657acde9392956a1e203a7914977f656 |

They import descriptions/scenarios/responses only from the new normal prepared
output and write to fresh P2_PAGE_EVIDENCE. The13 unchanged actual-helper-derived
read query constants are inlined in the copied model; no historical result file
or retained scratch descriptor is loaded by the new model. This preserves the
authored sequence while binding current output data. Fail-first consumer behavior,
actual PHP/client/templates and ordinary finite strictness remain intact.

Future operation builds one new normal suite; checks current source,19auth/
12metadata inventories/hashes/source/dependency identities; runs builder PHP/
profiles/core-plugin-account bootstrap, three Node files, and copied actual
loginUser/session/CSRF with fresh rows/descriptions. The default8 consumers remain;
new actual CS+EN recent helper gives two4-read renders and third exact query599.
Both localized summaries/zero function warnings, bound2/2/count2, wizard GETform/
location12radio1, export path/address and four language changes are asserted.
The modeled163 result must be ok/missing[]/rejected0. Process exit alone is
insufficient; library-load deprecation stays separate. Same correct actual fixture
derivation/closure binding, kernel cache/substitution-only max-jobs0/no builders,
new suite/rooted parser checks and first-failure/unexpected-kernel-compile stop.

Seven core filenames stay unchanged. current-output retains source/manifests/
dependencies/functions_completed6 and now requires10consumer invocations,
42actual requests,163modeled and4language changes. pages/page-results.json stays
8 ordered rows. New pages/recent-two-visits.json contains CS then EN,4 requests
each with the actual language header; pages/recent-focused-result.json records
thirdRead599 and bounds{id,min2,max2,count2}; pages/support-transcript-result.json
records163. Owner4 received final schema/helper/recipe hashes for0099; it retains
native launcher ownership. Owner0 received the final expected-HEAD/ref contract.

Only mandatory applied-diff whitespace, new recipe/helper syntax (Bash, six
embedded Python blocks, Node/PHP) and pure guard control checks ran. Final pure
controls accept the exact clean committed state and reject wrong HEAD, staged
index or wrong branch without accessing real source/refs/index. Intermediate
pre-history controls remain separately labeled. No acceptance/build/generation,
evaluation/listing, helper replay, service/HTTP/browser/native/CI or reproducibility
campaign. New changed-input prepared output is still required; source equivalence
does not transfer old success. Wire0027 PASS/17 other browser status stay separate.
Lead owns the fresh monitor/acceptance and later two-browser release; reviewer0093
history/A2 and the accepted narrow-fix disposition are retained.0097 terminal,
all P2 effects joined/capacity released, concrete fix ownership retained.

## Scratch remediation0094: R0093-B1 two authored homepage reads

Lead accepted the sole Blocking0093 finding at reviewed clean HEAD
`75d2786f33676c5f2b17c7aadf4b09aed03588b2`, treea95. The original min1/max1
recent route and second-call-rejecting regression were wrong. Unchanged spec308
visits `/` in Czech; its finally311 restores English from `/`. XTemplate::lang_add
preserves REQUEST_URI as prev_url; Lang::change redirects there, so the restore
renders page_index/outage_list_recent again. The prior159 model omitted that
legitimate English homepage read. Original159/0029FAILED/0090 scoped records
remain historical and untouched; they do not prove the corrected contract.

Only ignored scratch was changed. Packet `.gems/p2-0094-3cfflzmq` contains a
reviewable two-path `source.patch` SHA256
`fedeaedd318d1bf49f2c464e1a43c66a7170680bbf0468348945d7fb0d1466c2`;
identity.json SHA256
`9f83d26ad049b8009745d0e64313a09ebe71c4a338ad7b833f5458329f99e21d`.
Both original modes100644 are preserved. Exact bytes:

| Existing owned file | Base SHA256 → scratch candidate SHA256 |
| --- | --- |
| mock/scenarios/support-pages.cjs | 87ba8cc054ae415ed4caf4ac2e0062c3e76e0a87f2c464a90d92822ac80281be →282b73b5657b31a7f3f33a6f7bd749fae7276f63aca02fb3b26b11b155631430 |
| mock-session.test.cjs | c5db26b590020732ded0387b06d14045c4ec50e93ead91cb3614fda9f5b9bf66 →024e9847a00944d903c7bb2cebd98efbfc5499ce410114106c7810a26da97a63 |

The route requires/allows exactly2 reads. The existing owning regression accepts
the first two, checks that one read leaves a missing obligation and two satisfy
it, then rejects the third. Timestamp/key/order/body/method negatives and ordinary
list checks remain unchanged. No production, metadata action/permission, query,
UI assertion, script identity, counter or unrelated fixture change.

The previously realizedc72 store output is no longer present locally. No cause
investigation/reconstruction/build was attempted. Lead accepted isolated copies
of retained0082 runtime/full real role captures and actual0029 helper request
receipts, with the unchanged compatible API/product/dependency context. Current
tracked base bytes match the retained runtime; no fresh-output or historical
metadata equivalence claim. Cached actual PHP/Composer remains available.

Focused commands, using cached Node24.21.0/PHP8.4.28 and the new packet only:

- `node --test --test-name-pattern='support homepage recent read' candidate-runtime/lib/mock-session.test.cjs`:
  1/1 PASS,0fail,263.594591ms; no unrelated tests were rerun.
- `P2_PREPARED_SUITE="$packet/candidate-runtime" node "$packet/recent-check.cjs"`:
  actual outage_list_recent as CS then EN,4 real coerced strict200 requests each,
  both expected localized summaries rendered,0 function warnings; third exact
  recent request599. Bounds/count are2/2/2. Copied helper initializes the real
  client language, selects the matching actual role/locale descriptor and records
  only the nonsecret language header. Existing library-load deprecation disclosed.
- `P2_PREPARED_SUITE="$packet/candidate-runtime" P2_PAGE_EVIDENCE="$repo/.gems/p2-0088-acceptance/pages" node "$packet/support-transcript.cjs"`:
  new copied model includes the actual helper-derived EN request sequence after
  languageTo(1), before the next admin case. **163** requests accepted,
  ok=true/missing[]/rejected0; the +4 are the restored-English homepage and its
  three entity reads. Both localized homepage visits occur in authored order.

Source/scratch JS and copied PHP syntax pass. All P2 effects joined. The copied
model is303ea8bb112337eae568b10d6bca2c1058e62f2bdea2be8028a9347277d64ea3,
from immutable0723d4b2; separate model-review.diff47698a2d makes that change
reviewable without applying a patch to the historical helper. Focused results,
localized HTML and exact inputs are retained. A scratch emitter's newline-format
repair retained its original emitted bytes separately; no PHP check was repeated.

Browser redirect/navigation was established by the accepted source finding,
not executed here. The actual helper/strict-dispatch checks prove two matching
render/request sequences and the modeled163 proves sequence consistency; neither
proves live browser lifecycle or makes the old unknown teardown diagnosis pass.
Reviewed HEAD/tree/source/index stayed clean, original helpers/raw/159 receipts
were hash-checked unchanged. No tracked apply/stage/ref/history or generation,
evaluation/listing, DB/service/HTTP/browser/guest/native/CI action.

Required later adaptations are described only: use the accepted two source hashes
and new source guard after application; one current-source prepared build; validate
two recent results (CS and EN) with8actual reads, both summaries and third-call
rejection; use the new163 model. With the unchanged eight default consumer
invocations, expected totals become10invocations,42actual requests and163modeled
requests, while six unique functions/four language changes remain. Preparation
and native receipt guards must reflect those new actual outputs; original89db6bb2,
159 receipts and0089 launcher remain untouched. No full launcher was adapted or
run. Lead will inspect/batch this exact patch and owns source/history/acceptance;
reviewer reported B1 as the sole new finding and permits narrow-fix lead inspection.
Wire0027 PASS/17 other browser status remain scoped.0094 terminal/capacity
released, concrete fix ownership retained, reviewed source held.

## Completed0029 guard diagnosis0090: overall FAILED, retained proof reconciled

Lead accepted the completed0029 scoped preparation/consumer/closure proofs and
0090 read-only reconciliation after sampling actual receipts. Operation0029
remains overall FAILED; original89db6bb2 and raw artifacts stay unchanged.
No regeneration or wrapper-status repair. Owner0 now holds exclusive0091
source/index/history authority for exacta95 with normal hooks. P2 source fixes
remain owned, capacity released; this disposition uses supplied facts only,
without artifact rereads, checks or source/ref action.

Lead-supplied terminal0029: tool63966 exit1/92s, all owned work joined, exact
recipe89db6bb2 at HEAD642c3332/stageda95d3a83. It printed the completed
preparation/consumer/closure message before a Python final-guard failure. No
operation0029.log was created; original tool output remains with runtime. This
entry does not relabel0029 PASS, and no acceptance/consumer/build was rerun.

Exact assertion: first embedded Python block in unchanged acceptance.sh,
line11 hashes **all shared-repository refs**, comparing the staging receipt's
refs_sha256. Final guard lines1–10 passed (receipt, HEAD, logical staged tree,
worktree/index and exact six paths); later file/lock/helper/product checks were
not reached by that final guard. Current index entries were compared read-only
with the existing a95d3a83 tree object, avoiding git write-tree or index writes;
they match exactly. All six staged hashes/modes and working bytes match the
accepted staging receipt; no source/index bookkeeping failure was found.

The exact sole delta is an unrelated branch added in the shared bare repository:

| Ref identity | Before staging / current |
| --- | --- |
| refs/heads/2026-11-30-vps-deployment-test-split | absent →31586a347d3d99ef75c0fc980b5a8633058f80c1 |
| Its loose-ref timestamp | 2026-11-30T16:10:28.614413Z; staging receipt15:53:41.588043Z |
| Owned refs/heads/2026-11-29-ci-test-performance | unchanged642c3332f33122683f31e76f18059f88d7f46866 |
| Old canonical10334-ref digest | 2ac80b47b1e156f9a408c0977ea978908176629c2501667f08f51f412a083c43 |
| Current canonical10335-ref digest | c09a2d199599feb8ac251773ee6d7e53e47ec90c27278a7ae1a88f60d8d5da9a |

Removing exactly that new ref line **in memory**, without a Git mutation,
reproduces the old full digest. Thus every prior ref, including owned/protected
refs, is unchanged; this is not an inference from a changed aggregate alone.
No other recent loose ref/reflog candidate was found. No other branch's commit
content was inspected or changed.

The allowed small read-only reconciliation then checked every remaining original
guard assertion, replacing only its write-tree call with the read-only index/tree
comparison and the broad ref assertion with the exact demonstrated normalization.
Original recipe/hash, refs and all raw/per-step artifacts stay untouched.
Source, six modes/hashes, locks, protected receipts/helpers/raw inputs, named
product bytes, Composer and dependency bindings all PASS unchanged. Optional Git
locks were disabled. Same product-sourcex89 is linked by the retained quick root
and current suite; rooted parser bytes match tracked tests/php/webui-metadata.php.

Retained0029 build/current-output/config/closure and detailed consumer files were
compared in place, not rerun. They agree on the exact actual inputs:

- Suite `/nix/store/c72l2jzba2wk1agif1yipvk4bdqw58kh-webui-prepared-suite`,
  derivation palw8zw6l1l5gx7lxnipfawd98krdl26.
- Fixture `/nix/store/qpxgx1p96w86k44qpg8vmkmn0bq2gf7a-nixos-system-nixos-26.05pre-git`,
  derivation dcdkib1cihvagm0abl69snmh5hdmh6gk; actual kernel hmjinny6...linux6.12.118.
- source_id `386dd4fe340f7924611a176f6323deecc1c9a2caed818893e25ff767740ab239`,
  dependency input `a95363e2d58c2f6aeb3b3c57718777b79172ff4d6b802f4e3cb880f56aefea3f`.
- Auth manifest `91dd8d2ad4624ca79a9be0c4c50dce2537f4d9d9195a4faa2a9e0fe722c98b21`;
  metadata manifest `0a334097f44d48f8b394a9e65eabc177647e35a32b2c6f169fe1b0e9b60af3fa`.

All19auth/12metadata hashes match the manifests; source/dependency identities
agree between families and current-output; all six packaged source bytes match
stageda95. Actual built fixture equals evaluated/configured toplevel and closure
receipts; requisites include this new suite/rooted parser. Retained Node log
reports29/29 PASS0fail. Actual loginUser/session/CSRF marker,8default completed
consumer results plus recent result, expected render flags/zero function warnings,
wizard GETform/radio1, export path/reserved address, four language changes and
38actual requests are self-consistent. Modeled159-request transcript is
ok/missing[]/rejected0. Normal builder PHP/profile/bootstrap and cached-kernel/
actual closure stages completed before the final guard; their accepted recipe
scope is retained, with no guest claim. Existing library-load deprecation remains
disclosed separately. No historical metadata equivalence or speedup inference.
Reuse is limited to these actual derivations, source/input bindings and manifest
bytes. A later commit, same logical tree or rebuild alone does not establish
future prepared-output equivalence; native input binding remains owner4's scope.

Smallest disposition is to retain0029 overall FAILED while accepting these
completed scoped proofs with this read-only guard reconciliation; no generation,
consumer replay or wrapper-status repair is needed. For a later recipe only,
guard HEAD, logical source/index and explicitly owned/protected refs; unrelated
shared-repository branch creation should be diagnostic rather than a source
failure. Preserve the original89db6bb2 script and require a separately released
adaptation before changing any guard. No such recipe edit or new execution was
performed in0090. Lead owns acceptance/future operation decision. Owner4 received
the exact current artifact/binding facts without a duplicate inventory request.
Original wire0027 PASS and17 other pending browser scopes remain unchanged;
browser/native/HTTP parity and original unknown admin-monitor teardown remain
outside these proofs. Source/index/ref hold persists, no history action.
0090 terminal/all P2 effects joined, capacity released and fix ownership retained.

## Staging/preparation0088: six-path candidate held, command prepared

Accepted0082/0083 staging-only package; verified retained implementation/
workspace_write/Sol-xhigh roster and exact HEAD
`642c3332f33122683f31e76f18059f88d7f46866`, initial empty index and only the six
accepted modified paths. No patch reapplication or tracked byte edits. Staged
exactly mock-api.cjs/mock-api.test.cjs/mock-controller.cjs/mock-journey.cjs/
mock-session.test.cjs/mock/scenarios/support-pages.cjs beneath the existing
browser lib directory. All modes100644;310 insertions/29 deletions. Logical tree:
`a95d3a83419482e48ff178a97c63b8c74536a7b7`. Worktree=index; no extras;
HEAD/refs, locks,35 original preserved captures and protected0063/0082/0083
evidence/helpers/raw inputs unchanged. Technical source/index window was
released immediately after staging; all effects joined and candidate stays held.

Receipt `.gems/p2-0088/staging-receipt.json` SHA256
`a92bb162431cb4dae1cbf27c8acfd640f0ad6c1ca8664ce2b1f26ca0541d48c1`
contains full six hashes/modes, logical tree, protected evidence and guard results.
They match accepted source-quick055093a8 plus owner4 final.json: mock-api1ff1c16b,
controller4e5d068e, journey3348f04e, mock-api.test629b0878, sharedc5db26b5,
support87ba8cc0. No commit/ref/history/push action.

Concrete future invocation from the vpsadmin worktree, with monitor login:false:

```sh
/nix/store/9g53s4a9kv7k5xbfjhyaxjymgw62di6r-bash-interactive-5.3p9/bin/bash \
  --noprofile --norc .gems/p2-0088/acceptance.sh
```

Canonical script SHA256
`89db6bb245af3588948d67570b2cd5093847d15202a0a4d29f645849c44d0fff`.
It adapts immutable0063 acceptance d08e8dd0; the original and all0082 helpers
remain untouched. Its early143b67f3 draft is retained but superseded. A minimal
derived0088 page driver34a4e8eb stops/nonzero at the first failed consumer,
render or strict request; copied PHP12e20da2 is byte-identical to0082. The
original transcript helper0723d4b2 is reused. No native launcher is created.

Only recipe checks ran: Bash syntax, six embedded Python AST parses, inline
Node/derived-driver syntax and pure control-flow cases with simulated failures
at list/language/wizard (stop at1/4/8 calls respectively, exit1). No helper,
unit, package/evaluation/listing, capture/generation or service ran. Preparation
caught/corrected two command assumptions: `/bin/bash` is unavailable here, and
Composer copies dependencies into vendor rather than linking their source output
paths. Guarding now uses the actual Bash store path, accepted dependency-output
equality plus locked Composer inputs and five named loaded vendor-file hashes.
No dependency discovery or rebuild was needed.

Future script guards exact base/staged tree/six source modes/hashes, no unstaged
source, refs, locks and retained evidence before/after. It builds one normal
new `.#webui-prepared-suite`, checks the packaged six source files,19auth/12metadata
inventories/output hashes, common source/dependency identities and current auth
source root. Successful normal builder includes packaged PHP six profiles and
isolated core/plugin/account bootstrap. Three Node files run from the new root.
The existing actual loginUser/session/CSRF helper gets fresh source-authored
descriptions/current-user/language rows; unchanged helper bytes are copied into
new evidence so its PHP session cannot mutate historical0056 files.

Fresh evidence root is `.gems/p2-0088-acceptance`, which must not already exist.
The derived0082 consumer helper imports only P2_PREPARED_SUITE and writes to
fresh P2_PAGE_EVIDENCE: default8 consumers, recent-only and explicit transcript.
Assertions require full completed renders/expected flags/zero function warnings;
wizard GETform1/location12radio1; export path plus203.0.113.50; four language
changes/12requests; recent Czech content/4requests; transcript159 accepted calls,
ok=true/missing[]/rejected0. Process exit alone is insufficient. Library-load
deprecation stays disclosed separately. Cached named-product/dependency equality
is guarded; no historical metadata-byte equivalence or browser success claim.

Seven core output names remain build.json/prepared-suite-path/current-output.json/
webui.json/closure-paths/closure-build.json/fixture-requisites. current-output
retains suite/source_id/dependencies/auth_manifest_sha256/metadata_manifest_sha256/
functions_completed=6; this now means six current named consumers, not the old
0026 six. Added fields list those names,9 invocations,4 language changes,
38 actual client requests and159 modeled requests. Detailed consumer receipts
are now pages/page-results.json (8 ordered rows: list,VPS,exports,language×4,
wizard), pages/recent-results.json and pages/support-transcript-result.json.
Owner4 received these exact schema changes and final recipe/source hashes for0089.

Actual fixture closure proof reuses the accepted0063 derivation expression;
its outPath must equal evaluated webui fixture toplevel. closure-paths line2 is
the actual kernel store root, realized cache/substitution-only with max-jobs0/
no builders before the normal actual fixture-toplevel derivation build. Requisites
must contain the new suite and its rooted parser must exist. No guest, HTTP,
reproducibility, wire/backend/descendant replay; stop first failure or unexpected
kernel compilation. Cost remains uncertain/cache-dependent. Lead's fresh monitor
owns exact nonlogin invocation, authoritative exit/log and all effects. Source
stays held; normal hooks/history/affected independent review precede the later
two-browser run. Real-wire0027 PASS and17 other pending browsers remain scoped.
0088 preparation is terminal/all effects joined; capacity released and fix
ownership retained. No future acceptance command was executed by P2.

## Support correction0082: source/quick complete, unstaged

Base HEAD `642c3332f33122683f31e76f18059f88d7f46866`, tree
`80b368e3442c15619a1cd51faf69d3396ad82e82`; initial source/index clean,
retained implementation/workspace_write/Sol-xhigh roster verified. Read design
0078 before edits. Only owned scenario `support-pages.cjs` and nearest existing
`mock-session.test.cjs` changed; the latter also contains owner4's coordinated
0083 changes. No product/projector/schema/dependency/lock or domain assertion changes.
All source stays unstaged. Owner4 owns its four disjoint diagnostic files and
the final combined Node quick batch, not P2's helper checks.

Finite corrections preserve the authored eight cases:

- User OOM create/edit now expect ignore→notify, keeping fields, role, order and
  CRUD requirements. Tests reject other bodies, methods, queries, role and order.
- Support user component.index reuses its existing authored component rows.
  Exact affected-tab includes are added beside existing detail variants; shared
  member-resources accepts `cluster_resource` as well as `environment,cluster_resource`.
- Own-user GET/PUT `/users/2` uses real user show/update declarations, strict
  identity and only language2/1 bodies. Four required reads and two CS→EN cycles
  are finite/ordered; the same typed user row changes, so later current/show reads
  reflect the preference. Admin/global/anonymous permissions are not promoted.
- Full export rendering exposed the missing embedded address. Lead released
  export501→host-IP502/`203.0.113.50`, using resourceRow's resolved/path-parameter
  convention and the existing export's user2 ownership. Actual HaveAPI constructs
  even a resolved association through target.show; architect/lead then released
  support-only host_ip_address index/show for both roles. Actual retained user/admin
  captures validate show; no GET route or shared/anonymous action was added.
- The unchanged spec's Czech homepage visit calls actual outage_list_recent.
  Its recent_since/order request originally failed599. Lead released one exact
  separate recent route: exactly those two keys, PHP date('c') shape plus valid
  calendar timestamp, order oldest, no body, min/max1 from the single authored
  homepage visit. Ordinary list matching is unchanged. Tests reject malformed/
  impossible timestamps, wrong order/method/body, duplicate/missing/extra keys
  and excess calls, retaining ordinary list positive/negative checks.

Actual compatible PHP/HaveAPI probes replace only network transport with the
existing Scenario over local child stdio. Every coerced request is dispatched
during the owning function, rather than assigned a successful response afterward.
No listener/service, DB, API, browser or guest runs. Baseline0074/0075 receipts
are reused; export-warning/recent-query baselines and their fixed proofs are saved.
The intermediate missing-target.show error remains in the tool transcript and
gap report, not a separately retained raw JSON file.

| Candidate owning consumer | Result |
| --- | --- |
| Authenticated outage_list | Full render/expected summary,8 real reads200,0 new function warnings. |
| Admin outage_affected_vps | Full render/hostname,5 real reads200,0 warnings. |
| Admin outage_affected_exports | Full render/export path and reserved address, same5 reads200,0 warnings after typed row/descriptor correction. |
| Lang::persistUserLanguage | All four actual CS/EN changes complete;12 real GET/PUT requests200,0 warnings. |
| print_newvps_page1 | Complete render,4 real reads200,0 warnings. Robust DOM query finds exactly1 location12 radio inside the actual GET form named newvps-step2. The first local probe wrongly expected POST; corrected against saved HTML without rerunning the renderer. |
| outage_list_recent | Czech authored content rendered;4 actual reads200,0 warnings after exact query correction. |

The existing PHP8.4 pagination nullable deprecation still occurs at library load;
it is disclosed separately from function warnings. Passed list/VPS/language/wizard
checks were not repeated to repair the export field. Actual product/dependency
equality is reused for named helpers/templates and exact cached dependency outputs,
not whole-package equality or old generated bytes. Scratch runtime is a copy of
5z2s suite with six retained full real API role/locale captures for pure projection;
no capture, source generation or manifest refresh was performed. This is not a
fresh prepared-output or HTTP/browser claim.

An explicit modeled API sequence follows all eight authored case steps, combining
retained real helper-emitted reads with literal authored mutations/queries and
both CS→EN cycles, including intervening localized reads. Final159 requests are
accepted; Scenario.result() ok=true, missing[], rejected0. No direct counter,
minimum, ordering or route changes manufacture this result. The draft receipt
is retained; its model's localized-read placement was corrected before final
proof. The final model proves matching/state/minimum self-consistency, not actual
browser emission, issuer HTML, CSRF/navigation/render parity or worker lifecycle.
Original admin-monitor teardown remains unclassified; owner4's0083 diagnostics
are independent and do not retroactively supply its missing receipt.

P2 initial15 focused session tests passed; syntax for both owned files and the
disposable PHP/Node helpers, plus whitespace checks, passed. Owner4 supplied the
single final combined3Node disposition: initial28/29 PASS665.549ms; its own new
stdout capture swallowed Node test IPC. It fixed only mock-api.test and reran
that changed file8/8 PASS225.206ms, retaining unchanged21/21 session/auth PASS.
Thus all29 have passing relevant-input coverage; no single29-green-batch claim.
Owner4 receipts: `.gems/p5-0083-quick/{receipt.json,final.json,node.log,mock-api-after-fix.log}`.
All effects joined; shared/scenario hashes equal the frozen handoff. No duplicate
combined batch was run by P2. These clocks do not establish a browser speedup.

Exact owned bytes: support SHA256
`87ba8cc054ae415ed4caf4ac2e0062c3e76e0a87f2c464a90d92822ac80281be`;
final shared test (including0083) SHA256
`c5db26b590020732ded0387b06d14045c4ec50e93ead91cb3614fda9f5b9bf66`.
Both original modes100644 preserved. Ignored scratch
`.gems/p2-0082-134z9qf7` retains baseline/fixed page JSON/HTML, helper inputs,
explicit transcript and owned-with-shared.patch. Source/quick receipt
`source-quick-receipt.json` SHA256
`055093a870516cb4e07900f90966064f3d552ca9ddd2ab47cc6a4fa7c6c0d2e7`
binds base/candidate modes/hashes, six raw input hashes, named equality receipts,
helpers and result hashes. Patch SHA256
`ade3c982b5607eb67420c728d61c796c0f87bb565995a0df2ecb5dc4103ce839`.
Shared patch includes owner4's accepted edits and must
be assembled with its four independently owned paths, not applied twice.

Later changed-input acceptance must adapt the existing0063 acceptance machinery,
not add another launcher now: guard642c3332 plus the eventual accepted coherent
staged tree/six exact paths; build `.#webui-prepared-suite` once; validate fresh
source/manifests/profiles/bootstrap and run the existing three Node files there.
Reuse the accepted loginUser/session/CSRF probe with fresh descriptors. The
current helper now accepts `P2_PREPARED_SUITE` and `P2_PAGE_EVIDENCE` to bind all
imports/inputs/results to the new output and a fresh evidence directory:

```sh
P2_PREPARED_SUITE="$prepared_suite" P2_PAGE_EVIDENCE="$evidence/pages" \
  node "$packet/page-check.cjs"
P2_PREPARED_SUITE="$prepared_suite" P2_PAGE_EVIDENCE="$evidence/pages" \
  node "$packet/page-check.cjs" recent-only
P2_PREPARED_SUITE="$prepared_suite" P2_PAGE_EVIDENCE="$evidence/pages" \
  node "$packet/support-transcript.cjs"
```

Use cached/declared Node; packet is0082 scratch. Driver process success alone is
insufficient: assert8 completed default consumer results with0 warnings, correct
expected render flags, wizard location12/form1, reserved address/path in export
HTML; assert the recent result completes/render flag/4reads and final transcript
ok/missing[]/rejected0. Retained read transcripts remain bound to named unchanged
product/dependency equality; fresh metadata/responses come only from the new root.
Helper root/output adaptation received syntax checks only; actual fresh output
remains the acceptance dependency. Retain fresh manifest/input/output receipts.

Because the suite changes, reuse the existing actual-derivation fixture-toplevel
closure proof from0063 (not a serialized store-path installable), confirming the
new suite/rooted parser. Require cached/substituted kernel with max-jobs0/no
builders, stop first failure/unexpected compilation. No repro repeat or backend,
wire/descendant replay; preparation cost remains uncertain/cache dependent,
lead-monitor owned. All required commits/hooks and affected review precede later
two-browser integration. Real-wire0027 PASS is retained; other17 browsers remain
pending. Source/quick package is terminal, all P2 effects joined, exclusive edit
window released and concrete fix ownership retained. No stage/commit/ref/push,
generation/build/CI/native action was launched.

## Support-pages diagnosis0074: completed0027 boundary

Diagnosis only at reviewed HEAD `642c3332f33122683f31e76f18059f88d7f46866`,
tree `80b368e3442c15619a1cd51faf69d3396ad82e82`; source/index remain clean.
Lead subsequently supplied terminal0027: command92118 exit1, all joined,
1099.93s; **wire PASS**, support/incident-escalation FAIL. No P2 sibling read,
runner polling, watcher, retry or source mutation. Owner3/4 own incident and
accounting/binding respectively; their scopes are not diagnosed here.

Authoritative completed support output:
`/tmp/p5f-642c33.wfvCyDNf/state/os-test-webui-fd1a3b33/test-runner.log:4640–5000`;
operation artifacts `.gems/p5-local-focused-3-642c3332f331.QRflPOFE`.
The support outer example failed220.6s (script253.03s, supplied escalation).
24 Node units and PHP all6profiles PASS, then Playwright3/8 PASS: user incidents,
admin incidents and admin OOM CRUD. Five failures reach distinct boundaries:

| Boundary | Observed evidence and supported cause |
| --- | --- |
| First: user OOM create | Log4710–4750, spec188/helper support.cjs83: expected `Rule added`, received `Failed to add rule / Fixture request contract failed`. Earlier OOM list/show/rule-list assertions reached. Authored spec requires ignore→notify, while scenario145 requires notify→ignore. Actual prepared dispatcher reproduces create(ignore)599, fixture-notify200 and authored-notify edit599; admin-ignore200. User edit/delete/logout were not reached. |
| Public outage → user login | Log4784–4820: public list/detail assertions pass, then login returns Chrome HTTP500. Actual authenticated `outage_list()` reproduces Error at `outage.forms.php:913`, component selector on false after environment/location/node.index; user actions omit `component.index`, while admin declares it. `public/index.php:158–161` preserves the first public access_url, so the login helper's about visit does not replace the outage-list target. This is a concrete reachable post-login target failure consistent with500; original PHP fatal/trace payload is unavailable, so exact failed redirect URL is not established. |
| Admin affected-VPS tab | Log4853–4874, spec369: filter fields render; expected hostname row absent. Actual function1201 requests includes `vps,user,environment,location,node`, which strict scenario165 rejects599. The following export-tab include `export,user,environment,location,node` also reproduces599; that browser step was not reached. Existing detail includes `vps`/`export` still return200. |
| User monitoring language restoration | Log4906–4933, spec507: logout expects English, gets Czech. Earlier list/detail/ack/ignore and localized page assertions reached, although a finally failure can obscure an earlier error. Actual `Lang::persistUserLanguage` reproduces ActionFailed at Client.php344 after language.index→user.show599. Support declares user.show but has no GET `/users/2`; user.update and PUT `/users/2` are also absent. This proves a preference-persistence contract gap; the precise browser navigation/cookie/CSRF sequence causing the final Czech value is unproven. |
| Admin monitoring teardown | Log4965–4979: only outer AggregateError is printed; no test-body assertion failure. Exact missing requests/counts versus disposal error cannot be recovered from this output. Do not count this as a proven independent product failure or a fully passing browser test. |

All five failures include generic `Mock journey verification/cleanup failed`
at mock-journey.cjs27. Nested errors are hidden; the retained fixture-log has no
support fixtureResult receipt. Existing controller still attempts verify then
reset even after failed verification, and the manually owned request is disposed
afterward. Later support cases start and reach their own assertions: no old
disposed-request/begin-refusal cascade is observed. Missing later calls after
early failure can also fail whole-journey verification; exact runtime minima and
reset/disposal outcomes remain unknown without the nested receipt. Do not lower
required cardinalities or assertions to remove this secondary failure.

No-network probes use the actual prepared output
`/nix/store/5z2s1g9mizsnjr5y3h4139q8knx89ynl-webui-prepared-suite`.
P5's supplied0076 reconciliation confirms current binding complete/valid and
preflight_reuse false: same input/suite/fixture and full dependency identity,
but metadata manifest118c29e2 differs from0026's2fd1a758. Old full snapshots
are unavailable; no signing-key-only or semantic-equivalence claim. No P2
binding recheck was performed.
Five named suite source files are SHA-equal to this checkout. Six named product
helpers are SHA-equal current source/y1 retained source/qi3 cached package;
the accepted0056 dependency-output equality is reused, without whole-package or
historical metadata-byte equivalence claims. Node dispatcher observation60ms;
PHP input preparation plus two helper processes261ms. These are failed-interface
diagnostics, not browser timing/speedup. PHP emitted the existing8.4 pagination
nullable deprecation at library load; neither function recorded further warnings.
Ignored commands/results/equality/inputs:
`.gems/p2-0074-hxi_s5bk/{dispatch-check.cjs,dispatch-results.json,helper-check.php,helper-inputs.cjs,helper-input.json,helper-results.json,helper-equality.json}`.
Receipt SHA256 `520156b70c6479872c053012b7b95120c6acece2dd40293f4e89aecdec0874ec`.
Commands were cached Node24.21.0 on dispatch-check/helper-inputs and cached
PHP8.4.28 on `helper-check.php helper-input.json locale|outage`; no network
transport can escape the finite overridden HaveAPI sendRequest.

Smallest proposed correction is the owning support-pages.cjs contract: align
user OOM create/edit with the unchanged authored ignore→notify assertions;
declare real user component.index using its existing finite component rows;
accept only the two demonstrated tab include values with the existing consumed filters;
declare role-available user.update and exact own-user show/language-update rows,
finite English/Czech payloads and persistence consistent with the authored test.
Fresh role metadata must validate availability; no permission promotion/fallback.
Do not change production PHP, projection engine or broad query acceptance.
If needed, a separate tiny owning journey diagnostic should expose only bounded
nonsecret route IDs/counts and error phase/class, retaining original errors and
verify/reset/disposal behavior; raw exception payloads/credentials are unsuitable.
No candidate patch was prepared under this diagnosis-only release.

Smallest next proof after release: same in-process strict dispatcher with exact
create/edit/query positives and unknown-body/query/method negatives; full actual
outage_list/affected_vps/affected_exports and actual language-persistence helper
through their rendering/requests against corrected role projections/typed rows.
Use these established compatible inputs, then one fresh shared-output acceptance
for changed scenario inputs. Stop on the next missing action/route/row rather
than infer success; any remaining HTTP/navigation/localization symptom needs a
separately released bounded actual-service/browser check with retained diagnostics.
0026 remains valid for its six read functions and two outage-detail includes;
it did not execute OOM mutations, authenticated outage-list component selector,
affected-tab functions, language persistence or full journey cardinality. No
repeat generation, wire/backend/descendant replay or guest run was launched.
All P2 probe effects joined; package terminal, capacity released, fix ownership
retained and source held for lead disposition.

## Fresh-output acceptance0026: accepted PASS

Lead accepted0026 on frozen staged tree
`80b368e3442c15619a1cd51faf69d3396ad82e82`, base
`15a293e3d6287483b5ec111acd3aa828c4a7e36f`. Terminal command81828 exit0
in146s; all owned command work joined. New prepared-suite output prefix
`5z2s1g9mizsnjr5y3h4139q8knx89ynl` (m2gcsk6...drv) and actual fixture
output `l8aa9qd6jjrzkqdxh3divsl7nlgsvx06` (rp3655...drv) are bound by the
existing `.gems/p2-0063-acceptance/` build/current-output/config/closure receipts.
Lead verified exit, actual closure, six page results and final source/index guards.

Accepted scope:24 generated Node units; builder packaged PHP/profile/bootstrap;
actual product loginUser/session/CSRF;6 full owning functions with0warnings;
22 strict actual-client requests,2 canonical GETs and6 query/method negatives;
current identities and actual fixture closure. No guest or unchanged
reproducibility repeat. This entry records the lead-supplied disposition only;
P2 did not reread artifacts, run checks/builds or mutate source/index/refs.

Original runtime0024 remains FAILED. Actual browser parity and remaining real
wire assertions are still pending. Owner4's accepted three-script launcher
awaits the final committed/reviewed HEAD. Source/index/history window belongs
to owner0 package0070 for exact5-path folding with normal hooks and exact-tree
preservation. Source, packet and receipts are held stable; P2 capacity is
released and concrete source/fix ownership retained. No new operation is started.

## Source/index window0068: exact five paths staged

Lead accepted0063/0065 and released the exclusive bounded source/index window.
Capacity confirmed. Verified initially clean published HEAD
`15a293e3d6287483b5ec111acd3aa828c4a7e36f`, treeca494b4e, exact accepted
patch7623a096 and identityf66d8d53, all5 base/candidate bytes and original modes.
Applied that exact patch and staged only its5 modified paths:118 insertions,
12 deletions. New protected logical staged tree
`80b368e3442c15619a1cd51faf69d3396ad82e82`; HEAD remains unchanged15a293e3.
Worktree equals index for all owned paths; no extra or unstaged changes. Locks,
protected refs/modes and all existing0056/new packet helper/input/raw evidence
hashes remain unchanged. Receipt `.gems/p2-0068-staging-receipt.json` SHA256
`e608a68a279db049ec16bf69fb248592c07879d178cf5bfbca7552f43f0f1c80`.

Terminal mutation-window release reported to lead before this prose. Candidate
stays staged/held for the single lead-owned fresh-output acceptance operation.
Frozen launcher remains SHA256
`d08e8dd0369cc82f4afb2eabce24baef66a85b4218eef1b9f530576a9d3a5e93`;
prepared invocation, not run by P2:
`bash .gems/p2-0063-uc210382/acceptance.sh 80b368e3442c15619a1cd51faf69d3396ad82e82`
with tool login:false. No commit/ref/history/push, build/generation, service/HTTP,
browser/guest/native/CI or test rerun occurred. Normal new24-unit/parser/profile/
actual-login+6page/strict-request/closure proof remains pending lead execution;
no unchanged reproducibility/backend/descendant replay. Later focused3script scope
and remaining17 browser obligations remain as architect/lead recorded.

## Coherent scratch correction0063/0065: source and quick complete

Lead's sufficient support brief and companion incident-escalation release were
implemented together; architect0062's actual-consumer section was read/reused.
Exact clean base remains `15a293e3d6287483b5ec111acd3aa828c4a7e36f`, tree
`ca494b4e5d08a8bf282ba5c6456644f8b27f8e5a`. No tracked source/index/ref/apply/
stage/commit, build/generation, API/DB/service/browser/guest/native/CI action.
Accepted0056 patch53d4a169 and identityb2c8fb10 remain byte-immutable.

Combined five-path patch `.gems/p2-0063-uc210382/combined.patch` SHA256
`7623a096956ca64fb2a04372c126d4adc734c12050a67f426ea29ba76fa82e31`;
identity.json SHA256
`f66d8d539584ecf3c80908b533994e4b149aa337ddf3fbf580578d526a43e9f3`
records exact base/candidate/probe/equality/result hashes. Paths: accepted0056
refresh PHP, shared session and existing session unit file, plus
`mock/scenarios/support-pages.cjs` and `incident-escalation.cjs`. No product,
projector, dependency/pin/lock, new framework or domain assertion changes.

Support adds actual role-available assignment.index, authenticated OOM task/
usage/stat and monitored-event.log indexes, anonymous outage.handler/update
indexes. Nested typed rows are explicit: two tasks matching the report's invoked/
killed process IDs/names, one memory-usage/stat row, and one authored monitoring
log per existing event. Existing public handler/update collections stay as
already authored. Only include=vps/export are added to the two existing outage
query predicates. Companion adds user assignment.index/admin mailbox.index and
their role-pinned finite GETs. Those reports explicitly have null assignments/
mailboxes, so these exact selector collections are empty by scenario design;
no unknown-route or default-empty-success fallback is added.

Actual full owning-function results (cached relevant product/client equality,
finite transport only): support incidents, OOM, public outage and monitoring,
plus incident-escalation incident_list user/admin all COMPLETE,0 warnings and
nonempty rendered tables containing expected authored text. Render sizes are
5038/9860/3720/6980/9715/11968 bytes; hashes/calls are in
candidate-seam-results.json. The actual client runs input coercion and typed
Resource/ResourceInstanceList handling; only sendRequest is replaced. All22
recorded requests match the candidate's strict authored dispatcher. The partial
probe does not lower or falsely verify full-journey required mutations/counts.

Retained0059 four baseline failures are reused. Companion baselines reproduce
missing selector resources at functions.lib.php727; fixed user/admin render to
completion. The two canonical outage GETs reproduce baseline599 and candidate200;
six unknown include/query/method cases remain599. Actual probe initially omitted
an owning include only reached after the prior failure; added real lib/vps and
forms/incident_policy in normal order. Existing incident.catalog supplies its
already-declared selector; no speculative product defect/action was invented.
All six functions and dispatcher checks then complete without a next missing
row/action/request. Scope stops at these owning functions, not full UI parity.

24 Node units PASS (512ms), including strict query/method, nested-row identity
and role-specific selector negatives. PHP1/JS4 syntax, five-path apply-check and
whitespace pass. No Ruby/Nix source changed. Scratch role projection uses explicit
retained full raw captures, clearly distinct from a fresh prepared-suite result.
Relevant13 product/helper/template/composer files match current source, actual
0024 derivation source y1 and cached qi3; exact dependency output equality from
0056 is reused. Baseline/render/strict-call probes and inputs remain in scratch.

Prepared changed-input acceptance (not run):
`bash .gems/p2-0063-uc210382/acceptance.sh EXPECTED_STAGED_TREE`, with monitor
login:false after lead's coherent source window. Launcher SHA256
`d08e8dd0369cc82f4afb2eabce24baef66a85b4218eef1b9f530576a9d3a5e93`;
Bash and two disposable adapter JS syntax pass. One normal
`.#webui-prepared-suite` build only; no unchanged reproducibility repeat. New
output supplies24 units, actual PHP/parser/bootstrap, real loginUser and all6
page-function inputs,22 strict requests,2 canonical GETs and negatives. It guards
source/locks/product bytes, records current family identities/hashes, evaluates
actual config, and uses the true fixture system derivation to bind the changed
prepared root into its closure (cached/substituted kernel only). Outputs under
`.gems/p2-0063-acceptance/`; no historical dh7 output is accepted for new inputs.
Uncertain cache-dependent normal preparation/system realization may take minutes;
stop first mismatch, missing action/row/request or unexpected kernel compilation.
No listener or guest is launched. Original0024 remains failed; no browser speedup
or whole-suite success claim. After coherent commits/review, architect recommends
only support-pages +incident-escalation +wire first; the other17 browser scripts
remain pending. Lead owns all execution/source/commit/review releases. Concrete
fix ownership retained; this technical scratch package is terminal for acceptance.

## Runtime0024 shared-boundary diagnosis/scratch package0056

Technical package terminal/source-quick ready; source held clean at exact reviewed
`15a293e3d6287483b5ec111acd3aa828c4a7e36f`, tree
`ca494b4e5d08a8bf282ba5c6456644f8b27f8e5a`.0024 remains overall FAILED:
tool58055 exit1/all effects joined,2864.7s,19 mock+wire/two parents failed.
P2 investigated only concrete source/runtime boundaries; owner4 owns accounting/
binding0057, accepted separately. No tracked source/index/ref change, build,
generation, DB/API/listener/browser/guest/native/CI or retry was performed.

**Wire:** completed81.63s example again passes the first packaged PHP contract
and actual OAuth state/code/callback/session join. New finite diagnostics report
phase=replay, child1, RuntimeException/code0/helper32. Real refresh produced new
access/refresh tokens and same-user readback before the replay check. The replay
request was rejected with IdentityProviderException; its subsequent assertion
`getCode() === 400` failed. Pinned League GenericProvider::checkResponse obtains
exception code from an optional response-body field, default0, not the HTTP
status. Thus this test assertion does not establish a product replay defect.
Actual0024 response HTTP status is not retained by that old assertion; do not
claim the observed response was400 merely from an exception.

Scratch correction observes only actual response status via the existing Guzzle
client's on_stats/TransferStats callback and resets it before replay/revoked
requests. Both existing strict assertions continue to require actual HTTP400;
no acceptance of401/500/code0 as a substitute. All token rotation, identity,
replay, old-token and revoke assertions remain. Actual pinned League/Guzzle
MockHandler exercises the real rejection response plus the extracted actual
helper replay/revocation blocks without network: baseline fails even real400;
candidate accepts only400 and rejects401/500 for both blocks (12cases). Real
wire execution is still required for its actual server status and remaining
old-token/revoke/context/logout assertions.

**Browser:** first decisive DNS user-login callback failure follows21 Node/PHP6
profile preflight passes. Actual product loginUser() calls
user_language_code -> lang_code_by_id -> language.list at functions.lib.php1479,
before authenticated description reload. Prior component tested direct
`$user->language->code`, missing this product-helper branch. Current anonymous
projection has language.show only; immutable real anonymous raw has index+show.
Actual cached product functions/login/client with finite in-memory transport
reproduces baseline ObjectNotFound in that exact helper stack (exit7). Candidate
explicit index declaration plus finite language list completes actual loginUser
session/CSRF bootstrap and normal redirect (exit0). No product function, session
or CSRF logic is replaced. The finite transport supports only current/touch/
language.index; no network, API or database is contacted.

The current request-context/cleanup repair is observed effective: no disposed
beforeAll-context or stale begin-refusal literal in completed browser logs. Some
support tests pass login and then fail incidents.list page.goto (support spec79),
OOM/outage/monitoring page loads and later UI assertions. Those are independent
newly reached render/fixture boundaries, not all a shared login cascade. The
retained logs do not provide numeric failing page status, PHP fatal or nested
fixture verification payload; the outer AggregateError hides child detail.
Lead assigned bounded read-only0059 to owner3 for this separate support boundary;
P2 sent exact context/equality receipts and did not duplicate it. No domain
assertion rewrite or speculative domain fix joins0056. Existing aggregation and
verify/reset/disposal ownership are unchanged by this patch.

**Actual package scope:**0024 used h1vydkb2iv2szz417265ys86is9xzp97 WebUI output,
which is absent locally. Cached qi3bz... was used only after proving relevant
product/helper bytes equal actual retained derivation source
`/nix/store/y1avqqyxy471kp5vzwnbgqpidi6bpg7h-webui`. Actual h1 derivation
lmr5... and cached qi3 derivation ag44... copy the EXACT SAME HaveAPI, League,
Guzzle and PSR7 dependency output paths. This binds the relevant probes; it does
not claim whole-package equality. Product equality receipt SHA256
`6de6e0992f3b92ab3ffe3ad52e76c7672f2681eb68402b05e3d8428f03960ff8`;
dependency derivation equality SHA256
`a828bc47d2914e7a08786e8a105864f01151c69ab2a7e8568405aeafaacfa1ff`.
No build/substitution was attempted to recover the absent output.

Reviewable patch `.gems/p2-0056-1o_zl8zu/fix.patch` SHA256
`53d4a169fc6c12273260c107e6b6f1990482009956fd374e7f7c99d19b8360ac`;
identity.json SHA256
`b2c8fb100acf3902ea95e062484665f4fd77b7dd0bab21f0096ff32496a3d126`.
Exactly three existing paths change:

- tests/php/webui-protocol-refresh.php: actual transport-status observation for
  the two strict replay/revocation400 checks.
- tests/playwright/webui/lib/mock/session.cjs: add actual anonymous
  language.index and a bounded shared GET/languages read only when the domain
  has no authored route. Domain rows/cardinality remain authoritative; unknown
  query or POST fails. No guessed metadata/action/permission fallback.
- tests/playwright/webui/lib/mock-session.test.cjs: explicit index closure and
  finite-read/no-shadow/unknown-query+method regressions.

Full base/candidate hashes are in identity.json. Current source/index/tree and
prior wire/current-context assertions remain preserved. Pure scratch Node22tests
pass (489ms) using explicit retained raw metadata as test inputs, not relabeled
fresh generated provenance. Actual product login baseline/fixed and12 status
cases pass; PHP1/JS2 syntax, patch apply-check and whitespace pass. Ruby/source
format is unchanged; no new test/generator/framework path is proposed.

Owner4's accepted0057 facts remain separate: actual prepared dh7/fixture7syr and
config equal0022, but the same declared drv actually rebuilt during0024. New
metadata manifest differs at the same path; current outputs self-consistent,
source/dependency identities match. P2 has no retained prior df257 manifest+12
outputs; no semantic signing-key-only explanation or preflight reuse is claimed.
Do not reconstruct old evidence or generate again merely to explain drift.

Next dependency is owner3's independent support-boundary disposition and lead's
coherent correction release. If accepted/applied, normal prepared-suite inputs
must regenerate from changed explicit action closure, then existing actual PHP
bootstrap/component should invoke the real product language/login helper rather
than approximate it. The status correction needs the existing focused real wire
after commit/review; shared pure probes cannot certify its remaining HTTP flow.
No campaign, service or longer check is released by0056. Prior0022/0023 and older
121backend/descendant evidence retain their original scopes. Concrete source/fix
ownership remains P2; capacity is available after acceptance of this terminal
scratch package, with no separate investigation queued by P2.

## Changed-input phase1 operation0022 accepted PASS

Lead reports operation0022 **PASSED**, terminal tool24203 exit0/all effects joined,
on exact held source tree `ca494b4e5d08a8bf282ba5c6456644f8b27f8e5a`, base
`6bfdb7ef6ec99702cff951f4558cf63c33d5881f`. The new prepared suite is
`/nix/store/dh7vky60bycd7bs47950njh3505a3yzx-webui-prepared-suite`; actual
fixture toplevel prefix `7syrpnpf` (full path retained in phase1 receipts).
All21 generated Node units, current input/profile/output checks, EN/CS anonymous
PHP current-user/language bootstrap and actual fixture closure binding passed.
No guest was launched. Lead sampled build/closure/exit/path receipts and accepts
only this no-guest changed-input scope. The historical xp7 output is not reused
as proof of these changed inputs.

Operation duration213.616s and report command observation177.6s are separate
measurements of different scope; do not add them or claim browser speedup.
Source/index/refs remain held unchanged; P2 records this lead-supplied result
without rerun, investigation or mutation. Existing phase1 receipt links under
`.gems/p2-combined-fix-acceptance/` remain authoritative. Owner4's supported
registered HTTP phase2 must use this exact new output and must not rebuild.
Concrete follow-up fix ownership is retained. HTTP phase2 and subsequent
committed/reviewed browser19+wire runtime acceptance remain separate pending
scopes; prior backend/descendant proofs retain their original scope.

## Combined0044/0047 apply and changed-input preflight preparation0048

Lead accepted both scratch corrections and released one short source/index window.
Verified clean HEAD `6bfdb7ef6ec99702cff951f4558cf63c33d5881f`, tree
`8775608aab12de3458ecd4137bc38b700e379a3d`, full combined/wire/browser patch and
identity hashes. Applied only exact combined patch7cf8c1d8 and staged exactly its
six modified paths. New protected logical tree:
`ca494b4e5d08a8bf282ba5c6456644f8b27f8e5a`; HEAD/ref unchanged. Diffstat160+/13-.
Owned worktree bytes equal index; no extraneous or unstaged path; original modes,
locks and protected refs preserved. Receipt
`.gems/p2-combined-fix-staging-receipt.json` SHA256
`1012b02e077cb6563da722dde3642be2c8189f28846b4bf771400b6e8cf86ed7`.
Source/index mutation window is released and source held for lead verification.
No commit, push, build/generation, HTTP/API/DB/guest/CI run or repeated quick test
was launched. Accepted original scratch patches/identities and raw evidence remain
immutable.

Prepared next phase1 command (not executed):
`bash .gems/p2-combined-fix-acceptance.sh` from repository root, with monitor/tool
`login:false` and no login-shell wrapper. Launcher SHA256
`97ec12f3b59f3bdbbddd90ed408683b8dcd8b88e1eefdcaf9b6120097e1d7fef`;
Bash syntax passes. It guards exact HEAD/staged tree/source/locks/refs before and
on exit, builds only normal `.#webui-prepared-suite` once (no unchanged two-stage
reproducibility repeat), runs all21 generated Node units, validates current
profile/dependency/source/output hashes and both locale anonymous bootstrap
closures, binds current-user/language using actual packaged PHP, then realizes
the actual fixture toplevel derivation with retained Nix context and checks its
recursive closure includes the new prepared suite/parser. The normal build itself
runs all6-role/locale PHP parsing and independent configured-plugin/bootstrap/
account checks. The expected new output must differ from historical xp7; changed
session/project inputs cannot be certified by that old output.

Outputs are under `.gems/p2-combined-fix-acceptance/`: build.json,
prepared-suite-path (one exact absolute root), current-output.json,
bootstrap-user.json, webui.json, closure-paths, closure-build.json and
fixture-requisites. Existing actual PHP bootstrap probe is hash guarded
(`686208154daf8fd41479737ccdd6eefb108955c39c5c48a02b57a8f37e320e2e`).
Actual system outPath must match evaluated JSON. The exact evaluated kernel is
substitution-only; monitor must stop any unexpected local kernel compilation.
Stop first failed build/unit/profile/hash/bootstrap/closure assertion and return
owner. Cost is uncertain/cache-dependent, potentially multi-minute normal
preparation plus changed system-toplevel realization; no guest is launched.

Owner4 owns only the disposable registered HTTP-service phase2 wrapper. Interface
sent directly: take phase1's exact prepared-suite-path as root argv; in a COPY
of the unchanged scratch HTTP helper, import its five existing modules from that
root rather than candidate-runtime. Preserve PHP/client/token/current-user/
language/reload/touch/strict verify-reset semantics. Cached PHP is cc1...8.4.28
and actual packaged client autoload is qi3.../vendor/autoload.php. Owner4 validates
against current-output/config binding and performs no generation. Lead can run
phase1 once with the fresh monitor, then register that exact finite one-shot
service with the returned root as phase2 of the same acceptance operation. No
P2 HTTP listener or duplicate generator/service was launched. Owner4 supplies
its own supported CLI/argv/hash/lifecycle evidence; project source remains the
accepted six paths. Normal consolidated commit/history and narrow independent
review still precede any subsequent browser19+wire integration run.

## Browser shared login/cleanup correction: scratch source/quick ready

Lead released this separate package after0044 acceptance. Exact base remains
`6bfdb7ef6ec99702cff951f4558cf63c33d5881f`, tree
`8775608aab12de3458ecd4137bc38b700e379a3d`; checkout/index/refs were not changed.
All source changes and tests are in ignored `.gems/p2-browser-fix-k12u5mnq`.
No new build, generation/capture, API/DB, browser/guest/native/CI or service was
launched. Owner4's completed0020 context and retained paths remain authoritative.

Reached scope: all19 browser scripts passed18 Node units and PHP6-profile parsing,
launched Playwright, and the first security-advisories anonymous case passed.
The first user login hit the product's generic callback error; later user/admin
assertions were not reached. A separate shared lifecycle error prevented verify/
reset and left the active scenario behind, causing subsequent scenario-begin
refusals. Those later refusals are a cascade, not independent19 domain defects.

Two causes are established at their actual interfaces:

1. Cached actual HaveAPI PHP/League OAuth provider produced a PSR7 token-exchange
   request without network. Passing its serialized method/URL/headers/form body
   to the existing strict Scenario returned200 from session.exchange. No token
   payload loosening is justified. Actual `loginUser()` reads user.current and
   its language BEFORE requesting authenticated metadata. The current anonymous
   prepared projection omits user.current, while the immutable real anonymous
   raw capture contains it (and language.show). An actual packaged PHP action/
   ResourceInstance binding probe reproduces the missing-current bootstrap on
   baseline (expected exit7); candidate explicit bootstrap projection decodes
   current user and language successfully (exit0), without HTTP. The generic
   product catch hides the exact original inner exception, so no specific
   observed fatal class is invented.
2. mockJourney captured the built-in test-scoped `{request}` in beforeAll.
   Pinned Playwright1.59.1 lib/index.js440–454 explicitly disposes that fixture
   at the end of beforeAll, matching the actual verify/reset error. Its supported
   alternative is a manually owned APIRequestContext from the worker-scoped
   `{playwright}.request.newContext()`. A focused actual pinned Playwright test
   uses APIRequestContext.storageState (no socket/browser): baseline context is
   closed after beforeAll and fails; candidate1test passes through afterAll.

Minimal changed browser boundary is four existing paths (no controller change):

- `lib/mock/session.cjs`: central anonymousActions declares only system_config.index,
  user.current and referenced language.show, all actual raw-anonymous actions.
  Current-user requests still require the declared identity; authenticated
  permissions/business routes and strict finite requests are unchanged.
- `lib/project-metadata.cjs`: consumes that same central anonymous closure so the
  next generated suite and runtime projection agree. No borrowed role metadata,
  fabricated action or fallback. Old prepared output is not relabeled current.
- `lib/mock-journey.cjs`: owns and disposes its API request context; only a
  successfully begun scenario is verified/reset. Verification and disposal
  errors are aggregated, fixture references are cleared, original test failures
  remain Playwright failures, and failed verification still reaches the existing
  server's report-before-reset protocol. A refused begin never clears someone
  else's active scenario.
- `lib/mock-session.test.cjs`: three focused regressions for real bootstrap
  action availability/no edit/delete promotion, verify-failure reset/disposal
  including disposal failure, and refused-begin ownership.

All paths are beneath `tests/playwright/webui/`. Candidate source hashes are in
`identity.json`, SHA256
`af6c842e071924c392ba959671355a9c42c608029180442ebaf04b22bd556816`,
with exact base/candidate/input hashes. Browser patch `browser.patch` SHA256
`b07c702fdf778b798354c21ee86d72bcf8c77d52c954a7eed71a8cee349093de`.
Combined six-file `combined-wire-browser.patch` SHA256
`7cf8c1d88b517f44eae71810a255918feabed23d0d6659c2081571c432295db9`
contains the unchanged accepted wire patch88d3f4bf plus these four paths.
The accepted wire identityb3f27f4a remains frozen. Combined `git apply --check`
and whitespace pass; four changed CJS syntax checks pass. Main status remains
clean with exact base/tree. P1 received the finite paths/unchanged consumer scopes;
no new check ID, selector change or domain assertion edit is needed.

Known-quick results: all21 existing+new Node units pass (521ms) in a scratch
suite using explicit retained immutable raw role metadata as unit inputs and
unchanged actual auth views/product sources. This is not a newly generated suite
or a fresh metadata-provenance/parser receipt. PHP bootstrap and token PSR7
probes use the actual cached packaged application/client; actual pinned
Playwright context regression starts no browser or service. Baseline/fixed
outputs and probe source are retained in scratch. An initial read-only Nix-copy
mode prevented writing a scratch runtime file; only the owned scratch copy was
made writable. Original store/source bytes remained untouched.

Prepared additional real HTTP seam, not executed:
`timeout --signal=TERM --kill-after=5s 60s bash .gems/p2-browser-fix-k12u5mnq/auth-http-component-command.sh`.
Launcher SHA256
`6b7f47c8f7db039f3c06f7270a23d24971fcda51bc40c2929109b3bb70ad40e6`;
Bash/CJS/PHP syntax pass. It reuses the strict fixture server on one OS-assigned
loopback socket and actual cached PHP client to exchange a finite synthetic
code, read current user/language while anonymous metadata is cached, refresh
metadata, touch user, then verify/reset. A child-only HTTP proxy routes the
fixture's named origins to that loopback socket; no external API/DB is involved.
Because this is a new temporary listener, lead must register it through the
ordinary service/monitor procedure before running it. Cached component cost is
unmeasured, expected seconds;60s hard bound, stop at first mismatch/nonzero/error,
with owned child/server cleanup. No listener was started by P2.

Combined plan: lead inspect accepted two-file wire plus four-file browser patch;
release coherent live apply/index/normal commit window only when ready. New
session/projection inputs invalidate the prepared derivation, so the next actual
output must be rebuilt/parsed and bound to those inputs; the old xp7 output must
not stand in for it. Use only the necessary current-output preflight/component,
then normal commits/independent narrow review before focused browser19+wire
runtime. No replay of121 backend/descendant passes; all retained generation/
closure evidence keeps its original input scope. Full packaged callback/session/
CSRF and all19 domain journeys remain runtime obligations, not claims from these
focused scratch checks. No production model/schema/dependency/pin/lock change or
new framework is proposed. Concrete fix ownership retained, patch held for lead.

## Wire refresh correction0044: scratch source/quick ready

The original0020 is now terminal per lead: tool77999 exit1 after1116.54s,
20 scripts/two parents failed, native_complete=false/qualified=false, actual
preparation binding complete=true. Original reviewed HEAD/tree and raw evidence
are preserved. No passing guest result or speedup is inferred. Owner4's browser
context is received only; no substantive browser diagnosis was stacked onto0044.
The shared OAuth callback failure and stale Playwright request-context teardown
need their own bounded cause/combined-boundary assessment after lead release.

Reviewable two-file patch is confined to ignored
`.gems/p2-refresh-fix-_rbd3pne/fix.patch`, SHA256
`88d3f4bf02e74a1f17f279f99bbcbcc34f71b7709d9fc7e102b6ea65ffcd940d`.
Receipt `identity.json` SHA256
`b3f27f4a7477a3f361fa523ced41951cc3af2151ff357256c90e873316787520`
preserves exact base6bfdb7ef source bytes/hashes and candidate hashes. No tracked
checkout/index/ref changes, worktree/framework or production seam were made.
Final HEAD6bfdb7ef/tree8775608a and clean status match the initial guards.

- `tests/php/webui-protocol-refresh.php`: base SHA256
  `f1960c67294c0db303afef7921e21ebdefac856f594dd74c386adb6c32bfab05`, candidate
  `bebeebca5312b17e405b9e2338b35a9dc81eb1d27653bbfe89d1c310e4e46a05`.
  Adds the normal version library require. Existing real session/refresh/rotation/
  replay/revocation assertions remain. A local exception handler emits only one
  bounded record: finite phase, validated class, bounded integer code/line and
  fixed file category (`helper`/`packaged-code`); raw exception messages and paths
  are never emitted. Explicit phases identify the existing finite steps.
- `tests/playwright/webui/protocol.rb`: base SHA256
  `980ec9249f690fe6657ff2ecd67a6a7c1de1b32a8c427ce37acbd0bdde47bc81`, candidate
  `47d1cce696f7008f81867325969ba9fd75ab6aaae561484a089402e46d0996d2`.
  Preserves authoritative child exit/signal status. It accepts only that bounded
  JSON record with exact keys, finite phase/file values and validated types/
  ranges; invalid/missing records retain only child status. Arbitrary child
  stderr/stdout is discarded on both failure and success. File category is
  intentionally finite rather than an arbitrary package/config path; exact
  external filename is not provided, while phase/class/code/line remain useful.

Known-quick results, no network/service/database:

1. Actual already-realized PHP8.4.28 and packaged WebUI
   `/nix/store/qi3bzgr2m34q3kya7mcq5mdal4h06i3l-vpsadmin-webui`, generated config
   `/nix/store/9s2dk4jzj18m5xx5p7k7xvhk9n2nv268-etc-vpsadmin-config.php`
   (SHA256 `0a2fee825784dba3df39ace95ac2881cab936934c0bdf1098ed37aad821fa906`).
   Executing each actual helper header before session setup with only the config
   location redirected to that immutable generated file: baseline exits7 with
   MISSING_API_VERSION; candidate exits0 and actual HaveAPI client class loads.
   No stub Composer client or HTTP/DB request. Probe files/results are retained
   in the scratch directory.
2. Actual candidate PHP exception handler with a synthetic sensitive exception
   message: exits1, emits only phase/class/code/file-category/line; sensitive
   sentinel and stdout absent.
3. Actual candidate Ruby child method with in-memory child responses and real
   subprocess statuses:10 negative cases plus success pass. Covers absent/
   malformed/oversize JSON, extra keys, invalid phase/class/code/file/line,
   authoritative exit17 and no sensitive stdout/stderr escaping. No guest/curl
   invocation is made by this isolated method test.
4. PHP and Ruby syntax pass; declared root RuboCop over candidate via
   `--stdin tests/playwright/webui/protocol.rb` passes1file. Initial ignored-path
   lint inspected0 files and is not counted as a lint pass. One trailing space
   was corrected only in scratch before the final clean result. Two-file
   `git apply --check` passes against unchanged checkout; diff whitespace clean.

Commands are the retained scratch PHP bootstrap/diagnostic probes and
`ruby ruby-diagnostic-check.rb candidate/tests/playwright/webui/protocol.rb`,
plus actual packaged PHP `-l`, Ruby `-c`, root bundled RuboCop stdin, and
`git apply --check fix.patch`. All are known quick; no Nix build/generation,
API/DB, guest/native/CI run or replay of preparation/backend/descendant tests.
These checks prove bootstrap and safe diagnostics only; actual refresh/token and
later HTTP context/logout still require focused real wire runtime after source
release/normal commit/review. Patch is ready for lead reviewable batch planning;
application/index/commit remain unreleased.0044 is reported terminal with concrete
fix ownership retained; capacity is available for a separately released bounded
browser diagnosis.

## Runtime0020 completed wire example: bounded read-only diagnosis

Owner capacity confirmed after the prior accepted package. Exact reviewed/published
HEAD `6bfdb7ef6ec99702cff951f4558cf63c33d5881f`, tree
`8775608aab12de3458ecd4137bc38b700e379a3d`. The original runner remains under
its sole watcher; P2 did not poll its command/session or assess its aggregate/
browser outcome. Only the completed wire example and adjacent retained source/
services evidence were read. No source/index/ref, check/build/DB/guest/native/CI
action was performed.

Retained state `/tmp/p5f-6bfdb7.cCKMhDvU/state/os-test-webui-protocol-c282d453`
and evidence `.gems/p5-local-focused-6bfdb7ef6ec9.oacOgwJm`. The completed
example failed108.57s at12:46:57+0100. `services-shell.log:1840` records the
first packaged PHP contract status0 (38.94s): metadata/config, real basic admin
read/write/localized validation, actual create receipt/chain/state/readback,
borrowed-token identity/owner isolation and revocation passed. Plugin/account
fixture setup therefore progressed beyond the former failure.

The subsequent Ruby/curl actual OAuth journey ran33.7s, reached its logged-in
callback page assertion (`protocol.rb:87`), then failed in
`refresh_actual_session` at44/88. This proves HTTP state/PKCE/authorization-code
redirect/callback/session join through that assertion. Refresh/rotation/replay/
old-access revocation, later HTTP context/regain/logout/revoke were not completed.
The generic failure does not identify which inner refresh assertion failed:
`Open3.capture3` discards `_error` and raises before printing captured stdout.
The related retained PHP-FPM/nginx journals contain no inner CLI error; its
stderr is a child pipe, not a PHP-FPM request log. Do not claim an observed
undefined-constant fatal or a product refresh regression from the generic error.

A concrete deterministic test bootstrap defect is established from source:
`tests/php/webui-protocol-refresh.php` requires generated config and Composer
autoload, but uses `API_VERSION` at22 without loading
`WEBUI_ROOT . 'lib/version.lib.php'`. That product file defines the constant at12;
there is no other repository definition. The generated WebUI config and exact
services extraConfig do not define it. The successful sibling
`tests/php/webui-protocol.php:7` includes this normal version bootstrap explicitly.
Thus the refresh helper must fail on an undefined constant once its prior session/
refresh-token assertions pass. The retained evidence cannot establish whether
one of those earlier assertions failed first.

Small correction proposal, awaiting lead release: include the same normal
version library in the refresh helper; preserve all assertions and real tokens.
Retain child exit status and a bounded nonsecret failure phase/class/code/file/line
record so any later failure is actionable. Do not print raw OAuth exceptions,
tokens, session contents or authenticated response bodies. Owned boundary is the
refresh PHP helper and its existing Ruby child-command error handling. No
production/source-generation/fixture-package change or architectural exception
is needed. Adjacent current API source confirms revoking only the refresh token
leaves the access token present; continuing the normal PHP context journey with
that access token is compatible with the existing product contract. Actual PHP
client revoke method and later HTTP behavior remain runtime obligations, not
proven by this read-only diagnosis.

Cheapest faithful check before another runtime: use the actual packaged PHP/
Composer application and generated test config in a network-free bootstrap seam
for this helper's real require prefix, asserting API_VERSION and client class
availability before any session/token request. It should fail for the missing
version require and pass after correction; cached PHP startup is expected seconds,
not a measured result. PHP syntax alone cannot detect the undefined constant.
A small failure-path check for the existing Ruby child launcher should verify
nonzero status becomes a bounded safe diagnostic. No new general harness is
needed. Real callback-token refresh/replay/revocation needs the existing focused
wire run after committed corrections/review; its prior whole example took108.57s
plus service preparation, so that real check is not represented by a pure unit.
Do not replay the passing backend/descendant/preparation scopes or interrupt the
active browser run as part of this diagnosis. P2 stops at this established boundary;
lead owns correction release and original runtime acceptance.

## Accepted no-guest preparation disposition (0018 +0019)

Lead accepted the required no-guest preparation on frozen staged tree
`8775608aab12de3458ecd4137bc38b700e379a3d`, HEAD
`016f79fc031ace9332dca1182ca3e4d0c8874778`. Implementation package0028 is
accepted; P2 capacity released with concrete follow-up fix ownership retained.
Source/index/locks remain held for owner0's lead-assigned history/commit window.
README writing acceptance belongs to lead; no P2 source edit is needed.

Operation0018 remains **overall FAILED** (exit1,228s,tool31613/all effects joined).
Its narrower successful scopes remain valid: normal and two-fresh-stage
reproducibility builds, actual packaged PHP all-profile parsing, full plugin/socket
seed preparation, independent core-bootstrap/plugin/account readback, generated
18 Node units and current input/output checks. Its raw system-output realization
failure and original launcher/log/outcome remain preserved as recorded below.

Operation0019 remains **overall FAILED**: terminal tool68761 completed in40.5s;
the closure-only script returned0 and the outer login shell subsequently exited1
only on `/etc/bash_logout` with nounset. Lead reports all effects joined and final
frozen-tree guards passed. The narrower **actual fixture closure proof PASSED**:
the realized fixture toplevel's recursive closure includes
`/nix/store/xp7dafxhf7gpmgy2hk0z1i116sb12sxk-webui-prepared-suite`, including
its `php/webui-metadata.php`. Do not rerun to turn the wrapper status green.

The source receipt, staging receipt, lock/input/output identities, original35
snapshot backup,0018 log/build JSON/current webui JSON and closure-only command
links/hashes recorded in this evidence retain their exact scopes. This
acceptance entry uses the lead's terminal0019 disposition; P2 performed no new
investigation, source/index/ref action, check, build, database, guest or CI action.
Actual browser19/wire runtime acceptance is still pending normal commit and
independent review. No speedup or guest success is claimed. Prior descendant PASS
and121 backend passes remain unchanged within their original scopes.

## Operation0018 no-guest preparation: pass before closure launcher failure

Terminal exit1 after228s; tool31613/all effects joined per lead. Frozen HEAD
`016f79fc031ace9332dca1182ca3e4d0c8874778` and staged tree
`8775608aab12de3458ecd4137bc38b700e379a3d` remain exact. The original command and
`.gems/p2-generated-suite-operation0018.{log,exit}` are preserved. Log SHA256
`b461c256f4efb65dec08bf06cad239c572a767a76fa04927a91cca956bd029d3`.
No source/index/ref or build/guest mutation was made during bounded diagnosis.

Both actual preparation derivations completed successfully:

- Normal drv `m3c0bcv5sjpmmn4wbrf8cir1hq96dwzc-webui-prepared-suite.drv`,
  output `/nix/store/xp7dafxhf7gpmgy2hk0z1i116sb12sxk-webui-prepared-suite`.
- Repro drv `2nj0aqqnvxc3g6166g7baw7rbbai751b-webui-prepared-suite-reproducibility.drv`,
  output `/nix/store/4nahjavkwbwl4m83y63wgyca37yfxjvn-webui-prepared-suite-reproducibility`.

Their retained local Nix build logs confirm normal1+repro2 fresh stages, each
4 RSpec examples/0 failures, auth19 render/provenance,12 projected profiles/configs,
actual packaged PHP parsing all6 descriptions/configs and independent core-only
bootstrap -> configured plugin load -> account creation pass. Repro log ends
with identical fresh auth HTML and semantic role/locale contracts. This establishes
actual sandbox/frozen test-gem/full-profile/socket/bootstrap generation within
these exact derivation inputs. Build JSON SHA256
`4189f9be766dbcbb65f4263134f113fe34e0cf20b25c7757a26a8b14c38ce91d`.
The current generated18 Node units passed (442ms), and current source/profile/
complete-output/parser-byte checks passed. No repeated generation, units or PHP
checks are needed to correct the remaining launcher issue.

The kernel extraction is correct: retained `closure-paths` line2 is
`/nix/store/hmjinny6jrqzx3n3m9wi130ilcq3ciiy-linux-6.12.118`, matching actual
`webui.json` kernel `.../bzImage`. Log163 prints its successful substitution-only
realization. Failure is the NEXT command:
`nix-store --realise "${closure_paths[0]}"`, where line1 is raw serialized system
output `/nix/store/pb65d5cdympm9xm89mizawr9bcyip89p-nixos-system-nixos-26.05pre-git`.
Nix cannot build that raw output string without its derivation context; this is
not evidence of an unavailable kernel or product/sandbox failure.

Pinned framework `e9d55bada43c888ae91139d549d156a0831817de` confirms the contract:
flake `mkTests` exports `t.test.json`; framework `tests/make-test.nix` retains
`config.machines.fixture.toplevel` as the actual system derivation, and
`test-runner/nix/lib.nix` exposes it under `tests.webui.test.config` from the
ordinary `tests/all-tests.nix` import. Use that existing derivation directly in
`nix build`, first asserting its outPath equals the retained JSON system path.
No source/package/framework change is necessary.

Prepared remaining command only: `bash .gems/p2-generated-suite-closure-only.sh`.
SHA256 `49791586a05adf02c5e835a681599873bb8464cc642a3c181d998b7353f1f7b8`;
Bash syntax passes. It verifies the frozen source/index/hash guards, reuses0018
build JSON and serialized expected paths, imports the actual pinned test config,
checks identical system outPath, builds only its toplevel derivation, then queries
its actual recursive requisites for the already-built prepared suite/parser.
Original full launcher remains unchanged SHA256
`fbb1b49a7b0a2737228468b994c2773379c5a15acbc1fa28b58ae3d3eb22a3e2`.
No generator, Node/PHP/API/DB command or guest is repeated/launched by this
closure-only command. P2 has not run it; lead registers the fresh monitor.

Remaining cost is cache dependent system-toplevel realization (seconds to
minutes or longer for missing dependencies). Stop on changed expected source/
toplevel, any unexpected local kernel build, regeneration, missing dependency or
closure assertion failure and return to owner before changing source. The kernel
and modules outputs are present; its dev output is absent. This does not establish
that the fixture toplevel needs dev or that a kernel compile is necessary; stop
and report if the actual realization requires one. The diagnosed failure itself
was lost system derivation context. Full closure membership and browser/wire runtime are
still unproven. Prior descendant PASS and121 backend passes retain their scopes;
228s is preparation-plus-dependencies/checks/failed closure, not browser timing or
speedup evidence.

## Operation0017 setup diagnosis at016f79fc

Read-only package released after maintenance052925a1 completed. Existing owner4
logs/inputs only; no source/index/ref, check/build, capture, database, guest or CI
execution. Exact reviewed head remains
`016f79fc031ace9332dca1182ca3e4d0c8874778`. The actual descendant pass and previous
121 backend successes retain their scopes. Architect0 owns the separate
once-per-preparation generation design; these causes were routed there without
implementing a parallel design.

All19 browser scripts failed at the same setup boundary before Playwright. The
retained `/tmp/p5f-016f79.HcdGJrAv/state/os-test-webui-fd1a3b33/test-runner.log:63`
shows the19 Node units passed, then PHP could not open the separate Nix store
file `7gndplfpgcyqa5iq55ccvfhw68frk6d1-webui-metadata.php`. The parser leaf is
referenced by host-side testScript text but is not rooted in the fixture guest's
`system.extraDependencies`, which currently contains only suite/auth source/
browser/Node inputs. Host JSON evaluation/build references do not automatically
add arbitrary script paths to the guest closure. This is a missing guest input,
not the previously repaired application autoload path, a fresh browser failure
or a PHP parsing failure.

Small correction: root that same parser input in the existing guest dependencies,
or place it inside the shared generated prepared-suite output and root/use that
output as architect0's design already requires. No new fixture/framework or
changed assertions. Cheapest faithful pre-VM check is materializing the actual
fixture system toplevel and querying its recursive closure for the parser (or
prepared-suite) store path. Use the existing actual serialized configuration's
`machines.fixture.toplevel`, then `nix-store --realise "$fixture_toplevel"` and
`nix-store --query --requisites "$fixture_toplevel"`; assert the exact required
path is included. No guest/image boot is needed. This can realize packages and
must have normal watcher ownership if uncertain; cached work may be seconds to
minutes, misses can cost more. Nix parse/list/testJson evaluation alone cannot
prove closure membership and is not an adequate substitute. No such build/check
has been launched for this diagnosis.

Wire fails earlier than the previous run: the retained protocol test-runner log
around3060 shows NameError on `UserAccount.create!` in the synthetic fixture
Ruby process, before C1 PHP starts. Payments **is** listed in the services
configuration. The actual `api_ruby` helper prelude only requires `vpsadmin`,
which loads core code; plugin models are loaded later by the normal
`VpsAdmin::API::Plugin::Loader.load('api')` call in API.default
(`api/lib/vpsadmin/api.rb:337`) or Rakefile. A separate fixture CLI process has
not called that loader, unlike the already running API server that produced
the earlier missing-account500. Prefixing `::UserAccount` would not load it;
conditionally omitting the row would restore the earlier incomplete fixture.

Small correction boundary is `tests/suite/webui-protocol.nix`: explicitly load
the normal configured API plugin component before using its UserAccount model,
then keep the required row and all protocol assertions. No production API or
shared api_ruby helper change is needed. A faithful cheap pre-VM regression must
start from that same core-only CLI bootstrap, load configured plugins and create
the required synthetic account; running only Ruby syntax or an already-mounted
RSpec API misses this ordering. One ordinary isolated-API component using its
existing disposable DB is sufficient and needs no VM/VPS/server campaign.
Current API config/model loading can require DB state, so a fully DB-free
package-load check is not claimed. Cost remains unmeasured; retained failed
fixture took9.65s after API readiness, whereas the full isolated capture/seed
bootstrap historically took90.9s. Those are scope facts, not a new promised
duration. Source/check execution awaits lead release and can accompany the
settled source-driven generation correction.

## Maintainability and regeneration assessment at016f79fc

Package052925a1 **accepted/terminal** by lead. Subsequent user direction asks
whether large committed captures can be avoided entirely; architect0 owns the
source-driven once-per-preparation design0022/steering0023. The candidate-compare
and refresh-documentation proposal below is therefore a recorded investigation
result, not the selected implementation. No implementation of it is authorized
or started. Retained mechanics/dependency/cost and shared-generated-tree facts
were supplied directly to architect0. P2 has capacity after this completed
package;0017 failure diagnosis remains a separate future lead release. Reviewed
source, original captures and descendant passing evidence remain unchanged.

Read-only package at `016f79fc031ace9332dca1182ca3e4d0c8874778`. No source,
index, capture, check/build, VM or runtime-observer action. The active verification
operation was not watched or duplicated. Findings below describe actual checks,
not a new acceptance gate or an implemented correction.

| Fixture class | What automatically fails now | Regeneration/update contract and gaps |
| --- | --- | --- |
| Auth HTML | Any byte change/removal in `oauth2_config.rb`, `oauth2_authorize.erb`, `password_recovery.rb/.erb`, `webauthn_register.rb/.erb` under API authentication, or whole EN/CS locale files; missing/malformed provenance;19 HTML/prior-record hash drift. Existing CI mock-component and VM units run the same guard. | Render affected views from current isolated API and update their truthful provenance. Whole locale files deliberately invalidate on unrelated translations/comments too. Eight-file closure excludes indirect model/helper/dependency/config changes; those do not automatically force recapture. Historical generator paths are not live-file checks. |
| API metadata/configuration | Saved12-file hash mismatch, malformed/unparseable snapshots, missing actions requested from those snapshots, and some client incompatibilities. | Recapture when consumed routes, namespaces, input/output types/requiredness/choices/defaults, role availability, framework, seed/profile or captured config changes. **Current checks do not compare the stored declarations with the current API**, so an existing action can change and the stale mock remain green. C1 is representative and real API specs do not establish equality for all560 recorded actions. |
| Finite scenario responses | Unknown/missing/extra/order/query/body/header/cardinality requests, relevant authored failure paths and browser assertions. | Hand-maintained examples, not generated backend state. Update when the UI's consumed calls/rows/workflow changes. A real backend response or business-rule change can leave old authored rows green if the UI still accepts them. Real API/backend tests remain the authority; no automatic response-semantic freshness claim. |

`webui-metadata.php` reads `metadata_sha256` and `consumed_actions`, then parses
those saved descriptions/configs with the packaged PHP client. It does not
enforce current API revision, HaveAPI version, Composer-lock equality or the
metadata provenance's source/raw-source identities. Those fields currently
record origin, not a current-source guard. Scenario/action closure is projected
from current factories only when the explicit projection utility is run.
Projection validates immutable raw bytes but cannot make stale raw declarations
current. Added factory actions absent from its input fail; changes to already
captured live API action shapes/permissions can go undetected. For example, a
new required input or changed output type on a dataset action outside C1 can
coexist with passing old captured metadata and exact old authored requests.

Repository tests/README.md describes strict fixtures and unit/runtime commands
but contains no complete capture/regeneration procedure. The existing primitives
are useful but do **not** yet form a fully reproducible documented refresh:

- `capture_metadata.rb` uses the real Rack API under ordinary `api/spec/spec_helper`
  and SpecSeed bootstrap: anonymous/user/admin, EN/CS, six descriptions plus six
  config responses and raw provenance. It needs an isolated disposable spec DB,
  full plugin dependencies/migrations and matching seed/config/code. Full mode
  is a comment/profile label rather than an enforced capture precondition. It
  records Git HEAD, HaveAPI version and PHP lock but not the effective full API
  dependency-lock/profile-input identity; dirty source is not rejected.
- `project-metadata.cjs RAW_DIR TRACKED_DIR` writes the deterministic consumed
  union and derived hashes/provenance. Raw and destination must differ, but the
  source is local ignored evidence rather than a committed contributor input;
  a fresh contributor must first capture it. API/profile changes need fresh raw;
  action-closure-only changes can reproject compatible raw. Current historical
  derivation source hashes can include subsequently removed pilot helpers and
  are not enforced as live-file requirements.
- `render_auth.rb` emits16 base HTML files **without emitting base provenance**.
  The WebAuthn and recovery helpers emit their focused records, but hardcode
  the historical API baseline and snapshot every prior destination file.
  Rerunning a focused helper in place can put its own previous provenance hash
  into `prior_view_sha256`, making the new record self-invalidating. A fresh
  staging directory and known base→WebAuthn→recovery order avoid that; executing
  all examples in default randomized RSpec order is not a complete recipe.
  Updating the base/earlier record also requires later prior-record hashes to
  be regenerated. The session's manual base-provenance step and cached paths
  are not an adequate repository maintenance procedure.

Small proposed correction, sent to lead/architect rather than implemented:
finish one refresh procedure in tests/README.md using existing isolated capture,
projection and render helpers with explicit full-plugin/seed/dependency inputs,
fresh ignored staging and a reviewed final artifact copy. Make the base renderer
emit its provenance and new capture records record their actual source revision;
state the required sequential order and subsequent PHP/auth checks. No new
capture framework or generic fixture engine is needed.

For metadata freshness, reuse that existing real capture+projection as a
candidate-vs-committed consumed-description/config comparison in the existing
full API lane when relevant API/framework/profile inputs change. Compare the12
candidate JSON payloads, not merely revision-only provenance, so behavior-only
changes with identical exposed metadata need no recapture. This is stronger and
less prone to unrelated-code invalidation than inventing another manually
maintained broad API source fingerprint. It keeps DB work out of the mock lane;
exact CI placement/cost and any profile normalization need architect/lead design
disposition before implementation. Scenario response meaning remains separate.

**Speedup is not measured.** Existing successful historical full19-script WebUI
parent:160.54 minutes in run46193471520/attempt1, head
`0fd224ed2145eb2f213ebc2624d15728d008942f` (run-findings.md). The new full browser
suite has no passing duration. Owner4 supplied failed0017 context:19 mock scripts
completed before Playwright because the PHP input file was unavailable; its
110.393s parent and failed499.857s wire parent are not browser execution/speedup
measurements. The31m57s failed mixed batch is not a like-for-like comparison.
Unit/parser/component milliseconds or seconds establish their own limited
scope, not a speedup ratio. A successful full19-script runtime with preparation,
cache/resource context, plus the separate wire cost, is still needed. No new
measurement or monitoring was performed for this assessment.

## Runtime diagnosis: full run46338613815/attempt1

**Source/quick correction ready, not committed.** Lead released exactly the two
test definitions below. Current hashes:

| Path | SHA256 |
| --- | --- |
| tests/suite/webui-mock.nix | 95153abe330cb2c78290257173ab005db8fa76b783db42aade7df016b98a0b8b |
| tests/suite/webui-protocol.nix | 2c577f54f2ad89ce85e52b8bdcf3a2ac1e39457724ae1c38747bd944eaae6085 |

The mock script uses the packaged PHP to require its actual guest config,
validates an absolute string WEBUI_ROOT and readable regular autoload file,
and passes that path to the existing parser. Shell errexit stops on missing,
invalid or malformed config/path; no overlay duplication or fallback. The wire
fixture explicitly creates UserAccount with monthly_payment=0 after saving its
synthetic full-plugin user. All original assertions, IDs and package pins remain.

Quick checks passed: pinned Nixfmt/parse for both files, embedded fixture Ruby
syntax, and diff whitespace. A pure/local temporary-config seam used the exact
embedded PHP resolver and existing packaged PHP8.4.28/Composer client. Configured
application resolution plus actual six-profile metadata parser passed; missing
constant, wrong type, relative root, missing autoload, malformed config and
missing config all stopped before the parser. Temporary seam files were removed.
No service was started. This is path resolution/parser evidence, not guest
startup or browser/wire runtime proof. All original fixtures/provenance unchanged.

The actual serialized configuration batch **passed under lead operation0014**,
with both Nix evaluations and every JSON assertion below accepted. P2 did not
launch or repeat it. Exact guarded HEAD/source hashes matched the inputs below.
Output `.gems/p2-webui-config.json` SHA256 is
`70df5c6e9e41fa791b55b78ffc270ac91ebcacaa9d2b00896bad346e1c5e65bf`;
`.gems/p2-wire-config.json` SHA256 is
`ffa7264d6871b8cf883e0763d218a06b419768270fb62f9e249df87aa3de73c8`.
The58s whole operation subsequently exited1 only on owner3's separate descendant
installable-path syntax, after these P2 checks passed. Actual tool95045 is
terminal and all work joined; that later failure does not relabel P2's pass.
No raw output audit or unchanged rerun was needed.

Input HEAD remains
`71b79e2c439031aa96e85546bc9c0f31b627ccb9` plus the two source hashes above.
flake.lock SHA256 is `217f28c000b42194924caf06dea8348ea52b18a2cca512ffd39b814c116d2858`;
pins remain nixpkgs `e4bae1bd10c9c57b2cf517953ab70060a828ee6f` and vpsadminos
`e9d55bada43c888ae91139d549d156a0831817de`. Output paths below belong to the
existing ignored `.gems/` directory. The exact accepted command is retained here.

```sh
set -euo pipefail
nix eval --raw .#tests.x86_64-linux.webui.text > .gems/p2-webui-config.json
nix eval --raw .#tests.x86_64-linux.webui-protocol.text > .gems/p2-wire-config.json
python3 - <<'PY'
import hashlib, json, re
from pathlib import Path
inventory = json.loads(Path('tests/ci-inventory.json').read_text())['cases']
expected = {name.split('#', 1)[1] for name in inventory if name.startswith('webui#')}
mock = json.loads(Path('.gems/p2-webui-config.json').read_text())
assert mock['name'] == 'vpsadmin-webui-mock'
assert set(mock['machines']) == {'fixture'}
assert len(expected) == 19 and set(mock['testScripts']) == expected
for name, entry in mock['testScripts'].items():
    script = entry['script']
    assert 'require "/etc/vpsadmin/config.php";' in script, name
    assert 'WEBUI_ROOT . "vendor/autoload.php"' in script, name
    assert '"$webui_autoload" lib/mock/metadata' in script, name
    assert 'is_file($autoload)' in script and 'is_readable($autoload)' in script, name
    assert re.search(r'export VPSADMIN_WEBUI_AUTH_SOURCE_ROOT=/nix/store/[^\s]+', script), name
    assert 'mock-auth.test.cjs' in script, name
wire = json.loads(Path('.gems/p2-wire-config.json').read_text())
assert wire['name'] == 'vpsadmin-webui-protocol'
assert set(wire['machines']) == {'services'} and set(wire['testScripts']) == {'default'}
assert 'UserAccount.create!(user:, monthly_payment: 0)' in wire['testScripts']['default']['script']
for name in ['p2-webui-config.json', 'p2-wire-config.json']:
    print(name, hashlib.sha256((Path('.gems') / name).read_bytes()).hexdigest())
print('Actual serialized configuration: 19 mock scripts/fixture-only topology/current auth root/runtime autoload and wire fixture passed')
PY
```

The batch launched no guest. Final focused real wire and all19 mock scripts
remain after source/evaluation/commit/review acceptance;121 passing backend cases
need no diagnostic replay. No index, history, push, CI or uncertain local
Nix/VM/API/database work was performed by P2 here.

### Prepared focused runtime scope (not launched)

The pinned runner's `Cli::App` accepts one path pattern, not multiple positional
targets. Its `--filter` expression selects the union in one invocation. From the
final committed repository root, normal watcher ownership can use the existing
CI runner-resolution/result-observer path:

```sh
set -euo pipefail
p2_runtime_dir="$PWD/.gems/p2-focused-runtime-FINAL_HEAD"
mkdir -p "$p2_runtime_dir/results"
nix build --no-link --print-out-paths .#test-runner > "$p2_runtime_dir/runner-paths.txt"
p2_runner="$(cat "$p2_runtime_dir/runner-paths.txt")/bin/test-runner"
"$p2_runner" ls --filter 'tag=ci-suite-mock || tag=ci-suite-wire' > "$p2_runtime_dir/selected-tests.txt"
CI_CAPTURE_RESULTS_DIR="$p2_runtime_dir/results" \
  RUBYOPT="-r$PWD/tools/ci_capture_results.rb" \
  "$p2_runner" test --state-dir "$p2_runtime_dir/state" --fresh --jobs 1 \
  --timeout 900 --filter 'tag=ci-suite-mock || tag=ci-suite-wire'
```

Replace FINAL_HEAD with the exact reviewed commit; do not reuse a previous state
directory. Before guest launch, the selected IDs must be exactly the19 `webui#*`
inventory cases plus `webui-protocol`, with no backend case. The normal native
observer applies only to the resolved runner, preserving result/input events
and final parent results. Watcher output/log retention supplies the command's
actual exit and log path. JSON config bytes and native completed IDs remain the
authorities; neither a wrapper registration nor a placeholder is a passing test.

`--jobs 1` serializes the two parent topologies; it retains the one fixture VM/
single Playwright worker design and avoids starting an unrelated backend. The
900s machine-command timeout is the runner's existing default, made explicit;
the15-minute Playwright example timeout is unchanged. These are hang safeguards,
not performance qualification limits. Do not add a smaller time budget or
truncate assertions. A complete passing run remains passing regardless of cost.

Cost remains uncertain: the previous wire reached its failing point in117.9s;
the remaining OAuth/context/refresh path has no complete runtime receipt. No
browser script has a valid runtime baseline after the evaluation failure. Allow
minutes for cached preparation and potentially tens of minutes for the first
complete19-script browser run; build/cache misses can add time. No measured
speedup or guaranteed duration is claimed. The native watcher must stop/escalate
an unexpected local kernel build, preserve an observed setup/shared-harness
failure before any retry, and report stalled children rather than launching a
duplicate runner. Use native cancellation for a confirmed runaway, preserving
owned process/guest closure evidence. Do not turn a normal long assertion run
into an expected failure.

Completion requires20 exact completed script IDs, both parent outcomes, actual
config/input hashes, no capture errors/duplicates/missing cases, and strict
fixture verification for every mock journey. On failure preserve native state,
test-runner/service logs and browser failure traces, then return the concrete
fault to its owner. Successfully completed cases retain their exact scope; no
automatic replay of121 passing backend cases. No runtime command above has been
launched, and source remains stable pending the lead's commit/review sequence.

Read-only diagnosis at exact failed head
`71b79e2c439031aa96e85546bc9c0f31b627ccb9`. Lead assigned both P2 failures after
the previous review fixes were accepted/consolidated. Owner4 supplied existing
downloaded artifacts under `.gems/p5-full-46338613815-1`; no artifact was
downloaded again. All121 passing backend cases and component receipts retain
their actual scope. No browser runtime parity is established: the webui parent
failed before all19 scripts, whose placeholders have elapsed_time=-1/input=null.
The real wire script ran117.9s and failed. No expected-failure or capture-error
execution was found by owner4's completed inventory triage.

Browser root cause is introduced test-definition wiring. Its48-line
`failures/os-test-webui-fd1a3b33/test-runner.log` records missing
`pkgs.vpsadmin-webui` at `tests/suite/webui-mock.nix:78`. The pinned framework's
`tests/make-test.nix:79` supplies its plain nixpkgs set to the test function;
vpsAdmin's overlay is enabled within the evaluated guest module, not that outer
set. The module default owns the real WebUI package and emits its root in
`/etc/vpsadmin/config.php` as WEBUI_ROOT. Earlier test listing/meta and syntax
checks did not force script string interpolation, so they were insufficient at
this configuration boundary. No cache, host or kernel failure is demonstrated.

Wire root cause is an incomplete synthetic fixture. PHP line76 is
`$borrowed->user->current()` after context-token creation/authentication, not
`user_session.current`. The retained
`failures/os-test-webui-protocol-c282d453/services-shell.log:1198` includes the
API journal: `undefined method 'monthly_payment' for nil`, with
`plugins/payments/api/models/user_account.rb:104` in the backtrace. The test
directly saves its target User but omits UserAccount. Full API seeds explicitly
create that row; ordinary User::Create invokes the payments create hook.
Both monthly_payment and paid_until delegate to that required row. The observed
failure therefore does not establish an OAuth/token production defect. The PHP
prefix had already progressed through metadata/configuration, admin read/write/
validation and create receipt/chain/state assertions; it is not a completed C1
pass. The subsequent Ruby OAuth/session/refresh path was not reached.

Minimal proposed correction boundary: `tests/suite/webui-mock.nix` resolves the
parser autoload path using the guest's generated config/WEBUI_ROOT, preserving
the actual configured package and avoiding a duplicate outer overlay; and
`tests/suite/webui-protocol.nix` explicitly creates UserAccount for its full-plugin
target fixture, matching the existing seed. No production, schema, metadata,
capture or assertion change is proposed. Adjacent package/config and fixture
getter dependencies were inspected in the same diagnosis. The package's
Composer identity and current auth/session checks remain separate runtime
assertions, not presumed passing after these two corrections.

Proposed faithful configuration check, from the repository root, without guests:

```sh
nix eval --raw .#tests.x86_64-linux.webui.text > .gems/p2-webui-config.json
nix eval --raw .#tests.x86_64-linux.webui-protocol.text > .gems/p2-wire-config.json
```

These force the actual serialized testJson configuration (all script bodies and
machine expressions), then inspect fixture-only topology and exact19 script
identities. They do not substitute parse/listing for configuration evaluation.
Expected seconds to a few minutes with cached inputs; source import-from-
derivation materialization can affect the duration. Use normal watcher ownership
for an uncertain run. No guest or kernel build is intended. Focused real wire
and all19 mock scripts follow accepted source/quick/review; no replay of the121
passing backend cases is needed for this diagnosis.

Diagnosis-only package: no source/index/history edits, check, API/database,
browser/VM or CI launch. The commands above are proposed, not executed. Original
fixture/provenance bytes and raw artifact evidence remain unchanged.

## Final-review remediation B2/A1

Source/quick ready against reviewed shared head
`763c83e7399295e7029a53d16ef22f79dc4f9d72`; not staged or committed yet.
Lead released this narrow correction after final review. B2's captured HTML
previously lacked an enforced relationship to current product source; the
existing auth unit now checks the three immutable provenance records against
eight recorded API/locale inputs,19 captured views and prior view/provenance
hashes. Missing/malformed records, missing inputs and byte drift fail with no
captured-product fallback. Historical hyphenated generator names remain historical
capture evidence. The claim covers that recorded closure and HTML integrity;
real authentication/protocol behavior remains a separate contract. Full locale
hashes are deliberately conservative and can require recapture for unrelated
locale changes.

Owned correction paths are `tests/playwright/webui/lib/mock-auth.test.cjs`,
`tests/suite/webui-mock.nix`, and the single dead bootstrap registry entry in
`tests/playwright/webui/lib/mock/scenarios/index.cjs`. The VM supplies explicit
current source through a static Nix linkFarm of authentication/locale directories,
included in guest dependencies. Local/CI and VM run the same existing unit
command. P1 supplies additive existing `mock-component` coverage for the exact
eight product paths, three current render helpers and auth views/provenance,
without expanding every product edit to all browser scripts.

A1's bounded import/runner/doc search confirmed the pilot path has no active
consumer. Deleted exactly `tests/playwright/webui/mock-bootstrap.cjs`,
`tests/playwright/webui/playwright.bootstrap.config.cjs`,
`tests/playwright/webui/lib/mock/scenarios/bootstrap.cjs`, and
`tests/playwright/webui/lib/mock-test.cjs`, plus the necessary dead registry
require. No replacement diagnostic path. P1 supplies finite retired-path deletion
dispositions. Original20 specs and19 runner scripts are unchanged. Historical
metadata provenance is retained as evidence of the original generation inputs;
it does not assert the removed bootstrap remains a current consumer.

Checks: all19 shared units passed420ms (the original13 plus six freshness groups).
Negatives cover missing/malformed provenance, drift/removal of each of the eight
product inputs and every one of19 views, rewritten prior provenance and ignoring
historical generator paths. A static VM-shaped source root passed the same
positive guard; an absent explicit root failed ENOENT without fallback. All20
domain variants still construct with no dangling bootstrap require. Changed
Node syntax, pinned Nixfmt/Nix parse and diff whitespace passed. All35 original
metadata/auth fixture and provenance files remain byte-identical. No unchanged
capture/PHP parser or long runtime check was repeated; source inputs for those
retained proofs did not change.

Exact seven-path modification/deletion receipt:
`.gems/p2-review-remediation-receipt.json`, SHA256
`4a2ca1f8f06c7eee8d0550b30d30012f35e91f7954ad8785c61d716e787535ba`.
The original fixture snapshot is `.gems/p2-remediation-fixture-hashes.json`.
I2's identical serializer extraction remains implementer3-owned in its four
paths and evidence. P2 did not edit those paths. No index/commit, API environment,
recapture, server, listener, VM or push was started for this correction.

## Current source readiness

- Shared strict fixture/control/scenario engine, normal-PHP synthetic OAuth
  boundary, typed actual metadata, account/row serialization and CORS are written.
  Stable synthetic IDs admin1/user2, actual captured role levels99/1. Domain
  factories use central accounts, actual resource association metadata and explicit
  root path arguments. Unknown/missing/maximum/order failures persist through PHP
  error handling. Read-only controller snapshots include finite domain state;
  verification logs retain requests/counts without dumping that state.
- All four domain ports are accepted by lead and parked for coherent P2 assembly:
  accounts3, storage1, VPS/network8 and support/admin/read7. Support's final489
  packaged-PHP response samples and89 strict domain assertions passed; all53
  original tests/743 assertion sites retained plus1 receipt count. Exact consumed
  actions live in each factory and final derived provenance binds those sources.
- Auth24 original tests are bound to a whole-file journey. Finite auth scenario
  includes actual OAuth/recovery view fixtures, session/context/locale and
  public/profile reads. Required recovery landing/expired assets are wired;
  finite hand-off unit passed291ms. All104 original expect invocations retained. No removed UI assertion
  accepted. Full old/new assertion matrix: [webui-coverage.md](webui-coverage.md).
- Actual console-router ERB rendering/static assets and finite feed helper are
  written; domain owner3 has its signature. Authored prompts/42 prove frontend
  transport only; real console/node execution remains in existing backend tests.
- C1 nonbrowser services-only parent and PHP/Ruby HTTP clients exist. Written:
  actual PHP metadata/config/read/write/validation/readback, token owner isolation,
  real PHP OAuth state/PKCE/code/token callback, session/context/logout; actual
  callback-token refresh/rotation/replay refusal/revocation; real user-create
  action receipt linked to chain/state/readback; explicit HTTP status/CSRF/error
  checks. Source PHP/Ruby/Nix syntax passes. Runtime remains pending. The test-only
  FPM/CLI shared normal files-session path is accepted by architect0; PrivateTmp
  and production configuration remain unchanged.
- Public `tests/suite/webui.nix` is now the literal `import ./webui-mock.nix`.
  All20 source dispositions and applicable quick contracts are complete; all19
  original script names/order are equal, including networking-DNS's two specs.
  Nix parse/whitespace checks passed. Lead/P1/P5 received the source release;
  final inventory/docs commits are next under lead sequencing, followed by the
  complete quick pass/review before long VM tests.
- Final consumed-action/type/association projection generated from all factory
  declarations:18 anonymous/217 user/325 admin actions;12 files11,178,469bytes.
  All6profiles/all560action typed parameters/provenance hashes passed actual
  packagedPHP parser warning-as-exception; explicit missing-user-cluster.search
  negative passed. Raw13metadata/provenance files preserved byte-immutable in
  verified Git-ignored/untracked own-session local-raw-metadata before derivation.
  Derived provenance hash `e03590a5f08073499fc743bf0bba771951c8828f27dbef2c1470d1abb6fd8bc2`.
  All current source/derived hashes passed. The user incident assignment's
  referenced show was present in immutable raw captures; adding it to the final
  consumed closure resolved the stale derived projection without a new capture
  or borrowed role metadata. A provenance check also found scenario paths missing
  their `mock/` prefix; corrected paths and regenerated once from unchanged raw.

## Actual completed checks

Metadata capture0003 passed1 example/0 failures in90.9s, isolated MariaDB11.4.13.
Helper SHA256 `1ffc2ee1cf5d73ee52f574f4a6d03175df40b26aaeea8f9bceefdd55e1e9d598`.
All12 original description/config hashes match provenance (API8df386a,
HaveAPI0.32.2). Actual packaged PHP parsed all6 role/locale descriptions/configs
without network. This proves raw captures, not final derived projection.

Real Ruby renderer0005 passed1/0 in30.6s,16 EN/CS OAuth/recovery assets.
Helper `b4035b1d6aa73bcb6cb01dca12f9b08f2da9f1194125b8440705158cea115725`.
Focused WebAuthn0009 passed1/0 in60s; helper
`2bf114f29f1a59d65d4b48b41f8adbf0a864981976e7f804a81a8e77ee9fe315`.
Focused recovery0010 passed1/0 in33.3s; helper
`f93e69d97dabe8af00dfb5346364d410a305fa6536eb57056f2a3049715fc27c`.
Focused captures assert all earlier asset/provenance bytes unchanged. New files
have separate source/view/previous-hash provenance. All API capture checks kept
full effective lock SHA256
`fa4ca15930c47bc1e20847984343a09dac26d35bf5eef458294e258ec850926f` unchanged.
No verification process from these captures remains running.

Actual PHP/strict HTTP component registered service attempts:

| Service ID | Result and bounded scope |
| --- | --- |
| ac1ff56b-af88-4528-993c-1cb544409d09 | Failed before PHP spawn: built-in fetch response.ok is boolean. Corrected; failed journal retained. |
| 89daf2df-f33d-4b91-96de-d8af46d5c5e8 | Passed9 real HTTP requests in1s, exposed2 missing response-meta warnings; preliminary only. |
| 7b759dc7-2830-47b0-aa07-b74c06b87f93 | Passed9 real PHP HTTP calls plus declared-route CORS preflight204, warnings converted to exceptions, no warnings/failures. Same-second start/exit23:45:27CET. |

All three authoritative systemd services have MainPID0 and empty ControlGroup;
child/listener effects joined. No service stop/session lifecycle command invoked.
Logs remain in `journalctl --user -u workspace-session-<ID>.service`.
Final component Node SHA256
`bd90c7c2e8e643d85984478604e9ca77f3e10b7907686d6d551e2fce0f242b66`,
PHP `45c9336743cf3fd0e5e4bcef036e40cce044623b15dca247ee3744c7a7e3aae2`.
It proves OPTIONS/config, actual OAuth Bearer/current/resolved language/touch,
list/meta bool encoding, namespaced PUT/readback and422 field decoding. It does
not prove normal PHP page/session, browser/VM or PHP-to-real-API behavior.

Exact command from repository root (registered via dev-session service run):

```sh
/nix/store/frlyjd2wya3rk8xmdc98yq3x0rhpkh9n-nodejs-24.21.0/bin/node tests/playwright/webui/lib/mock-php.cjs /nix/store/4g3ibpq7ydg13ri2gs2i5lrhfdmsy3l2-vpsadmin-webui/vendor/autoload.php
```

Node24.21.0, PHP8.4.28 binary
`/nix/store/cc1v0h3rik5qjx5nbjkkqrjxyzd3qznn-php-with-extensions-8.4.28/bin/php`.
Packaged/source Composer locks both
`5ccb87f343bb9ccb00badb2ef94455beaebde476c4fa0687890da2c1c70496f9`.
Final combined engine/session/auth batch13 tests passed243ms. Actual console ERB,
all7 JavaScript assets and the stricter three-input transcript/cardinality passed
273ms, without a listener or shell execution. Final87 Node/PHP/Ruby/Nix source
syntax checks passed8.3s. The subsequent narrow C1 configuration correction also
passed PHP syntax: an empty actual configuration list is valid, so C1 checks
typed list decoding rather than assuming at least one row. Full tracked diff
whitespace check passed. No unchanged HTTP component rerun was needed.

Required formatting then passed: declared root Rubocop1.85.1 inspected all6 new
Ruby helpers without offenses; pinned Nixfmt checked all5 owned Nix sources;
declared PHP-CS-Fixer3.95.1 dry-run found no PHP helper changes. The cached root
Nix environment and existing root gems were reused, without install or API mode
change. A first Bundler check set an unnecessary BUNDLE_PATH, which hid the
direct root gem layout; unsetting it matched the actual root shell and resolved
that setup failure. Root lock bytes stayed unchanged.

Ruby helpers now use `capture_metadata.rb`, `render_auth.rb`,
`render_webauthn.rb`, `render_recovery.rb` and `render_console.rb`; `protocol.rb`
is unchanged in name. Style fixes use hash slice, percent-regexes, a single-quoted
literal and explicit nil returns for renderer response setters. Two narrow
OpenStruct cop annotations preserve the actual synthetic contexts used in the
immutable view captures, including their inspected context strings. No hook is
disabled. Original pre-style helper bytes/hashes are retained under verified
ignored/untracked `.gems/p2-original-capture-sources`; all19 captured view hashes
and all three original provenance files remain unchanged. Formatted Nix sources
parse. P1 received the renamed paths and exact fixture-consumer scopes.

## Verification and delivery limits

No mock VM, browser runtime parity, real-wire VM or backend integration run has
started for P2. P2 source/fixture assembly and coherent commit are complete.
Final P1/P5 commits, native runner listing, complete quick pass and independent
final review precede long integration.
No performance speedup measured. Raw captures are synthetic isolated API data,
not production data. No default branch/lifecycle/deployment mutations authorized.

## Exact source packet and next gates

[p2-source-hashes.json](p2-source-hashes.json) records every candidate path, owner,
SHA256 and byte size against the exact base/current head above. Its SHA256 is
`38c19091826b14c08f5e59d044483ce8f03119ca2cb26ac6f0038c9da6dabd58`:
111 project files,74 shared/auth/metadata/wire owned by implementer2 and37 domain
files accepted from implementers0/1/3/4 (2/6/15/14 respectively). No source after
that receipt is assumed checked; refresh it for an actual source change.

The proposed logical commit includes that complete browser/wire packet: the
public wrapper and mock/protocol parents, minimal test VM, strict HTTP/session/
control/console helpers, all20 specs and finite domain scenarios, actual rendered
auth assets and consumed metadata/provenance, plus bounded PHP/Ruby capture and
protocol clients. Private domain helpers remain with their actual consumers.
P1 selection and P5 workflow/docs paths remain separate owned packages. Lead
sequences normal hooks and staging; this packet has performed neither.

Public wrapper SHA256:
`dc810adb29502186244c43888a4525b0bb064d257e497b2e412b03336b677e28`.
Mock definition SHA256:
`e35170e48c980ed5badb9107bea963c7c45ce1ff6b96481f3ec6a834badec85b`.
Wire definition SHA256:
`90f7e1f3f84e7fce2e39c3cd4a642a7fdc656c0972c53a87cbaf293c572a109b`.

Normal-hook staged-view protocol prepared from the accepted P3/P4 receipts:

1. Only inside the lead's exclusive window, verify actual Git directory/index,
   expected HEAD, empty staged diff and every accepted candidate source hash.
   Stage exactly the111 receipt paths; assert that exact staged path set.
2. Materialize that actual index with `git checkout-index` into a fresh verified
   ignored/untracked `.gems/p2-commit-view-*` directory. Use `GIT_DIR` pointing at
   the real worktree Git directory and `GIT_WORK_TREE` at that clean view, with
   the same real index and HEAD. Assert no unstaged diff in the view. This avoids
   Overcommit stashing/resetting unrelated dirty peer files in the main tree.
3. Supply only ignored dependency prerequisites: copied exact root and full API
   locks, linked prepared root/API gem directories, cached root Nix exports with
   packaged GEM_PATH retained, full plugin mode and frozen bundles. No installs,
   alternate manifest, API mode change or Composer setup. Verify main locks and
   capture/provenance bytes before and after. Normal configured hooks remain
   active, including Nixfmt, Rubocop, PHP-CS-Fixer and both i18n checks.
4. Write the focused rationale to a temporary message file and use normal
   `git commit -F`. Afterward verify exact parent/tree/path set, accepted source
   hashes, empty shared index, unchanged clean view and peer work, then release
   the window explicitly. A refusal or formatting change is diagnosed before
   retry; no source is copied back over peers, no broad reset/stash or bypass.

Executed successfully in the lead's exclusive window. Commit
`5abf58b988589eb24477fbc61f5bf8e8cd2277ab` has parent
`ca1d37e1419451582e1df80afe489d1dcf5789b0` and tree
`b2bd7995dd33c521a4b0c95e07f6dafc75b5d973`, exactly111 accepted paths,
304679 insertions/5357 deletions (mostly captured/projected JSON fixtures).
All configured pre-commit hooks passed: Nixfmt, MigrationSpecs, WebUI i18n,
PHP-CS-Fixer, Rubocop and API i18n. Commit-message hooks passed with subject
60-column and one body72-column warnings, within the repository80-column rule.

Postcommit verifies every accepted source hash, exact parent/tree/path set,
23 unchanged peer file hashes, unchanged root/API locks,13 immutable raw file
hashes, an unchanged clean view and empty shared index. Root lock remains
`65c565b08ea125b597c159c4a1d8182351dfc79d3ebcf9444611a42618303d2c`;
API full lock remains `fa4ca15930c47bc1e20847984343a09dac26d35bf5eef458294e258ec850926f`.
The actual Git process31030 ended exit0; no child or listener remains. No push,
VM, long integration, lifecycle mutation, broad stash/reset or hook bypass.
Window explicitly released to lead for P1 then P5.

Clean view: `.gems/p2-commit-view-32xjd6r7`. Exact preparation/postcommit guards:
`.gems/p2-commit-view-receipt.json`, SHA256
`3c769c3567ffb487cee94ed305d3acb8a0a6a025ec29b24a985c5164897a2f69`.
These are ignored local execution evidence, excluded from the111-file commit.

P2 adds no migration, API declaration/parameter/type/route/version change or
dependency/pin update. The exact base-to-current-head history contains the two
separate real-backend assertion commits; P2 has no transitional commit history
to consolidate. Generated-client synchronization is not required for this
test-only, declaration-neutral change. Full history judgment remains with the
lead's final independent reviewer.

After final inventory/docs, all intended commits and quick pass, independent
review precedes these exact longer scopes from the repository root:

```sh
./test-runner.sh test 'webui#*'
./test-runner.sh test webui-protocol
```

The first proves runtime parity across all19 scripts/20 specs on the minimal
fixture VM. C1 runtime must prove real metadata/read-write/validation, OAuth
state/PKCE/code/token, actual PHP session/context/logout, callback-token refresh/
rotation/replay/revoke and representative action receipt/chain/state/readback.
The CLI refresh check is a normal-session/token component boundary; it does not
claim the production HTTP expiry-triggered refresh path ran. FPM/CLI session
ownership, exact live API HTTP statuses and receipt creation remain unexecuted
runtime assertions. The retained backend matrix remains real and lead-selected,
including the force-power completed-effect check; fake task/console output is
not physical proof. No source contract is intentionally left as a placeholder.

## Final source assertion accounting checkpoint

Read-only base/current comparison retains every original named test in all20
specs; all20 bind explicit mockJourney. Counts below support the domain-owner
assertion dispositions; they are source accounting, not runtime parity proof.
Networking+DNS remain one runner script, preserving19 total. Existing detailed
coverage homes stay in webui-coverage.md and the four domain delivery records.

| Spec | Original/new named tests | Original/new expect invocations |
| --- | --- | --- |
| admin-cluster | 11/11 | 205/205 |
| auth | 24/24 | 104/104 |
| dns | 3/3 | 109/109 |
| incident-escalation | 1/1 | 117/118 |
| jumpto | 4/4 | 8/8 |
| misc-pages | 4/4 | 55/55 |
| navigation-readonly | 6/6 | 51/51 |
| networking | 5/5 | 163/167 |
| security-advisories | 18/18 | 164/164 |
| storage-backup-export | 3/3 | 61/70 |
| support-pages | 8/8 | 114/114 |
| transactions | 5/5 | 37/37 |
| userns | 3/3 | 39/39 |
| users-admin | 6/6 | 92/93 |
| users-self-service | 11/11 | 79/85 |
| vps-admin-core | 3/3 | 34/34 |
| vps-admin-ops | 6/6 | 15/15 |
| vps-lifecycle | 3/3 | 22/22 |
| vps-user-core | 4/4 | 26/26 |
| vps-user-ops | 2/2 | 1/1 |

Counts include template-literal test declarations and `expect.poll` calls;
role loops can create additional runtime examples. No assertion count alone
establishes runtime parity. Domain records retain the concrete dispositions.

## Workspace restart checkpoint (2026-11-30, resumed)

Resume inspected current session/roster, shared HEAD and unstaged source effects.
No P2 child or service was restarted. Current results above supersede all pending
source/projection/unit/console/wrapper items in the historical checkpoint below.
No long runtime check or index/commit operation was started.

User requested save/finish turn for prepared workspace restart. No children were
spawned by P2. All three registered PHP component attempts are terminal with
MainPID0/emptyControlGroup; no owned listener, child, VM or test remains running.
No session lifecycle stop/archive/delete was invoked. No index/commit operation.

Last attempted report_to_lead ID `c642c792-96b2-40f7-b226-0bdcfdb671a0` could not
be confirmed; retry the identical report if needed after inspecting resumed state.
It reported final metadata559actions/hash/PHP pass, original20spec names retained,
console actualERB/assets compile/exactfinite transcript pass, no VM/runtime claim.

Exact remaining next actions after resume (inspect effects first):

1. Read final owner3/4 reports/acceptance. Owner3 added accessedResource.show
   closure and seven console action-state receipts; owner4 final typed rows and
   configurationRows support; all registry entries are already wired. Storage and
   accounts accepted/parked, retain their owner fixes. Latest owner0 says no
   duplicate Resource-ID aliases in storage; no further change needed there.
2. Recheck final metadata provenance source hashes against current factories;
   rerun deterministic projection only if changed, then all-profile PHP parser
   and missing-action negative. Original raw captures remain untouched.
3. Finish changed-input source quick batch incl auth/session/CORS/controller,
   actual console finite transcript cardinality (last change adds required3
   exactinput routes; prior transcript pass was before those stricter counts),
   PHP/Ruby/Node/Nix syntax. C1 wire source syntax passes, actual runtime pending.
4. Public tests/suite/webui.nix is STILL old cluster definition. Once final source
   quick/dispositions complete, replace with literal import ./webui-mock.nix;
   notify P1 inventory and P5 docs owners to finish their parked checks. Lead
   explicitly permits feature-branch source cutover before runtime parity.
5. Record complete owned path list/hashes, refresh evidence, then request lead
   coherent P2 assembly/index/commit window. No stage/commit without it. All
   intended commits + complete quick pass + independent final review precede
   long mock-VM/full19script, real-wire and backend qualification.

Potential source issues to inspect, not yet runtime failures: real user-create
receipt relies on existing services mailer (no VPS nodes), CLI PHP explicit store
path, FPM session path tmpfiles ownership; actual service/API semantics pending
review-gated wireVM. Anonymous metadata includes only actual public closures.
Do not add fake fallbacks/new captures/engines. Runtime speedup remains unmeasured.

Final restart report ID `237109eb-4fe1-4d53-bb08-f8da71903d2f` also unconfirmed during workspace pause; no source command or test remains running. Retain IDs for exact retry, do not repeat verification to repair message delivery.
