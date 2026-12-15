# D: Python 3.14 / filelock host-build blocker

Source/cache diagnosis by implementer4, 1 December 2026. Package ready for
acceptance. No application edits, package builds, pytest runs, kernel compilation
or CI execution. Only this tracking note was added. H0/P1 retains root-flake and
lock ownership; architect0 owns any correction/check release.

## Result

The selected snapshot has no Linux filelock source fix for the historical
failures, but its exact standard and OS-overlay filelock derivations agree and
their outputs are available from the NixOS cache. A dry run proposes substitution
only. This can avoid rebuilding the known failing dependency once H verifies the
final effective host package identity; it does not explain away the historical
failures or prove the complete host closure builds.

No workaround or additional test skip is justified now. Preserve the existing
assertions and use exact available outputs if the final host graph matches.

## Exact input and package identities

H0 confirmed primary nixpkgs `3fdd4fc17f987c7eff63ee7f0bc376e8eb90e495`,
NAR `sha256-xcFPCx9jwVrzyrPS6SuFmnaHUbNlw9C5qQWEfx/ksBg=`, timestamp
`1796113894`, resolved source
`/nix/store/dyjaivkgq8glk8d53yzhsyga142qyfpz-source`.

The package expression at that source selects filelock `4.2.4`, Python `3.14.10`,
upstream tag `4.2.4`, source
`/nix/store/mg155ri2ki425fnanwdlwwb9qcpsjkv9-source`, NAR
`sha256-oN4nr4p/vPpg5620LEpqYILofYl2rpaPN5lJqySR6ZE=`. The source was fetched
with the expected hash for inspection, without building a package.

| Selected package identity | Exact path |
| --- | --- |
| Derivation | `/nix/store/qcad4lvy0gxidv69yqpgrz2r6y9cnsz9-python3.14-filelock-4.2.4.drv` |
| `out` | `/nix/store/6vwzlrm6vnwdnr42jjvpxdg98f8kkncj-python3.14-filelock-4.2.4` |
| `dist` | `/nix/store/p8wikvda3ql6n8pmvrn5arynd6x0cn4z-python3.14-filelock-4.2.4-dist` |

Both plain import of the exact nixpkgs source and import with the current own OS
flake's `overlays.all` yield these same paths. This was an overlay-only package
evaluation, not a host-system evaluation. H's remaining module adaptation and
final effective host `pkgs` binding are still required.

`cache.nixos.org` returns narinfo for both outputs, naming the exact `qcad...`
deriver and a `cache.nixos.org-1` signature. Both corresponding requests to
`cache.vpsadminos.org` return 404. These are availability observations, not local
substitution/signature-verification or pytest results. A Nix dry run for the
exact standard package succeeds: 24 paths to fetch, 215.0 MiB unpacked, no builds.
It requested only `out`; `dist` availability was checked separately by narinfo.

The current package has no patches. Compared with prior nixpkgs
`fe08e4f8a90a7db0eeaa0916247187cf09ea4c71`, filelock source/hash and Linux
test exclusions are unchanged; the expression adds only a FreeBSD `doCheck`
guard. The prior failure's Python was already `3.14.10`. A Python version change
therefore does not explain the difference. Native dependency derivations changed;
the prior log lists pytest-asyncio `1.4.1.post1`, while the inspected current
package uses `1.4.1`. No causality is established from that difference.

## Historical failures: two distinct boundaries

[P0-ci-45278465467.log](P0-ci-45278465467.log), lines 3955–3987, records the
failure of `/nix/store/rvgjsm5yax4w4ndwxhk3438lm6j6b4i8-python3.14-filelock-4.2.4.drv`
on `gh-runner2.int.vpsadminos.org`: 12 failed, 2270 passed, 74 skipped in
962.61 seconds. The log retains only the builder's last 25 lines. Read-only
`nix log` requests for the old and current derivations returned a cache header
but zero body bytes, so they supplied no missing traceback.

**Eleven process-identity cases fail their precondition.** They include time
namespace, hidden boot ID, recycled PID, other PID namespace and dead-owner
start-token scenarios. They assert a non-None `process_start_token(os.getpid())`
before their intended scenario. In the exact upstream source:

