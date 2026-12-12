# Post-merge CI result

- **Result:** Failed (run exit status 1).
- **Tested revision:** `5c799c1783db2904300d2596de23deda96e5d7ef`.
- **Run:** `aither64/dev-workspace` Actions run `39168262873` (`Check`, push), terminal at 2026-10-18 21:54:22 UTC; elapsed 22m16s from run start.
- **Jobs:** `fast` passed (7m4s); `archive` passed (8m45s); `host` failed (22m13s).
- **Bounded failure excerpt:** `Activation, renewal, rollback and user-service boot tests` reported `foreign cgroup processes block the real worker until removed` failed because `action timed out after 900.25 seconds (timeout=900)`. Output also showed repeated `AssertionError` while checking provider state and `{"kind":"fixture-provider-metadata","state":"unavailable-or-invalid"}`. No diagnosis performed.
- **Artifacts:** [watch output](http-postmerge-ci-watch.log), [final run and job JSON](http-postmerge-ci-runtime-final.json).
- **Still running:** None. The assigned watcher exited after the run became terminal; no retry or cancellation was performed.
