# Managed snajpagent owner feasibility

## Scope

The probe uses a supervised Linux PTY to start upstream's native owner and the
portal-like test client uses its private SV/1 socket. A separate terminal uses
native `--attach`. Work is limited to disposable fixtures and a registered
transient user test service. The fixture's network namespace has only loopback,
its test provider is bound to `127.0.0.1`, and both IRC roles are disabled. The
worker receives a clean environment and temporary home and dotdir. No host
configuration or system service is being changed.

## Source and build

The initial upstream master snapshot was
`1cb45b3babaa068cf8aba507ddd1a8508807423e`. In a shallow copy, the documented Nix
shell configured successfully, but `make` exited 2 before compiling because no
reachable tag could supply its version. Fetching the full history and tags
resolved `0.99.9` as the reachable version base without changing that HEAD.
This base supplies version metadata for source builds. The test target is
upstream master `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c`.
The newer source changes quota handling for active goals and native compaction.
The worktree and build command are independent of any installed release.

```sh
nix develop --profile "$fixture/nix-shell-profile" --command bash -euc \
  './configure --debug --require-av --require-pdf --require-audio-device; make -j4 all tests/test_store'
```

The configured worktree is `/tmp/sv2.9eG8V6Tw/selected` on this host. Build output
is in `owner-fixture-9eG8V6Tw/build-selected.log`. The documented configure step
updates `config.mk` in the disposable checkout. The development environment is
`/nix/store/pbz5x1hmyfv4swhh4h984f0kqrwkac3i-snajpagent-development-env`. Its
session-owned profile generation was verified as a GC root before the test.

## Host prerequisites observed

Linux `6.18.57` mounts cgroup v2 read-write. The local executable runs as UID
1000 and the host exposes the CPU, memory, I/O and PID controllers. Both
`/tmp` and `/var/tmp` are on ext4. An unprivileged user and mount namespace
with private propagation bound two disposable ext4 directories over `/tmp` and
`/var/tmp`. `findmnt -rn -T` showed ext4 at both mountpoints and
`stat -c '%d:%i'` matched each backing directory. This used the real util-linux
`mount` binary with `--no-mtab --bind` under
`unshare --user --map-root-user --mount --net --fork --propagation private`.
These checks establish local primitives. The separate host fixture owned by
implementer3 covers per-session grouping, accounting, scratch isolation and
cgroup drain.

## Native probe result

**Passed on upstream master `a7c2d628845d19399bb57a7c02f04aa3ab2ee38c`.**
The supervised PTY owner supports both clients, including when its working
process and the clients have different mount namespaces. A replacement
headless engine or transport is unnecessary for this dual-access path.

The executable reports `snajpagent 0.99.9-a7c2d628-dirty`. Only the generated
`config.mk` differs from the upstream tree. The `snajpagent` binary SHA-256 is
`573b05cc24c4dd80d1737957a5f9051c51d2a7614a1fa559641cb2d4918ca6eb`; the native
history fixture reader `tests/test_store` SHA-256 is
`b47262eea8308e2d258f661c4635778149123f07a7579f122d0b7e5bb5a14fb8`.
The earlier `1cb45b3` inspection is source evidence only.

Run `r8` returned exit 0. The entry point (`kit/run.sh`) runs the driver as
UID 1000 in a loopback-only network namespace. The two owners use separate
native state directories. The lead worker enters a distinct unprivileged mount
namespace and binds private ext4 scratch over `/tmp` and `/var/tmp`. Its native
socket directory stays outside scratch. The classic client and SV/1 observer
remain outside the worker's mount namespace. The driver uses upstream's PTY,
SV/1, fake Responses and native history helpers. To reproduce the cross-mount
case, copy the fixture kit into a fresh disposable root, keep `r8` as the
attempt argument, and choose a fresh resource UUID. The original invocation was

```sh
fixture="$PWD/owner-fixture-9eG8V6Tw"
dev-session service run 2026-12-11-snajpagent-portal-integration --as-is \
  --id f263686a-0e91-44ef-94bf-70a6a643e630 \
  --name owner-dual-access-a7c2d628-r8 --cwd "$fixture" --json -- \
  "$fixture/kit/run.sh" r8
```

The major outcomes were:

