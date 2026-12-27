# Managed attach pilot diagnostics

This copy retains portal `975bb86861de40b9965add0655319f3fce901f07`, native `283460013203ca4aa71ea4eaa07c40c139332ae3`, Codex 0.175.0, codex-web `662375a61c6dd1618a90571ee9f4a79db5c3aa93` and the complete original input lock. It adds diagnostics to the disposable fixture after the first installed primary attach closed before the display assertion. The original source and attempts remain under the [original pilot](../snajpagent-managed-attach-pilot/README.md).

## Observed failure

Operation `549af1d7-d312-4473-b39e-5fbcb0d19fe0` exited 1 after about 450 seconds. New returned HTTP 200 with one user and one assistant row. The loopback server saw one Responses POST and one token-count request, no catalog requests and no refusals. The first `primary.expect(ANSWER)` hit PTY closure. The two outside sudo Inspect calls after New match the two explicit fixture Inspect calls before that assertion. The final unit read still showed the original supervisor running. The attach exit status and PTY error category are unavailable from this attempt. QEMU cleanup completed. [Failed attempt log](../snajpagent-managed-attach-pilot/run-approved-reattach2/vm.log)

The candidate and Web roots from `approved-reattach2` resolve to the outputs in the attempt's derivation record. The VM out-link is absent. The realized app's `bin/snajpagent` resolves to the exact pinned native output. Its root-owned 0444 `snajpagent-terminal-attach.json` contains schema 1 and terminal FD contract 1, SHA-256 `8f97f33a919ae12704afd7b9efb98022de0bcbd3475baa61047e074e11a2d3ae`. [Failed attempt derivations](../snajpagent-managed-attach-pilot/run-approved-reattach2/derivations.txt)

## Diagnostic changes

On a failed PTY expectation the fixture reports the child exit code or signal when available, a fixed reason and allowlisted screen category, and observed wrapper, Ruby, selected Go entry and exact native FD 3 milestones. A false sampling flag means the process was unobserved. It can miss a short-lived process. The original-owner STATUS after failure reports attached, detached or unverified from an independent same-peer check. It conveys no proof about the failed terminal connection. The fixture discards the raw viewport and private output. [PTY driver](src/managed_pty.py) · [Failure report](src/probe.py)

The acceptance path still requires the retained answer on the primary terminal, the original owner and binding, both locks available during attachment, refusal of a competing controller, real CLI input and a second provider response, cold history during control and after detach, reacquisition without new work, and stale, mixed and drained target refusal. Provider and redaction remain synthetic. The ordinary guest lifecycle and host/Web assertions are those of the original pilot.

## Focused evidence

The exact bundled native binary sent SA/5 RESERVE over a disposable inherited stream with the sealed locale environment and with the marker check's explicit locale archive. In a separate no-provider scratch process it then displayed and detached twice through FD 3 from the same real owner. The first draft of that local harness did not explicitly clear close-on-exec when the connected socket was already FD 3. The final harness sets it explicitly, matching Go ExtraFiles. These local runs exercise the native rendezvous. The installed Ruby and Go admission, guest unit, real response viewport and history are covered by the separate guest fixture. [Native locale probe](checks/locale_probe.log) · [Native same-owner probe](checks/real_owner.log)

The copied stub checks passed for recognized fixed errors, suppressed private text, normal and signaled exits, input, detach, real lock attempts and same-owner reacquisition rejection cases. [Early exit](checks/check_early_exit.log) · [PTY](checks/check_pty.log) · [Reattach](checks/check_reattach.log)

## Prepared command

Run from this directory after lead scheduling and applicable review.

```bash
bash run.sh run approved-attachdiag1
```

The runner repeats the already-cached kernel fence, verifies the app link and marker, and uses the new root prefix `gcroots/managed-attach-975bb868-28346001-approved-attachdiag1-` with suffixes `candidate`, `web` and `vm`. It writes evidence under `run-approved-attachdiag1/`. The diagnostic seal is [source.sha256](source.sha256).

The offline projection verified all eight sealed files and the same locked input graph, including both native and portal nixpkgs pins. Candidate and Web derivations and outputs match the previously realized outputs. The changed fixture projects VM `npcs1ay6xkshaxjpk4i0nwk8b6rpwvbi`, output `qmd70z4hbd9xwgyphnfdad6v0fixqk7k`. The cache-aware dry run projected 63 local derivations and 19 substitutions, 53.0 MiB downloaded and 108.4 MiB unpacked. The cached 6.18.49 image is present and the plan contains no kernel build. Budget roughly four to six minutes for the command, based on the 142-second offline preflight, remaining VM-side preparation and the previous guest's roughly 105 seconds through failure. Successful execution continues through both detach cycles and exact drain. [Locked graph](preflight-exact-diag1/input-graph.json) · [Derivations](preflight-exact-diag1/derivations.txt) · [Cache-aware plan](checks/cache-aware-plan.log)
