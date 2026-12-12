# Ownership proposal and unresolved outer waits

Proposed layers, not a launched chain:

    implementer0 (retained outer Popen + sole raw wait: SOURCE NOT SUPPLIED)
      -> fresh Luna/low native utility CLI
        -> utility's actual exec_command session (nontransferable tool handle)
          -> pinned Python -I -B compiler-runner.py
            -> exactly one current rustc/Cargo direct Popen (implemented source)
              -> compiler/build-script/libtest descendants (owned by their tools)

Only the final direct-command Popen/raw wait is authored here. Exact outer CLI
and batch/tool wait source, owner identities, shell/exec boundaries and terminal
provenance are prelaunch gaps; desired arrows do not establish those facts.
No new outer framework is silently added. One direct Cargo raw wait does not
prove all compiler/test descendants reaped or threads/sinks drained. These are
the normal finite local compiler/unit checks, not universal containment.

Returned Popen handles stay strongly referenced before identity/pidfd work.
The runner is sole exact-PID os.waitpid(WNOHANG) owner; (0,0) means pending.
The first terminal tuple is cached before decode/receipt I/O; public returncode
is housekeeping afterward. No wait/poll/communicate/context/private Popen path,
wildcard reaper, competing waiter, signal or retry is authored. Constructor
exceptions with no returned object remain unknown; the CPython startup path may
already have spawned or consumed status. ECHILD without cache is not success.

Permanent HOLD retains strong handles, pidfds, raw terminal cache and context.
It attempts the existing bounded operation/stage markers and independent stderr
in unchanged order before full emergency details, retaining the original failure
and every attempted path/fd/count/error/outcome in owned memory. Short stderr
writes are partial/failed publication, not complete. Available outcomes enter
the emergency snapshot; its own final outcome/failure stays in memory without
rewrite. Then HOLD sleeps without advancing or waiting again. Publication
failure does not fall through to teardown. Open/closed streams are retained as
actually available; retained memory is not an owner-survival proof. This source cannot promise survival against
default/inherited termination, asynchronous exceptions in the syscall/cache or
final-return windows, process death, sink failure or descendant behavior.
No new handlers or flag-only signal policy are installed by this proposal.
The inherited/default signal and final async limits need explicit disposition.

Watcher custody is its actual live tool session and active observation, not a
transferred native child handle. A string handle surviving a dead utility is
UNKNOWN custody. The parent must not take over a raw waiter, replay/relaunch,
signal or clean up. No automatic parent fallback authority is proposed here.
Before launch, lead must disposition early utility exit with existing independently
readable receipts and exact no-new-waiter/escalation behavior. Lack of that
disposition blocks execution; the old codec fallback cannot be presumed reusable.

Runtime authority must be separate actual current controls, never this source
proposal or historical compiler JSON/inert/codec wording. The proposed operation
controls are authorization-current.txt, execution-release.json,
application-receipt.json and launch-binding.json at the fixed future root.
No control has been created. Their exact accepted schemas/source/closure and
the actual full startup/wait chain need later readback. The inner runner checks
plan/application/launch-binding hashes but cannot establish its outer owner.