| Check | Observed outcome |
| --- | --- |
| Unattended launch and writer exclusion | Two freshly named owners published different exact native IDs and instances. After initial PTY detach, both owners were live. A second `-e --resume <exact ID>` exited 3 with `session is already open`. An earlier attempt observed a bound socket node before listen. Readiness requires a successful SV/1 hello for the exact ID plus terminal endpoint proof. |
| Classic vs portal control | Real `--attach <exact ID>` refused while the portal-like process held the controller. After that process exited, classic attachment succeeded during the held provider request. A fresh semantic observer read active state and queried the original committed receipt while classic held control. Its controller reservation was refused. After classic detach, a new semantic controller bound. Cancel with the previous controller generation was refused. |
| Transcript, receipts and cross-mount operation | In `r8`, SV/1 committed the portal input at sequence 5. The same receipt returned to the new client and on the same-ID retry. The native journal contained exactly two lead inputs and one separate member input, with one real native tool completion in the lead journal. The tool wrote a fixed marker into the backed private `/tmp`; the marker was absent from the outer client's `/tmp`. Both client paths continued to access the same owner across that mount boundary. |
| Draft behavior | An SV/1 draft survived disconnect, detach and semantic rebind and appeared in classic's composer. An earlier fixture run showed that typing at classic's cursor appended to the same draft. Clearing it explicitly before submitting the CLI turn gave the intended standalone input. A separate unsent native draft acknowledged before a clean quit was absent on resume. |
| Clean owner restart | SV/1 quit reported intent then exit 0. Both sockets disappeared. Exact resume preserved the journal and session ID with a different owner instance. The journal sequence advanced from 22 to 23 in `r8`; receipt lookup for the original admission returned `unknown`. |
| Hard owner exit after a completed turn | An exact verified member owner PID was signaled through a Linux pidfd. The catalog became stored and both socket inodes remained. Exact resume replaced the stale endpoints, retained the known journal prefix at sequence 11 and exposed a new instance. Lookup of the earlier committed request again returned `unknown`. No input was resent in either restart case. |

`r6` also passed the same-mount dual-access and clean restart scenario. `r7`
passed with the hard-exit case added. Earlier attempts corrected fixture
arguments for passive list/attach, a logging argument collision, waiting for
an idle prompt while attaching to an active turn, the shared-draft assumption,
and a pre-listen socket race. They do not count as passing runs.

## Implementation consequences and remaining verification

- Retain the Linux PTY owner. Add a narrow supervised start/resume readiness
  contract around the existing native bootstrap and its READY handle or use
  validated handshake evidence with equivalent exact identity. Keep terminal
  output out of the portal runtime contract. The prototype uses an initial PTY
  for the standard CLI bootstrap and explicit detach. The private
  `--internal-session-owner` contract is source evidence, not a supported
  production command. Both client paths must remain subject to owner-level
  execution and policy controls. Controller exclusion covers generation-bound
  operations. SV/1 also advertises an independent `send` which intentionally
  bypasses the controller. Use generation-bound `submit` for interactive
  portal input and apply explicit policy to any structured assignment path
  that needs independent ingress.
- Treat the native draft as a shared live composer. Keep a portal-side draft
  with explicit reconciliation if the UI promises independent or durable
  unsent text. Keep a pending operation durable before dispatch, and correlate
  managed IDs to native committed effects if restart-safe retry is required.
  The existing portal must preserve an uncertain result when no such proof is
  available. Separate admission, turn completion and successful effects.
- The hard exit was after a fully completed turn and establishes stale-socket
  and committed-history recovery. It does not settle a tool executing during
  owner loss. The checkpoint uses a portal-like process, not the actual Go
  portal service, and verifies the native reader, not the final portal event
  projection. Exact-turn cancellation, policy parity, production unit lifecycle
  and complete group accounting remain implementation work.

Source references: [native bootstrap](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/session_host.c#L150-L198),
[READY and exact resume](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/app.c#L8883-L8926),
[SV/1 control and receipts](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/design/session-view.md#L88-L169),
[ephemeral draft contract](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/design/session-view.md#L241-L259),
[stale socket replacement](https://github.com/snajpa/snajpagent/blob/a7c2d628845d19399bb57a7c02f04aa3ab2ee38c/src/session_host.c#L509-L523).

## Retained evidence and fixture retirement

The temporary user service was retired through `dev-session service stop` on
its exact resource ID after the successful run. Its authoritative state is
`retired` / `stopped`; systemd reported `LoadState=not-found`,
`ActiveState=inactive`, `SubState=dead`, `MainPID=0`. No service from this probe
remains active. Other package fixtures and the development session are open.
The final raw log is `owner-fixture-9eG8V6Tw/r8/run.log`, SHA-256
`422f6b749e2fc1ae15c2527ddc0cca1667f7bd6c9747562f67bbdeba22db9d72`.
The fixture driver SHA-256 is
`b98b0e828eee9a493bd37328e791f4c5345d479fc774a5e059a7dda3800a58fe`.
The fixture kit and its Nix development root are retained for lead acceptance
and an exact-binary follow-up if needed. The disposable build checkout, kit and
root can be retired after acceptance or when superseded by an independently
recorded build. No project edits or commits were made.
