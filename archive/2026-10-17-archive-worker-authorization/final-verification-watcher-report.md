**Result: incomplete.** All three parent-owned operations still lack their unique exit markers, so no result or exit code is proven.

- Runtime `b3b932982c570b97e350ad8e7f43829debb57cbe`, parent exec `38317`: exit marker missing. The archive VM log advanced to VM time 241.213s; latest excerpt shows a portal restart and a nix-daemon connection, with no failure or kernel-build evidence. See [archive-vm-6.log](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-17-archive-worker-authorization/archive-vm-6.log).
- Consumer checks selected by workspace `5b61c017` and configuration `f4db25aa`, parent exec `39886`: exit marker missing. Driver log is empty. Workspace checks report 111 runs, 1226 assertions, 0 failures, 0 errors, 4 skips; application and system build artifacts exist. These do not prove the parent command’s exit status.
- CI watch for `aither64/dev-workspace`, run `39063367875`, parent exec `93612`: exit marker missing. Latest bounded log excerpt still shows the archive job’s packaged archive/recovery/revival step in progress.

I reported the missing markers to the parent and continued observing. The parent acknowledged the escalation; observation is retained.