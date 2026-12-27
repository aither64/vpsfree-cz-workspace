# Installed managed CLI attach pilot

This disposable NixOS test adapts the [passed installed New/history pilot](../snajpagent-new-history-pilot/rebased-d6a82d25-gateway/README.md). It uses fresh guest paths, request IDs, root names and evidence directories. The sealed candidate is portal `975bb86861de40b9965add0655319f3fce901f07`, native `283460013203ca4aa71ea4eaa07c40c139332ae3`, Codex `0.175.0`, and codex-web `662375a61c6dd1618a90571ee9f4a79db5c3aa93`. The portal revision contains the Daybreak baseline, public attach and opt-in marker, provider operation at `3068ad50`, and the reviewed signal correction. The earlier sealed source at `0f8d95ed` is preserved under `checks/parked-0f8d95ed/`.

## Guest checks

| Phase | Evidence required |
| --- | --- |
| Tracked New | The real private acceptance method issues the one-time provision grant. The existing tracking writer publishes ready schema 8. Check the original schema-6 receipt, exact rendered wire hash and `input_received` sequence, ready binding revision 3, request-local GC root, installed unit and native owner. The first page carries two exact, distinct row IDs. |
| Stale and mixed | One launch sees a mismatched schema-8 incarnation. The other sees a legacy authority beside a ready managed binding. The installed public command gives the managed classification refusal and exits 1 in both cases. The fixture restores its own projection and checks unchanged journal, exact host/owner/watermark, request slots and absence of an ordinary Codex runtime. |
| Managed terminal display | Start the selected app's installed `bin/dev-session --workspace managed-attach-pilot attach 2026-12-11-managed-attach-pilot --as-is` from the developer home on a fresh foreground PTY. The installed wrapper reaches `workspace-host` and the Ruby explicit-attach branch. Require the original answer on screen, same-owner SA/5 attached and SV/1 on the original journal frontier. Check the actual Go parent and native FD 3 frontend by executable, argv, process group and mount namespace. |
| Exclusivity and lock custody | Acquire transition and runtime locks independently as exclusive while the first frontend remains attached. A second public command sees native busy, exits 3 and leaves the first owner and frontier in place. The gateway still records only the New POST. |
| Input and detach | Arm the second gateway turn only after those checks. Send one exact harmless line through the first PTY. Require its distinct response on the screen, a later idle journal frontier for the same owner, exactly two Responses POSTs in order and zero refused POSTs. Detach with `/s d`, exit 0, and prove the same full owner is now detached. |
| Cold history through detach | While the original frontend has control, a fresh Web test process reopens the ready receipt and reads the four exact rows on the existing GET route. The driver checks the same attached owner and native frontier before detach. After detach, that Web process reads the same row IDs again. The original New rows keep their IDs and the gateway stays at two POSTs. |
| Reacquire control | After the cold read, run the installed public attach command again on a new PTY. Require display of the retained second answer, attached status and the exact owner birth and SV/1 frontier, the selected Go/native frontend chain and both locks acquirable exclusively. Compare the original binding bytes by hash while attached and after detaching with `/s d`. Keep both accepted Responses POSTs, zero refusals, unchanged token/catalog request counters, the exact host invocation and the existing request slots. |
| Exact owner loss and drain | The original unit invocation refuses a stale stop, drains on the exact reference and leaves no processes in its cgroup. The intact ready projection then causes the public attach command to refuse the stopped invocation. Verify unchanged request slots, native journal, and guest scratch isolation through this refusal. |

The fixture's Web process uses the previously verified direct synthetic gateway configuration and private renderer. The public attach path reads the real host module declaration and checks the actual private registry, selected package profile and lock paths used by that host invocation. The profile is a static link under disposable guest state. Explicit empty redaction applies only to the fixture's known synthetic lead. Busy and the two refusal cases keep the exact owner. Real provider enrollment, production protected history, an unmarked installed application and peer replacement during FD handoff remain separate installed checks. The combined Go ownerlaunch test covers rejection of a substituted connected peer; the guest exercises exact owner loss using the permitted drain.

The gateway requires exactly one standalone user item for the current authorized turn. It validates the native-generated suffix, prior answer and request order, checks exact body framing/model/bearer and emits bounded phase/status counts. The second request and SSE response use distinct identities. The driver exports only hashes, fixed labels, row kind/count, row IDs and retained process/request identity.

## Source checks

