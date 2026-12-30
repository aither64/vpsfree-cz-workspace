# Final footer/PTY correction packet — 2026-12-30

## Current handoff and boundary

Owner: `implementer0`. Source/index are frozen and clean in the registered
`2026-12-30-ct-top-reconnect` worktree. Implementation, affected checks and local
input/proposal preparation are complete. Lead reported acceptance of reviewer0's
independent final affected-lane review (zero findings, including full-series
history/migrations/docs conclusions) at 21:13Z. This is **not** successful real
PTY or VM evidence, publication of the new head, merge, deployment or permission
to launch. No new VM, guest/config/source-wrapper realization, runtime operation
registration, root registration or cleanup was performed in this correction.

This packet supersedes the current-head/proposal claims in
`implementation-evidence.md`; its earlier material and all historical receipts
remain intact. Lead owns acceptance, current state and runtime registration.

## Exact history, scope and provenance

Final base → head series (two coherent commits, no fixups):

1. `18f5906b53e9fd0db0b08e2e8daf6140ff592972` — staging fetched on
   2026-12-30 at 20:47:56Z; this is the selected base, not an unqualified claim
   that a remote branch will never move.
2. `1f6b41a6e66dff07a1723ac282d569858aaee6b0` — reconnect feature, including
   its caused restart-fixture corrections.
3. `ee309daa82ec4e3a3a783c562c4ebb1582a0d778` — separate pre-existing footer
   input-blocking fix (`tui/main.rb` and its spec only).

Final tree: `f5f03155e29619c6cb349811fe3f68398cde2e12`. It is byte-for-byte
identical to the temporarily combined amendment
`42496a2f2e1ee9bb8060d14db6086c49628eb730`; splitting changed history only.
Both final commits used enabled Overcommit hooks and temporary `-F` messages.
Nixfmt/KernelEntryCorrectness/RuboCop and message hooks passed. The reconnect
message has one >72-column warning but no line exceeds the repository's
80-column limit; the focused footer message is warning-free.

Preserved local evidence refs:

- `refs/ct-top-evidence/footer-fix-original` →
  `1007a7dfdf03116ff318cb4fe27b8b84ef2da0e6` (old published/tested feature).
- `refs/ct-top-evidence/footer-fix-rebased` →
  `6dbf7064e825e04bdb1882158a0be1617c924885` (unchanged rebase).
- `refs/ct-top-evidence/footer-fix-combined` → `42496a2f…` above.

The original range `f5686f310b1f58af0f0ca6e2d9377489cd35fd25..1007a7df…`
and rebased range `18f5906b…6dbf7064…` are equal in `git range-diff`; both stable
patch IDs are `8d8a2749f52b451c3ba8ba2798bb5593b74c33a1`. Upstream's only added
commit changes `os/packages/test-runner/{Gemfile.lock,gemset.nix}` (RSpec
expectations/support packaging), not feature code, flake.lock or the selected
standalone runner's dedicated dependency lock. These two upstream files are not
feature modifications. The rebase initially lacked Git committer identity;
retained receipts show the stopped attempts, followed by a normal hook-enabled
commit using the original recorded identity. No hooks were bypassed.

Whole final branch: **19 files, 1795 insertions / 74 deletions**. The complete
inventory is `footer-fix-history.log`: nine top source files, seven top spec
files, the existing restart suite and the two existing user-doc locations.
No daemon/general client/JSON protocol changes, schemas, migrations, persistent
cache/data conversion, kernel/dependency/channel pins or generated package
metadata changes are introduced by this feature series. Existing docs/man prose
was lead-edited and reviewed earlier; this correction needs no new product doc.
No superseded feature revision was merged/deployed/released by this package.
Earlier publication is retained evidence, not proof of external consumption.

Exact review artifacts:

- `footer-fix-history.log`: full selected-base→head stat/inventory, both range
  comparisons, final identities, empty combined→final tree diff and diff check.
- `footer-fix-rebase-equivalence.log`, `footer-fix-rebase-final.log`: old→rebased
  equivalence, upstream scope and hook-enabled unchanged rebase.
- `footer-fix-final-correction.patch`: **only** rebased6dbf→final correction,
  three files, 174 insertions / 67 deletions.
- `footer-fix.fixture.patch`: caused restart-fixture correction in reconnect.
- `footer-fix.focused.patch`: separate footer source/spec fix.
- `footer-fix-original-to-final.patch`: old1007→final including upstream delta.
- `footer-fix-split-commits.log`: final commit hooks, series and tree identity.

The remote feature ref still has the old1007 publication; the final two-commit
series has not been pushed. A later publication must preserve the predecessor
lease and obtain fresh remote equality evidence, without assuming the old push
receipt covers this head.

## Correction behavior

