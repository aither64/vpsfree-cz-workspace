# Source contract ledger and custody gaps

Every role is unqualified until its exact source contract closes. The diagram
is the accepted *intended* topology, not a verified process tree or runnable
command. Source may reveal additional native launcher bookkeeping; that must
be accounted for before implementation, not hidden in a simplified diagram.

```mermaid
flowchart TD
  O[Outer collector: owns launcher handle/pidfd/wait]
  B[bubblewrap host launcher/bookkeeping]
  I[bubblewrap built-in private PID1: accepted proposed reaping role]
  T[strace: follows case runner and descendants]
  R[Python case runner: direct product parent/wait owner]
  P[Unchanged product or later inert substitute]
  S[Exit-only shell stub where selected]
  H[Owned loopback server thread: kexec case only]
  O --> B --> I --> T --> R --> P --> S
  R --> H
```

| Role | Passive evidence available | Required unresolved contract |
| --- | --- | --- |
| Outer/inner Python | Exact binary/derivation; installed source hashes and snippets | Actual wait provenance, native wrappers, pidfd acquisition/loss, interrupt/error paths, retained nonterminal owner references |
| bubblewrap launcher/PID1 | Exact binary0555/no setuid/setgid bits; derivation/man text | Actual native parent/wait owners, rootless setup/proc requirements, abnormal exit/reaping/namespace custody; manual statements alone are insufficient |
| strace | Exact binary/derivation and ELF fields | Exact byte format/flags, complete exec/unfinished/resumed/task lineage, wait semantics, tracer loss and detach behavior |
| Shell stubs | Exact noninteractive shell binary, derivation patch chain | Script startup and exit builtin contract after all patches; no executable stub authored yet |
| Product/stub native layers | Retained v2 artifacts and six closed case design | No new product frame exists; direct child waits and trace exits cannot be replaced by tool/runner returns |
| Files/network/server | Accepted fixed-input construction | Exact qualified stdlib/dynamic-data closure, server lifecycle, raw input/output/frame provenance and safe physical inventory |

The copied installed subprocess.py provides a concrete warning about treating
Popen returncode as raw native wait evidence:

- `_internal_poll`, lines2028-2034, catches ECHILD and assigns returncode0
  because the status is unavailable.
- `_try_wait`, lines2040-2051, catches ChildProcessError and returns the expected
  numeric pid with status0; `_wait` can consume that synthesized value.

This does not show that a past check lost wait ownership. It constrains the
future collector's fault contract: a return0 on that path cannot establish a
native successful child exit. The runner's traced wait syscall and outer
launcher's separate native wait evidence must be specified from source. No
monkeypatch, guessed waitid sequence, extra reaper or alternative wait owner is
implemented in this packet.

Every layer must retain OWNERHOLD for an unreaped/unpinned process, missing
actual wait, live unmatched lineage, server/tracer/launcher uncertainty or a
receipt-finalization failure that prevents custody proof. Hold means a readable
nonterminal record and retained Popen/pidfd/namespace/trace/raw ownership, with
lead/watcher escalation. It is not success, a fabricated exit, a timeout-based
failure or permission to dispose of the owner.

Only a later source-qualified bounded TERM/KILL proposal may target the
directly owned inert/product child using its pinned pidfd. It does not authorize
signals to numeric PIDs, groups, tools, PID1, launchers or unknown descendants.
No death-cascade flag, toolkill, procfs fallback, detached tracer, bespoke
guardian or subreaper is added to make these roles fit. If actual tool behavior
cannot satisfy the hold contract, return that incompatibility for disposition.

The passive ELF walk is deliberately a lower bound. Its fourteen unresolved
records include libc/loader inheritance and empty RPATH components, not proof
that fourteen installed libraries are missing. No host default search, loader
execution or storewide scan closes them. Python extension/import and NSS/time/
proxy/trust data remain open until the collector import set/source is fixed.
The16 individual store paths are not an accepted minimal runtime closure.