- Feed `git show 283460013203ca4aa71ea4eaa07c40c139332ae3:tests/test_provider_https.py` from the native worktree to `python3 -B checks/check_gateway.py`. The check exercises the actual handler through 23 in-memory requests using the pinned native SSE functions. It covers the New/PTY progression, an unarmed terminal POST, exact prior turn, body/model/bearer, suffix and replay refusals. [Gateway log](checks/gateway.log)
- `python3 -B checks/check_pty.py` exercises the PTY driver against a temporary local stub, including exact public argv, raw display/input, lock contention/release, detach and busy status. [PTY log](checks/pty.log)
- `python3 -B checks/check_reattach.py` exercises the added reacquisition probe in isolation. It accepts the exact display, control, lock and detach sequence and refuses reservation-only status, owner replacement, changed binding or an advanced frontier. [Reacquisition check](checks/reattach.log) · [Probe diff](checks/reattach-probe.diff)
- The formatted overlay compiled at exact portal `a6ba0a7c` in the offline repo Nix shell with Go 1.26.6. `go -C portal test -mod=readonly -count=1 -v -run '^TestInstalledPilot(StartupWait|SocketPublication)$' ./internal/web` passed. This checks the existing exact startup wait and publication fence plus overlay compilation. [Go log](checks/overlay.log)
- The successor `975bb868` overlay passed the pinned Go 1.26.6 batch in 5.509s of test time. It covered fixture startup/publication, original ready tracking and input, the retained ready lead, candidate history and the Daybreak hold. A disposable process also passed the Python rendezvous check for the read during attachment and the detach acknowledgement. [Successor Go log](checks/final-overlay.log)
- Python AST parsing, `bash -n run.sh` and `nix-instantiate --parse src/flake.nix` cover the prepared source. [Source manifest](prepared.sha256)

## Sealed inputs and run

The consumer selects the immutable native input through `portal.inputs.snajpagent.follows = "native"` and passes that full revision as `snajpagentTerminalAttachRevision` to the portal factory. This selects the marker proof against the app's final bundled link. The pilot imports the real host module and requires the cached Linux 6.18.49 image from the earlier VM. The old marker evaluation used portal `0f8d95ed`; the new lock changes only the root portal source selection and retains the native, Codex, codex-web and nixpkgs input graph. [Pinned inputs](candidate-pins.json) · [Lock](src/flake.lock) · [Sealed sources](source.sha256)

```bash
bash checks/check-final.sh review-975bb868
```

The batch compiles the overlay in the pinned offline Nix shell and runs the affected Go tests. The initial corrected dry run `bash run.sh preflight final-975bb868` verified the locked graph, toolchain identities, cached kernel and projected outputs. The reacquisition change is confined to the guest Python probe. The locked graph, app, Go test output and toolchain projections match the previous seal. The current VM projection is `/nix/store/2204x5n1p6sybxx37m75xzl66fbl50am-vm-test-run-snajpagent-installed-managed-attach-pilot.drv`. The existing Go checks apply to its identical test output. [Previous seal](checks/previous-seal-9d3c12c8/source.sha256) · [Final input graph](preflight-reacquire-final-975bb868/input-graph.json) · [Final derivations and outputs](preflight-reacquire-final-975bb868/derivations.txt)

Implementer5's marked application projection on `0f8d95ed` was `/nix/store/bjajyy2yy301p51w49zr14rgl7l02vis-dev-workspace-0.2.0.drv`. The successor is `/nix/store/j4wddmvi3821ln08r4r2ci0f6cl11zcj-dev-workspace-0.2.0.drv`. The new portal source contains the provider operation and signal correction. The factory and native/Codex inputs are identical, and the new app derivation still includes the final-link FD test and marker issuance. The overlay has its own output. [App projection](checks/final-app-projection.json)

The final cache-aware dry run projected 77 local derivations and 28 substitutions, 54.3 MiB downloaded and 334.8 MiB unpacked. It passed the cached-kernel fence. The earlier installed test script took about 100 seconds after its runtime was built. Budget several minutes for the native/app/overlay builds and guest. [Final dry run](preflight-reacquire-final-975bb868/dry-run.log) · [Earlier installed timing](../snajpagent-new-history-pilot/rebased-d6a82d25-gateway/README.md)

An installed attempt requires accepted review and lead scheduling. From this directory the command for its registered monitor is:

```bash
bash run.sh run approved-reattach1
```

The runner checks the source manifest and repeats the kernel fence before the rooted build and VM. Its phase label gives the attempt separate roots and logs. Preserve each attempt's evidence for review and recovery.

[Driver](src/probe.py) · [PTY assertions](src/managed_pty.py) · [Web overlay](src/snajpagent_new_installed_test.go) · [Flake](src/flake.nix) · [Runner](run.sh)