The tall footer formerly requested terminal DSR and read raw stdin until `R`.
That can block indefinitely and consume `q` on terminals/PTYS without a reply.
`fill_row` now clears from column zero with `Curses.clrtoeol` **before** drawing
selection/search text; the unused raw cursor query is removed. Right-aligned page
text and the search cursor remain. A true 140×24 render spec traverses this
footer, forbids raw/getc/read, and checks clearing, text/page, search cursor and
refresh. This independently reviewable pre-existing defect is intentionally a
separate focused commit, per lead clarification; no indivisibility claim.

The PTY fixture now uses atomic sequence-tagged input and frame receipts. It
drains old output before accepting another non-quit key; only a new clear-delimited
frame acknowledges that sequence. It retains binary bytes until a frame is idle,
then decodes/scrubs UTF-8. Pause is sent once; any repeated redraw nudge is `r`,
not `p`. Frame waits reject old sequences and duplicate frame numbers, retry
predicates with a new redraw, and name the failed phase. Wide and compact
transitions are acknowledged serially; compact return is observed before abrupt
daemon kill. Pause/status and fresh unpaused retention after 11 seconds (>10-second
rate) remain explicit. `q` bypasses a missing ACK, with the original 3-second
helper bound. Cleanup reports secondary failures without replacing the primary
assertion; a cleanup-only failure still fails. Raw/frame/job diagnostics remain.

Resources, lifecycle assertions, JSON coverage, attempts/jobs and timeouts are
not weakened. There is no terminal-response emulation, shorter wide height,
manual restart substitute or alternative test parent. Recovery/identity/daemon
readiness semantics and JSON fail-closed behavior are otherwise unchanged.

## Checks and exact scope

All receipts are in this work directory.

| Check | Result and receipt |
|---|---|
| Meaningful pre-fix 140×24 regression | Expected failure on forbidden raw stdin call in old `cursor` → `fill_row` → render. `footer-fix-regression-before-corrected.log`. Earlier missing-fixture-setup failure is separately retained, not counted as reproduction. |
| Affected renderer | 25 examples, 0 failures, seed19122; lint on two changed Ruby files and Nixfmt pass. `footer-fix-targeted-final.log`. |
| **Sole final-head full osctl suite** | **315 examples, 0 failures**, seed26745, exit0; examples6.3s. Exact final head unchanged/clean before and after. `footer-fix-full-spec.{stdout,stderr,status,meta}` (21:04:31–21:04:46Z). Stderr: `No processes found`; the earlier namespace EPERM failure did not recur. |
| Final full top lint/format/diff | 37 Ruby files, no offenses; `nixfmt --check tests/suite/osctld/restart.nix`, full-range diff check pass. `footer-fix-final-lint.log`. |
| Exact rendered script/helper | Frozen clean preflight extracts are byte-identical to quick-checked extracts; both Ruby `-c` Syntax OK. `footer-fix-clean-preparation.log`, `footer-fix-clean-{script,helper}-syntax.log`. |
| Local deterministic fixture | Exact rendered methods/helper: primary-error preservation, cleanup-alone failure, stale/duplicate ACK rejection, serial atomic input, one pause then redraw-only nudges, split ESC/UTF-8, raw retention, resize140×24→75×12, q bypass pending ACK and successful exit. `footer-fix-fixture-check.{rb,log}`. Uses real local PTY with **synthetic child**, not real ct top or VM integration. |
| Enabled commit hooks | Both final commits pass; `footer-fix-split-commits.log`. |
| Nix input/config evaluation | No-IFD clean snapshot evaluation, actual packaged runner interface matches config drv, source and client attestation, unchanged resource/kernel gates. Details below. |
| Proposal syntax and frozen data hashes | `/bin/sh -n` both proposed scripts, Ruby gate `-c`, manifest verification pass. `footer-fix-proposal-static-check.log`. Proposals not executed. |
| Proposal boundary/client-chain audit | `footer-fix-proposal-audit.log` checks exact hashes, cached-only preparation, early pre-allocation validity, required pre-VM gate, single unchanged bounded parent/no retry/cleanup, and package→app→environment symlink chain plus gem install layout. Static only; no realized-client execution. |
| Task-reference hygiene | `footer-fix-task-ref-check.log`: no task references in the complete selected-base→final range. |

Full-suite command, repo root, final head:

```sh
export PATH=/home/aither/.nix-profile/bin:$PATH
nix develop .#rspec --command sh -ec '
  export BUNDLE_GEMFILE="$PWD/osctl/Gemfile"
  cd osctl
  bundle exec rspec spec --format progress
'
```

Earlier full/targeted/source/runtime receipts remain historical evidence at their
actual refs. They are not relabeled final-head checks. No opt-in extra PID
namespace run or second unchanged full-suite invocation was added.

