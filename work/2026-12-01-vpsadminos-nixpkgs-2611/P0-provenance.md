# P0: prior 26.11 port provenance

Read-only inventory by implementer0, 1 December 2026. Package ready for lead acceptance; capacity available after this report. No new tests, evaluations, builds, application changes, source-session mutations or peer-session messages. Current identity verified with `dev-session current` in this session's tracking directory; both identity environment variables absent, matching the trusted thread binding. Live same-session roster verified before investigation.

## Source authority and sensitivity

Source session: `2026-11-22-vpsadminos-nixpkgs-2611`. The installed runtime's `workspace-sensitive-sessions.rb` resolves its private marker to `/home/aither/.local/state/dev-workspaces/sensitive-sessions/vpsfree.cz-8a2a555cb2f65b33/2026-11-22-vpsadminos-nixpkgs-2611.json`. The parent directory exists and the marker is absent; the source manifest has no `sensitive` flag. Source is ordinary under the installed authority. This inventory and downloaded historical logs are retained only in the current tracking directory. Raw logs are Git-ignored.

Sources: [manifest](../2026-11-22-vpsadminos-nixpkgs-2611/portal.yml), [state](../2026-11-22-vpsadminos-nixpkgs-2611/state.md), [plan](../2026-11-22-vpsadminos-nixpkgs-2611/plan.md), [design](../2026-11-22-vpsadminos-nixpkgs-2611/design.md), [review](../2026-11-22-vpsadminos-nixpkgs-2611/review-result.md), [repin](../2026-11-22-vpsadminos-nixpkgs-2611/repin-evidence.md), and Git objects in `repos/vpsadminos.git`. The design now contains a 1 December proposal at its top; that is reference material, not proof it was implemented or authority for this package.

## Exact repository range

- Repository/remote: `vpsfreecz/vpsadminos`, `git@github.com:vpsfreecz/vpsadminos.git`; target `staging`.
- Source branch: `refs/heads/2026-11-22-vpsadminos-nixpkgs-2611`.
- Registered initial base: `e9d55bada43c888ae91139d549d156a0831817de`, from source `portal.yml`, confirmed as parent of the first feature commit. This is recorded historical provenance, not an inferred merge-base.
- Exact final head: `7d58228a64f4d5af44cb72206e84552442495bb6`; source worktree HEAD, local feature ref, `refs/remotes/origin/2026-11-22-vpsadminos-nixpkgs-2611`, and fresh SSH `git ls-remote origin refs/heads/2026-11-22-vpsadminos-nixpkgs-2611` all agree.
- Final tree: `2a57cd733349e068da3419dbc9d4f10a4aa715ff`.
- Final diff: 93 files, 946 insertions, 368 deletions. Exact net changed paths follow below.

| Order | Exact commit | Subject / owner |
| --- | --- | --- |
| 1 | `14c6441284378525c7ecb10b6983406c7e9a0944` | os: port host evaluation to the 26.11 nixpkgs snapshot — H |
| 2 | `375dab01f891f5b55ffafdebfe85094c5fb252c8` | nixos: prepare 26.11 guest images without moving stable tags — G |
| 3 | `37459feea82bf5c0467a7cce5820747431bdbb83` | os: set the development version to 26.11 — V |
| 4 | `f32af769c45e322d33b31a941600a0da7276ca9a` | os: update packaged gem dependencies — V, generated |
| 5 | `003431a401ec887e197cd4a6e8e022ab659bb668` | docs: refresh the Nixpkgs porting procedure |
| 6 | `4d309477a7e88eaeb6a66bc2f5230aa09e47ded1` | tests: inherit the NixOS disk image fixture state version |
| 7 | `faa083a4fa6826f4b69795aae58b5987264c20c6` | os: stage eudev hwdb inputs inside the generator root |
| 8 | `7d58228a64f4d5af44cb72206e84552442495bb6` | linux: restore GCC 16 plugin casts on Linux 6.12 |

The source retains `refs/heads/2026-11-22-vpsadminos-nixpkgs-2611-before-staging-26-11` at the formerly published `d0765feaf50c8e43bddda561bfde14757942b17a`. Repin evidence records H/G changes and patch-identical replay of V/gems/docs. No migrations in this series. Source review calls for folding disk/hwdb repairs into their logical owner on release refresh and retaining GCC compatibility only where still required; this inventory makes no history edits.

## Dirty and retained resource inventory