- `src/filelock/_identity.py:193–237` deliberately returns None when the time
  namespace has a boottime offset, its view cannot be established, or the process
  stat cannot be read/parsed. Missing boot ID alone produces zero high bits;
  it does not make the token None. This is conservative runtime behavior.
- `tests/test_process_identity.py:29` already defines `_NEEDS_START_TOKEN` for
  some native-token tests. The eleven failed Linux-only cases do not use that
  marker or initialize a known zero-offset time view before obtaining the token.
- `tests/pid_namespace_helpers.py` supplies `pin_time_namespace`; the dedicated
  `test_process_start_token_read_only_without_a_boottime_offset` covers zero,
  shifted, unreadable and unshared namespace views explicitly.

The failure location establishes an unmet environment/capability precondition,
not an observed incorrect stale-owner/reclaim verdict. It does not identify
which proc/namespace condition existed in the historical builder. Treat shifted
boottime or restricted proc access as hypotheses until measured in that builder.
A dependency-free source probe on this shell's Python 3.13.18 found the initial
time namespace, zero offsets and both raw/public tokens present; this is not a
Python 3.14 or Nix-builder reproduction.

**One async case fails a separate child-exit deadline.**
`test_async_filelock_transition_admission.py:116` exercises queued acquisitions
giving up behind a waiter, then releases the lock and calls
`assert_file_lock_state`. The helper at
`tests/async_filelock_cancellation_helpers.py:30–46` uses a multiprocessing
`spawn` child, joins for five seconds and first asserts that the child exited.
Only afterward does it assert exit code and acquired state. The child attempts
a nonblocking lock (`timeout=0`). Thus the retained failure does not establish a
wrong lock-state result: startup, acquisition/release, child shutdown and runner
load/deadlock remain distinguishable possibilities. Do not increase the deadline
or suppress the case merely to obtain green output.

## Smallest remaining checks, only if needed

1. H binds final effective host `pkgs.python3Packages.filelock` to exact
   derivation/output paths and rechecks substitution. If it remains `qcad...`,
   reuse the available dependency output during the already-required host build;
   do not launch a cold dependency campaign for additional confidence.
2. If the graph differs, substitution fails or a new build reproduces the
   blocker, run only the two actual failure modules/case in the real Nix builder.
   This preserves assertions and avoids the 16-minute full filelock suite.

The exact-source diagnostic expression is:

```sh
nix build --dry-run --impure --no-link --option allow-import-from-derivation false --expr '
  let pkgs = import /nix/store/dyjaivkgq8glk8d53yzhsyga142qyfpz-source {
    system = "x86_64-linux";
  }; in pkgs.python314Packages.filelock.overridePythonAttrs (_: {
    pytestFlags = [ "-vv" "--tb=long" "tests/test_process_identity.py"
      "tests/test_async_filelock_transition_admission.py::test_acquires_giving_up_behind_a_waiter_leave_the_lock_releasable" ];
  })'
```

This focused expression was not evaluated or built by D. First inspect its dry
run: stop if it would compile the interpreter/toolchain or other unrelated
dependencies. After a sufficient release, the native watcher can run the same
command without `--dry-run`, bounded by `timeout 180` and `--max-jobs 1`.
Expected test cost is seconds to roughly one minute once inputs are available;
180 seconds is a stopping budget, not measured performance. Stop at a shared
dependency/preparation failure and retain full builder logs rather than retrying
the whole host build.

For identity failures, capture raw stat-read success, errno for namespace/proc
reads, time/time-for-children inode equality and timens offsets **inside the
failing builder**. If that proves an unsupported native token view, a separately
released minimal tests-only correction can initialize a known view with the
existing helper in precondition-dependent unit cases while retaining all
shifted/unreadable/fail-closed assertions. Do not modify runtime behavior to
invent a token or disable an entire test module.

For the async case, retain the exact traceback and bounded child startup,
acquire/release and exit observations before choosing a correction. Running its
single test in isolation distinguishes suite interaction from a reproducible
failure but one isolated pass does not prove a flaky full-suite failure fixed.
No correction or costly reproduction is authorized/executed by this note.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-01-vpsadminos-nixpkgs-2611/)