## One immutable clean source for runner and VM

Accepted by lead/architect during this preparation:

- Clean Git reference:
  `git+file:///home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-30-ct-top-reconnect/vpsadminos?rev=ee309daa82ec4e3a3a783c562c4ebb1582a0d778`.
- Source: `/nix/store/lkg98d62qcz9vcrqmd5mry07q3jgj8c5-source`.
- External provenance: clean Git flake rev equals final HEAD. Refreshed **private**
  index verifies all tracked bytes/executable modes equal that HEAD, and **zero
  extras**, without changing the shared index. `footer-fix-clean-source-identity.log`.
- Committed `flake.lock` SHA256:
  `14c340137113c59143af6dd0e223699a32268a255b0a543185a5d299e7ed3c66`, equal
  to worktree and historical locked input.
- Actual `RepositorySource` metadata when original root is this store source:
  `{"sourcePath":"/nix/store/lkg98d62qcz9vcrqmd5mry07q3jgj8c5-source","revision":null,"shortRev":null,"dirty":null}`.
  No `.git` exists there. These nulls are truthful, not a relabeling as known Git
  metadata. External revision/zero-extras attestation supplies provenance. OS
  naming falls back to `pre-git`; architect found no reconnect/test dependency on
  known revision. `revisionDirty=false` in that fallback is not the cleanliness
  proof.
- Runner selected by **that pinned clean Git input**:
  drv `/nix/store/1sgjzpxkljm6a99l56pm4c9a5s0r17x9-test-runner.drv`,
  cached out `/nix/store/3827ddd0z3z7nv10z8gabh4n8cq1r6vd-test-runner`.
  Exact cached deriver matches. Packaged interface remains
  `/nix/store/9ks2gmyy84by533x75arbx3sdmias89p-test-runner`.

Local path evaluation instead selected03pc… because it included four ignored
native artifacts in libosctl. Wrapper comparison shows same dedicated runner,
osvm/deps/Ruby/nixpkgs but different libosctl/native source inputs. That is **not**
an interchangeability claim: ignored `.o/.so` can affect build/load, especially
`lib/libosctl/native.so` on the earlier RUBYLIB path. The artifact-bearing runner
was **not realized or loaded**, no ignored files were removed, and it is not in
the proposal. Its evaluation/diagnostic receipts are retained separately in
`footer-fix-runner*.json/log` and `footer-fix-source-path.txt`.

## Exact new derivations/outputs and client/helper gates

These are evaluated identities, not realized new outputs:

| Input | Derivation | Output |
|---|---|---|
| Source wrapper | `/nix/store/3ysspszw6vbr9v0znj4068h45ywdyb6v-test-runner-repository-source.drv` | `/nix/store/yz1kny3506v0vvkaqpz3a1mmk7p1vqzp-test-runner-repository-source` |
| Parent config | `/nix/store/vki79kilv9jsh6mga10cwljvayiyacbh-os-test-osctld-restart.json.drv` | `/nix/store/yzaqqr9r32ab7yn5rqfjzwsgycr03xnc-os-test-osctld-restart.json` |
| Guest | `/nix/store/9v9jz1lhaqw0smbqcwp5hqmkg0nwipg3-vpsadminos-system-vpsadminos-26.11pre-git.drv` | `/nix/store/lik8mccmvayq1a8wy7g63iy71yk2qb9j-vpsadminos-system-vpsadminos-26.11pre-git` |
| Squashfs | `/nix/store/hg0dgxvy9vfqawjlayyc56c0y21w15fm-squashfs.img.drv` | `/nix/store/4h6rrvccc9qb0d3rldlpz93gizal7j1a-squashfs.img` |
| PTY helper | `/nix/store/qc24ddh0m0q63n2h5yr54lb805fqgkqw-ct-top-terminal.rb.drv` | `/nix/store/rzd34qbi86kvyyqpp8f5i8zz1cclvwr5-ct-top-terminal.rb` |

Helper SHA256 `e0b78367fb612537585ec056726140dcf815b9b4c748707d01fe97c620bbe1e0`.
It is both an evaluated guest `extraDependencies` member and a direct derivation
input. The selected installed client chain is system package lmdzd75… →
environment l4mfb419… → gem5ajbk3… (full paths in
`footer-fix-clean-client-input.json`); the filtered source cj6wc33… matches **all
21 top Ruby files** from final clean Git source. `footer-fix-clean-client-check.log`
records evaluated package→environment→gem and guest derivation membership.

`footer-fix-realized-interface-check.rb` is a mandatory future pre-VM gate: compare
realized config/script/resources/machine paths, require helper plus exact selected
client package/environment/gem in realized guest runtime closure, compare actual
`guest/sw/bin/osctl` realpath to selected environment command realpath, and hash
all21 installed top Ruby files against the frozen clean source manifest. It
**reads bytes only**, never runs/loads osctl on the host. This gate has syntax
checks but is not claimed to have passed on unrealized outputs.