`git --no-optional-locks status --short --untracked-files=all` in the source vpsadminos worktree is empty. Separate `ls-files --others --exclude-standard` and `ls-files --others --ignored --exclude-standard` each return zero files. There is no uncommitted application port delta to recover.

Source recovery stash `refs/stash` remains at `e1e5d9c877be155390bdd6c47ab508879323c815`. Its tracked delta against its first parent names `os/modules/services/hardware/eudev.nix` and `tests/nixos-disk-image-reuse-check.nix`; these paths also have final commits above. Do not apply or discard it based on this inventory.

The shared workspace's source tracking has modified tracked `plan.md`, `portal.yml`, `state.md`; untracked `design.md`, `H-evidence.md`, `HW-evidence.md`, `ci-stateversion-evidence.md`, `repin-evidence.md`, `review-packet.md`, `review-result.md`, and `.h-hook-gems/`. Numerous raw `.log`/patch/JSON fixtures remain ignored beneath that source tracking directory. Relevant cited logs exist, including V, K, HW, earlier CI and RSpec logs. Nothing there was changed. The current session's lead/architect own plan/state/design updates; this package only adds this evidence and the two ignored historical failed-job logs.

## Pin graph and consequential decisions

Final `flake.lock` SHA256 is `13a25c935eb40a1e69d58d0dee3d34b4c3cb439a27fcf379a487d4e50a70b31a`. Static comparison against the exact base shows only node `nixpkgs_2` changes; root mappings and all other nodes are equal.

- Primary original/locked revision: `fe08e4f8a90a7db0eeaa0916247187cf09ea4c71`, immutable GitHub URL selected from `staging-26.11` on explicit prior user direction. NAR `sha256-Jkhdk/locMfxHG3npg4pXTn7rETf1GWgXY4weTckd90=`, lastModified `1795342433`.
- Independent unstable: `2786a2a72088ecf32aea5b3ec52099e6a7cff78f`, NAR `sha256-f/VVvxf5RsQgWVhUtefoca5ktVg0DA2bnkMOcmSnozo=`. It remains separate; the initial host port used this same revision before the primary repin.
- Historical 26.05 guests keep `94c3211b0ee8ba969a3f12eb4aff8ba0f72971dd`, NAR `sha256-IEuDsf80ubivfpidbRsIm30HVo7PZIdZt1stRsbaY4Y=`; 25.11 keeps `b6018f87da91d19d0ab4cf979885689b469cdd41`, NAR `sha256-twXPFqFsrrY5r28Zh7Homgcp2gUMBgQ6WDS98Q/3xFI=`. Their generated originals follow their own release channels, while build locks stay exact. Raw latest module and stable/latest image tags remain 26.05; 26.11 candidates have explicit names.
- H adapts removed upstream host interfaces: scoped disabled-channel advisory, upstream daemon option reuse, kernel platform metadata, inactive systemd-initrd GID validation, fprintd PAM disabled. Preserve runit and existing host defaults; no kernel catalog/source/configuration bump by H.
- G adds a self-contained 26.11 guest module and release-matched historical template routes/fixtures. Generated URL and nested locked source identity are consequential: the initial independent review found a fresh 26.05 guest would stop following its released update channel; G repaired both ordinary/impermanent originals without changing their locks.
- V sets 26.11.0 source versions and regenerates all twelve local gem package sets. Evidence says third-party pins/hashes remain intact. `make -B gems` was necessary because directory-named targets otherwise skipped; no gem upload/build ID change.
- Fixture fix removes only the conflicting 26.05 override, inheriting shared release stateVersion. HW copies dereferenced hwdb data into the alternate root and requires a nonempty output. GCC package patch applies only GNU GCC >=16 to reviewed 6.12 sources through 6.12.118; later/uninspected versions are deliberately excluded.
- No schema, state-format, pool feature, wire/API migration, coordinated node rollout, merge, deployment, image publication or numbered livepatch release is evidenced/authorized by the prior port. Old generations/guest locks remain the recovery boundary; old software does not undo on-disk writes.

## Available verification and its exact limits

### Passing focused evidence

[H evidence](../2026-11-22-vpsadminos-nixpkgs-2611/H-evidence.md) binds initial host checks to `3f3745af82c678ab6fb608df369fda1e1afee3f1` and its older primary snapshot, not the final pin. [Repin evidence](../2026-11-22-vpsadminos-nixpkgs-2611/repin-evidence.md) binds checks to exact `003431a401ec887e197cd4a6e8e022ab659bb668` with IFD disabled:

| Attribute | Evaluated derivation |
| --- | --- |
| `checks.x86_64-linux.os-eval` | `/nix/store/541171d78mmnyz1m0dnkn7nkykmn1mb9-vpsadminos-system-vpsadminos-26.11.git.003431a.drv` |
| `packages.x86_64-linux.toplevel` | `/nix/store/df2hyl178a5abnb6nj5c71x05cll4ip7-vpsadminos-system-vpsadminos-26.11.git.003431a.drv` |
| `packages.x86_64-linux.template-stable` | `/nix/store/486hl1vcv76n0lmrq34jcahgb59qdv06-tarball.drv` |
| `packages.x86_64-linux.template-impermanence-stable` | `/nix/store/nf3pv86zkapkprc2ync1zw1r7v2s6xwv-tarball.drv` |

Repin logs record eight input-lock assertions plus candidate stable/impermanence generated guest checks passing. Historical CLI template checks exist at reviewed `e39426b29f79333cc8b461ccbe0f209b8117530b`; all eight locks pass again at `d0765feaf50c8e43bddda561bfde14757942b17a`. V's twelve-package source/lock/gemset consistency log is at `6e6a8ccd03e46f71dd2f25a9676c11795c428eca`; later replay equivalence is documented, not a new final-head runtime check.

[Fixture evidence](../2026-11-22-vpsadminos-nixpkgs-2611/ci-stateversion-evidence.md) has exact baseline conflict and real-module focused red/green; aggregate green eval exceeded its local budget. [HW evidence](../2026-11-22-vpsadminos-nixpkgs-2611/HW-evidence.md) has exact baseline `/nix/store/ixsymcqvwiw6smis2v3idgqv3n1fzsnn-hwdb.bin.drv`, fixed `/nix/store/v76bp94cnwyfxpxw1zfp5mvqsiv758kk-hwdb.bin.drv`; alternate cached eudev 3.3.0 A/B produced an 11,783,375-byte database and AHCI lookup, but exact toolchain build was not run locally.

`K-gcc-plugin-and-matrix.log` records source `1dfea587406b7dd79973831d1677fb2418e5e9aa`, archive SHA256 `sha256-IvyBosmZkpWxAK4Bz0sQ+RBwUQZwN+GtBxwjBY1lAdQ=`, exact GCC wrapper `/nix/store/2kc8y3acq22x2s36q52haxkagvvkj8ag-gcc-wrapper-16.2.0`, matching target plugin headers, baseline failure, patched single-plugin compile/load pass with same-version substituted GMP headers. Selected source/header/applicability matrix and unchanged 6.18 drvs are recorded. Final-head `K-qualification-eval.log` evaluates `/nix/store/18j7mqvaxqhvyvz55vx9h71g04psn0ak-livepatch-qualification-check.drv`; an evaluation is not qualification.

### Earlier CI, retained logs

The source state and logs record these terminal results on repin head `003431a401ec887e197cd4a6e8e022ab659bb668`:

| Run | Result / evidence |
| --- | --- |
| `45073010179` host CI | Fixture stateVersion conflict; `ci-45073010179-attempt1.log` |
| `45073127631` image dispatch | hwdb missing inputs/output; `ci-45073127631-attempt1.log` |
| `45073010195` image push | jemalloc one failing test: `/nix/store/vi7fg2xip8nzn97rawchx46qnnf5b2z7-jemalloc-5.4.0.drv`, output `/nix/store/ysnsr0ivp4mllp9pkh7fmkiya17j7jfr-jemalloc-5.4.0`; 113/125 passed, 11 skipped, 1 failed. Case/assertion absent; `ci-45073010195-attempt1.log:3796`. |
| `45073010093` livepatch | Linux 6.12.113 GCC CONST_CAST plugin failure; `ci-45073010093-attempt1.log` |
| `45073010077` RSpec | Six-hour dev-shell cancellation before specs; `ci-45073010077-attempt1.log` |
| `45073010096` RuboCop | Passed per source state |

Earlier initial published head's RSpec `45065136121` failed before specs at `/nix/store/wkff62w8wkq9h91vslmgfk1cy9lgqqhw-nix-functional-tests-2.35.6.drv`, Meson `main - nix-functional-tests:build`. `rspec-45065136121-attempt1.log:1392` retains only the failure summary. RuboCop `45065136094` passed per state. These are older inputs, not evidence that the final pin fixes either dependency failure.

### Newly retrieved completed final-head CI

