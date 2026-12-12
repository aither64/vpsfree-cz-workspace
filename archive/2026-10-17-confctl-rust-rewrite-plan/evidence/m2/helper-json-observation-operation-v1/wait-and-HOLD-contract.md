# Wait ownership and outcome layers

This is source preparation. No new native wait, constructor or semantic path has
been qualified by this packet.

| Layer | Owner and proof | Unknown or failed path |
| --- | --- | --- |
| Outer CLI transport | Parent retains the launcher's native tool handle; launcher retains one strong CLI Popen and one exact-PID os.waitpid tuple. Cache precedes native receipt I/O; returncode is housekeeping only. | Constructor exception, wait error, mismatch, unretained tuple or receipt uncertainty publishes CLI-OWNER-HOLD.json/stderr and retains the strong handle. No second wait, signal or retry. |
| Utility tool command | Sole fresh utility owns STEP6's native tool handle. That tool status is retained as its own layer, never relabelled a raw nested kernel tuple or semantic verdict. | Utility reports HOLD/read gaps promptly and retains execution custody. No timeout disposal, waiter takeover, extra signal or next command. Parent does not duplicate live polling. |
| Operation wrapper | One strong returned driver Popen in OWNERS. One exact-PID blocking os.waitpid owner; per-handle TERMINALS cache before receipt I/O. Raw owner/spawn identities, requested/returned PID, flags, raw status and decoded native result retained. | EINTR continues the same wait. ECHILD/other error/mismatch/nonterminal or missing cache means unknown nonterminal HOLD. Constructor exception means missing-handle uncertainty, never proven no-spawn. No synthesized0 or new cleanup signal. |
| Driver's semantic children | Unchanged v3 ProbeWait owns each Ruby/libtest direct child. Retain actual raw-wait, pidfd/spawn identity, streams, adapter payload and checked per-side server closure. | Existing source-prescribed direct-child pidfd signals alone remain. Any semantic HOLD/emergency is escalation; no inert expected-HOLD exception or forced-driver completion. |

The operation source uses flag-only INT/TERM handlers. Cancellation is retained;
it does not forward signals or end a held wait. No Popen wait/poll/communicate,
context manager, private helper, wildcard reaper, monkeypatch or numeric/group
kill is introduced. Exactly one consuming terminal tuple is allowed per returned
handle; repeated pending observations in the unchanged driver remain pending.

After the driver terminal tuple, the wrapper reads the seven fixed pairs and
fourteen actual child/server receipts. A native/assertion/receipt failure with
uncertain nested closure retains wrapper HOLD for parent/lead disposition.
It does not infer server or descendant closure merely from driver exit. No
subsequent operation is launched. Missing artifacts remain a bounded gap;
there is no opportunistic build, fallback tool or alternate selector.

CLI native0, wrapper native0, driver native0, Ruby/libtest native outcomes and
adapter success flags describe separate layers. The original may return1 after
a caught parser error while candidate libtest returns0 with success:false. An
observation table retains both without converting either result to helper
native1, parser success or parity.

Limits remain: native signal flags beyond getsignal, actual constructor paths,
kernel-ECHILD, exceptions between kernel reap and cache creation, C1/C2 precise
windows, arbitrary late descendants, all-sink/allocation failure and blocked
host I/O. The accepted inert11 local paths do not remove these limits.
