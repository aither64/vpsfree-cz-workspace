# Design and verification

All six NixOS runner services use a persistent registration and one job per
process. Preserve the cgroup guard as the first ExecStartPre instruction.
Check the filesystem containing /nix/store next, before runner setup and
before connecting to GitHub. Use privileged pre-start execution like the
guard, with explicitly supplied trusted tools. Never depend on a job hook.
At 60% used or higher run the existing nix-collect-garbage once, synchronously,
and report usage before and after. On measurement or GC failure refuse startup
and retry with backoff. Allow time for large collections. Do not remove
profiles, live roots or unpublished evidence. A single very large job may
still fill the disk. Persistent high usage needs operator attention.

Remove the timer, standalone service, lock, marker, hook wiring and hook
scripts together. Keep the existing --once restart, isolation, cache and
labels. No API, schema, registration or data migration. Each host can run
either generation. Update configs/gh-runner/README.md for operators.

Exercise fake usage below, at and above threshold plus measurement and GC
errors. Inspect the evaluated service and exercise ordering, failure and
handoff in disposable systemd fixtures. Check shell syntax and lint, Nix
formatting and hooks. Review the committed range before longer builds.
Build and compare all six systems. Preserve old generations. Drain one
runner at a time without interrupting jobs, finish or exclude timer GC,
verify quiet before switching and prevent new work during activation.
Inspect the running system, timer absence, logs and pickup. Halt rollout on
failure and return to the previous generation using the same drain. Do not
force a job to exit. Merge only after all hosts have passed.