Read-only `gh run list --commit 7d58228a64f4d5af44cb72206e84552442495bb6` returns exactly two runs. Their final results supersede the source state's queued status. No run/retry/cancellation was started.

| Run / completion UTC | Proven result |
| --- | --- |
| [CI 45278465467](https://github.com/vpsfreecz/vpsadminos/actions/runs/45278465467), 24 Nov 02:01:38 | Image-repository module, guest compatibility/generated flakes, squashfs, NixOS persistent activation, NixOS and OS disk reuse, builtin/external ZFS parity all passed. Toplevel closure FAILED; runtime suite skipped. |
| [Livepatch 45278465579](https://github.com/vpsfreecz/vpsadminos/actions/runs/45278465579), 24 Nov 02:35:23 | Discovery passed; dynamic producer capture FAILED; matrix skipped and receipt/count closure failed. |

Host log [P0-ci-45278465467.log](P0-ci-45278465467.log):3955 binds the first failing builder to `/nix/store/rvgjsm5yax4w4ndwxhk3438lm6j6b4i8-python3.14-filelock-4.2.4.drv`. Twelve tests failed (2270 passed, 74 skipped), including an async lock-probe exit assertion and process/time-namespace identity tests (`assert None is not None`). Python/mypy/pytest-xdist and subsequent Nix/Rust/Ruby/system dependencies then fail transitively. Exact final toplevel drv: `/nix/store/xvr6rqiwgmzisfgd1i60mknpgc2sx3a1-vpsadminos-system-vpsadminos-26.11.git.7d58228.drv`. Underlying complete filelock assertion logs are not in the GH tail; diagnosis is outside this package.

Livepatch log [P0-ci-45278465579.log](P0-ci-45278465579.log):1749 binds failure to `/nix/store/h18xma2g3idxm9d8rkwlyan2s7aqp0zy-lp_612113_1_85513dcd7db3-1.drv`, intended output `/nix/store/69b3mvpb6h5j55x4bhnx4vp4hq65y6c1-lp_612113_1_85513dcd7db3-1`. `gcc-common.h:341` still references missing `CONST_CAST`, causing stackleak plugin compilation failure and zero producer outputs. The same run first built the fixed ordinary `/nix/store/wdj53zpp907kvgkrmwxzyb18hcrv0d3s-linux-6.12.113.drv` and builtin-ZFS `/nix/store/6495hzzv57xjp9wdvh4d3rzbppap3crm-linux-6.12.113.drv`, then advanced to the producer. This narrows the residual failure to producer capture; it does not establish a correct livepatch source transformation or runtime qualification.

## Review and provenance gaps for design synthesis

- Independent initial review at `e39426b29f79333cc8b461ccbe0f209b8117530b` found one Blocking fresh-image update-channel defect, subsequently fixed in its requested direction. Repin and final three-fix batch review were reported clean by saved reviewer0 (`gpt-6.2-sol`, xhigh); final-batch exact history/delta files remain. The standalone review result file predates the repin/fixes; later review conclusions are in state/evidence, not a separate final report.
- Focused compiler success and final producer failure coexist: do not claim GCC/livepatch compatibility is resolved. No fresh diagnosis or speculative fix here.
- Exact final host build failed filelock, not jemalloc; that does not prove the older jemalloc assertion was fixed. No exact final RSpec, image VM boot, full host runtime, generated-lock rebuild consumption or livepatch receipt/boot qualification passed in available evidence.
- Saved successful checks are bound to particular older heads/inputs. Replaying a patch does not transfer build/substitution/runtime evidence to a new base or release pin. Complete source/input graphs remain recoverable from exact Git locks/fixtures, not recomputed by this package.
- Source tracking is partly uncommitted and contains a newer proposal. Preserve it as reference with explicit dates; no source-session resource was adopted or repaired.
- No migration/deployment/release integration is established; source branch remains published development work. Current upstream assessment belongs to P1/architect0, not this package.

Next dependency: architect0 synthesizes these exact prior-owner patches and unresolved final CI failures against P1's current upstream inventory. Lead accepts P0 before assigning the next executing package.

## Exact changed-file inventory

Net base-to-head paths/status (Git objects, no source checkout writes):

```text
M	.version
M	PORTING.md
M	converter/lib/vpsadminos-converter/version.rb
M	converter/man/man8/vpsadminos-convert.8.md
M	docs/containers/nixos.md
M	flake.lock
M	flake.nix
M	image-scripts/README.md
A	image-scripts/images/nixos-26.11-impermanence/build.sh
A	image-scripts/images/nixos-26.11-impermanence/config.sh
A	image-scripts/images/nixos-26.11/build.sh
A	image-scripts/images/nixos-26.11/config.sh
M	image-scripts/include/nixos.sh
M	libosctl/lib/libosctl/version.rb
M	os/configs/image-repository.nix
M	os/lib/nixos-container/stable/base.nix
A	os/lib/nixos-container/stable/historical-nixpkgs.nix
A	os/lib/nixos-container/stable/vpsadminos-26.11.nix
M	os/lib/nixos-container/template-flake.nix
M	os/modules/nixos-compat.nix
M	os/modules/services/hardware/eudev.nix
M	os/modules/services/livepatches/tests/default.nix
M	os/modules/services/misc/nix-daemon.nix
M	os/modules/system/activation/top-level.nix
M	os/packages/linux/default.nix
A	os/packages/linux/gcc-16-plugin-const-casts.patch
M	os/packages/linux/generic.nix
M	os/packages/linux/manual-config.nix
M	os/packages/osctl-env-exec/Gemfile
M	os/packages/osctl-env-exec/Gemfile.lock
M	os/packages/osctl-env-exec/gemset.nix
M	os/packages/osctl-exporter/Gemfile
M	os/packages/osctl-exporter/Gemfile.lock
M	os/packages/osctl-exporter/gemset.nix
M	os/packages/osctl-exportfs/Gemfile
M	os/packages/osctl-exportfs/Gemfile.lock
M	os/packages/osctl-exportfs/gemset.nix
M	os/packages/osctl-image/Gemfile
M	os/packages/osctl-image/Gemfile.lock
M	os/packages/osctl-image/gemset.nix
M	os/packages/osctl-oomd/Gemfile
M	os/packages/osctl-oomd/Gemfile.lock
M	os/packages/osctl-oomd/gemset.nix
M	os/packages/osctl-repo/Gemfile
M	os/packages/osctl-repo/Gemfile.lock
M	os/packages/osctl-repo/gemset.nix
M	os/packages/osctl/Gemfile
M	os/packages/osctl/Gemfile.lock
M	os/packages/osctl/gemset.nix
M	os/packages/osctld/Gemfile
M	os/packages/osctld/Gemfile.lock
M	os/packages/osctld/gemset.nix
M	os/packages/osup/Gemfile
M	os/packages/osup/Gemfile.lock
M	os/packages/osup/gemset.nix
M	os/packages/osvm/Gemfile
M	os/packages/osvm/Gemfile.lock
M	os/packages/osvm/gemset.nix
M	os/packages/svctl/Gemfile
M	os/packages/svctl/Gemfile.lock
M	os/packages/svctl/gemset.nix
M	os/packages/test-runner/Gemfile
M	os/packages/test-runner/Gemfile.lock
M	os/packages/test-runner/gemset.nix
M	osctl-exporter/lib/osctl/exporter/version.rb
M	osctl-exportfs/lib/osctl/exportfs/version.rb
M	osctl-exportfs/man/man8/osctl-exportfs.8.md
M	osctl-image/lib/osctl/image/version.rb
M	osctl-image/man/man8/osctl-image.8.md
M	osctl-oomd/lib/osctl/oomd/version.rb
M	osctl-repo/lib/osctl/repo/version.rb
M	osctl-repo/man/man8/osctl-repo.8.md
M	osctl/lib/osctl/version.rb
M	osctl/man/man8/osctl.8.md
M	osctld/lib/osctld/version.rb
M	osup/lib/osup/version.rb
M	osup/man/man8/osup.8.md
M	osvm/lib/osvm/version.rb
M	osvm/man/man1/osvm.1.md
M	svctl/lib/svctl/version.rb
M	svctl/man/man8/svctl.8.md
M	test-runner/lib/test-runner/version.rb
M	test-runner/man/man1/test-runner.1.md
M	tests/fixtures/nixos-container-persistence.nix
M	tests/fixtures/nixos-container-releases.nix
M	tests/nixos-container-eval.sh
M	tests/nixos-container-image-repository-eval.nix
M	tests/nixos-container-modules-eval.nix
M	tests/nixos-container-persistence-check.nix
M	tests/nixos-container-standalone-eval.nix
M	tests/nixos-container-templates-eval.nix
M	tests/nixos-disk-image-reuse-check.nix
M	tools/osctl-env-exec/osctl-env-exec.gemspec
```