Unchanged evaluated machine: one guest,4vCPU/8192MiB RAM, 8192MiB shm reservation,
10G file disk, client/restart shells,3test shells. One default script,
attempts1/jobs1/cost10. Kernel out remains
`/nix/store/yd8vr55i75d00qfjyaymy5niq9wjqf5x-linux-6.12.123`, drv
`/nix/store/6bbgx0fx1hkljwavq1k7m38pr8lnjszk-linux-6.12.123.drv`; initrd,
QEMU and virtiofsd match historical machine inputs. Exact23-derivation config dry
run contains only userspace/config/helper builds, no fetch or selected kernel
build. Guest naming churn from truthful null revision is expected, not a kernel
lineage or pin change.

## Separate runtime preparation and launch proposals — NOT EXECUTED

Historical missing-drv failure and its diagnosis remain in
`socket-poll-runtime-boundary-proposal-evidence.md`. Local successful evaluation
does not retain derivations across the runtime boundary. The **early validity
guard stays before attempt allocation**, not moved or weakened.

1. Lead first accepts/registers **preparation only**:
   `vm-prepare-footer-fix-derivations.proposed.sh`, SHA256
   `9c85ee9280b98881eef06b26602cd3532fbbcab4f2e9b3f65608a20ba91e0070`.
   In canonical host namespace it checks exact HEAD/clean index/lock/pinned Git
   source and hashed runtime packet; roots nine already-cached clean source/
   runner/interface/nixpkgs/Ruby/kernel/initrd/QEMU/virtiofs inputs with builds and
   substitution disabled; instantiates and roots only exact wrapper/config
   **derivations** using actual packaged resolver/runner; checks derivation
   closure/roots and exact accepted23-build dry-run. New helper is intentionally
   not called a cached output: its drv is retained through config closure, and
   it can be built only in the later authorized realization. No source-wrapper,
   config, guest or squashfs output build, VM/parent, retry or cleanup here.
   Return actual runtime receipt and retained roots to lead for acceptance.
2. Only after accepted preparation receipt and separate lead registration:
   `vm-osctld-restart-footer-fixed.proposed.sh`, SHA256
   `0a85aadffa309191bf008699bb70908c00bc24642b733ee354a79d3cefc06803`.
   It retains canonical namespace/override/source/early validity checks, owned
   attempt and short private `/tmp/cttop.XXXXXXXX` state allocation, fresh host
   process/capacity/KVM checks, cached selected kernel gate, exact source-wrapper
   and config realization/rooting, actual helper+client runtime gate, roots/
   deriver/path receipts, then source and fresh host checks again. It runs cached
   runner against the same immutable clean store source, deriving the actual
   null sourceInfo, for **one whole `osctld/restart` parent**:

   ```sh
   test --jobs 1 --state-dir "$short" --no-destructive \
     --timeout 900 --stop-on-failure --verbose 'osctld/restart'
   ```

Both proposals bind `footer-fix-runtime-inputs.sha256` by its digest and verify
its11 data/gate members. New script and exact data/gate hashes are reviewable;
old launchers/preparation files remain untouched. Shell/Ruby syntax and manifest
checks pass in `footer-fix-proposal-static-check.log`. These are proposals, not
approved/executed operations. No attempt/state/service/capture IDs are assigned.

Future runtime resource/risk/stop policy remains the earlier bounded parent:
4vCPU/8GiB guest+shm and owned10G disk; service restarts/SIGKILL/ZFS/CT actions only
inside that guest. Provisional15–30min warm-cache planning window plus unknown
preparation time; assess progress rather than kill a quiet healthy run. Preserve
phase/raw/frame/job/console/driver/result evidence, authoritative parent terminal,
owned-process and guest shutdown accounting. Stop/escalate an unexpected selected
kernel build, changed hashes/inputs, missing prerequisites or conflicting runtime;
do not retry, expand scope, increase timeouts or clean resources automatically.
Only after evidence preservation and explicit quiescence/ownership accounting may
lead authorize releasing unneeded owned roots/disks. No host daemon/ZFS change.

## Remaining dependency / honest gaps

Lead acceptance of this refreshed packet and preparation proposal is next. A
successful runtime preparation receipt must precede launch registration. Final
source review is clear, but actual realized client/helper gates and the one real
full-parent VM proof are outstanding. In particular, real paused/unpaused retained
rows, late import, wide/observed compact transition, abrupt recovery, same top/init
PIDs and timely disconnected quit need that parent result; synthetic fixture and
Ruby specs do not establish them. The last real failed parent remains diagnostic
evidence, never a pass. No current-target-ready/production usability claim.
