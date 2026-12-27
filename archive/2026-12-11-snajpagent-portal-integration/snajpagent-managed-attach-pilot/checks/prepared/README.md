# Installed managed CLI attach pilot

This disposable NixOS test adapts the [passed installed New/history pilot](../snajpagent-new-history-pilot/rebased-d6a82d25-gateway/README.md). It uses fresh guest paths, request IDs, root names and evidence directories. The current source-preparation base is portal `a6ba0a7c0cae081357b71cf0e6e8df0e73b64dea`, which includes dispatcher `7fd62593`, public Ruby entry `db5eb288` and the opt-in attach capability producer. The proposed native input is `283460013203ca4aa71ea4eaa07c40c139332ae3`.

## Guest checks

| Phase | Evidence required |
| --- | --- |
| Tracked New | The real private acceptance method issues the one-time provision grant. The existing tracking writer publishes ready schema 8. Check the original schema-6 receipt, exact rendered wire hash and `input_received` sequence, ready binding revision 3, request-local GC root, installed unit and native owner. The first page carries two exact, distinct row IDs. |
| Stale and mixed | One launch sees a mismatched schema-8 incarnation. The other sees a legacy authority beside a ready managed binding. The installed public command gives the managed classification refusal and exits 1 in both cases. The fixture restores its own projection and checks unchanged journal, exact host/owner/watermark, request slots and absence of an ordinary Codex runtime. |
| Managed terminal display | Start the selected app's installed `bin/dev-session --workspace managed-attach-pilot attach 2026-12-11-managed-attach-pilot --as-is` from the developer home on a fresh foreground PTY. The installed wrapper reaches `workspace-host` and the Ruby explicit-attach branch. Require the original answer on screen, same-owner SA/5 attached and SV/1 on the original journal frontier. Check the actual Go parent and native FD 3 frontend by executable, argv, process group and mount namespace. |
| Exclusivity and lock custody | Acquire transition and runtime locks independently as exclusive while the first frontend remains attached. A second public command sees native busy, exits 3 and leaves the first owner and frontier in place. The gateway still records only the New POST. |
| Input and detach | Arm the second gateway turn only after those checks. Send one exact harmless line through the first PTY. Require its distinct response on the screen, a later idle journal frontier for the same owner, exactly two Responses POSTs in order and zero refused POSTs. Detach with `/s d`, exit 0, and prove the same full owner is now detached. |
| Cold history and exact drain | A fresh Web test process reopens the exact ready receipt without rendering or reissuing. Its existing GET history route returns the two original row IDs and two new distinct terminal-turn row IDs with the expected contents. The same unit invocation refuses a stale stop, drains on the exact reference, leaves the cgroup empty and preserves the native journal and guest scratch isolation. |

The fixture's Web process uses the previously verified direct synthetic gateway configuration and private renderer. The public attach path reads the real host module declaration and checks the actual private registry, selected package profile and lock paths used by that host invocation. The profile is a static link under disposable guest state. Explicit empty redaction applies only to the fixture's known synthetic lead. Busy and the two refusal cases keep the exact owner. Real provider enrollment, production protected history, an unmarked installed application and owner replacement during FD handoff remain separate checks.

The gateway requires exactly one standalone user item for the current authorized turn. It validates the native-generated suffix, prior answer and request order, checks exact body framing/model/bearer and emits bounded phase/status counts. The second request and SSE response use distinct identities. The driver exports only hashes, fixed labels, row kind/count, row IDs and retained process/request identity.

## Source checks

- Feed `git show 283460013203ca4aa71ea4eaa07c40c139332ae3:tests/test_provider_https.py` from the native worktree to `python3 -B checks/check_gateway.py`. The check exercises the actual handler through 23 in-memory requests using the pinned native SSE functions. It covers the New/PTY progression, an unarmed terminal POST, exact prior turn, body/model/bearer, suffix and replay refusals. [Gateway log](checks/gateway.log)
- `python3 -B checks/check_pty.py` exercises the PTY driver against a temporary local stub, including exact public argv, raw display/input, lock contention/release, detach and busy status. [PTY log](checks/pty.log)
- The formatted overlay compiled at exact portal `a6ba0a7c` in the offline repo Nix shell with Go 1.26.6. `go -C portal test -mod=readonly -count=1 -v -run '^TestInstalledPilot(StartupWait|SocketPublication)$' ./internal/web` passed. This checks the existing exact startup wait and publication fence plus overlay compilation. [Go log](checks/overlay.log)
- Python AST parsing, `bash -n run.sh` and `nix-instantiate --parse src/flake.nix` cover the prepared source. [Source manifest](prepared.sha256)

## Final pins and run

Before a guest attempt, use the lead-selected combined portal commit with Daybreak defaults, the installed marker producer and public dispatcher. Keep native `283460013203ca4aa71ea4eaa07c40c139332ae3` unless the lead selects another reviewed compatible revision. The factory verifies the approved native revision and the final link before writing the immutable marker. The pilot imports the real host module and uses the same cached Linux 6.18.49 kernel expected by the previous VM.

After selecting the immutable pair, set `src/flake.nix` to the final published portal input, resolve `src/flake.lock` and record `candidate-pins.json` with `portal`, `native`, `native_nar`, `nixpkgs`, `codex_web`, `native_nixpkgs`, `kernel`, `pi_sdk_context` and `native_output`. Refresh `source.sha256` from `src/` over the five source files, `flake.lock`, `../run.sh` and `../candidate-pins.json`. Recompile the same-package Go overlay against that pin and verify any changed native context suffix against the pinned source. Changes to package or kernel inputs require a new checked graph.

```bash
(cd src && sha256sum ../run.sh ../candidate-pins.json flake.nix flake.lock \
  probe.py host_probe.py managed_pty.py snajpagent_new_installed_test.go > ../source.sha256)
```

`bash run.sh preflight fresh-label` binds the locked graph, requires the cached kernel image, rejects a projected Linux kernel build and records the three derivation/output pairs. It evaluates offline with local and remote build slots disabled. Once the source and final preflight have been accepted and the lead authorizes the installed check, `bash run.sh run fresh-label` repeats that fence and performs the rooted build and VM test. Use the registered monitor and report exact terminal status and guest cleanup evidence. A cold run can take several minutes beyond the bounded guest procedure. Preserve an attempt's logs and roots until the lead disposes of that exact attempt.

[Driver](src/probe.py) · [PTY assertions](src/managed_pty.py) · [Web overlay](src/snajpagent_new_installed_test.go) · [Flake template](src/flake.nix) · [Runner](run.sh)
