# Final host VM correction accepted

Final runtime test head `8385699aabcc2cfc74b585ca653a4658ff3eef75` is clean,
published and directly descends from freshly fetched master `5c799c1`. The complete
unmerged range is one focused commit in two test files. Independent final review
and applicable follow-ups found no issues; migration and repeated-stream inventories
are empty. Original merged application history is preserved.

The exact rooted session-recovery-boot VM passed, exit 0, total 926.054 seconds;
the VM script finished in 585.13 seconds and its final scoped subtest in 176.50
seconds. All retained legacy blocker, failed-start compensation and reboot cases
passed. The new public scoped request changed selection, retained the daemon PID,
kept the foreign process alive and left services healthy. Native VM cleanup and
QEMU termination are logged. The driver closure remains retained for final cleanup.
Exact derivation: `/nix/store/5sqzn5zybnsrqa4jxmbz287grlxlbg0y-vm-test-run-dev-workspace-session-recovery-boot.drv`.

The Python AssertionError lines noted by the utility are expected unsuccessful
shell polling attempts inside wait_until_succeeds. The same predicates later
succeeded; the driver ran through every subtest and returned 0. These are not
ignored test failures. Native VM assertions and all final outcomes were inspected.

Exact feature CI `39175452062` passed fast/archive on the same final head; host
is correctly skipped on feature branches. Its raw final run/job JSON is retained.
This source's local full host VM supplies the pre-merge host proof. Later master
CI will be collected separately. Earlier failed/incomplete runs remain evidence,
with their actual diagnoses and no blind reruns accepted.

Only disposable fixtures and their fast prerequisite regression changed. Application
code, native Codex, provider state/contracts and deployed workspace/configuration
pins are unchanged. The original creation correction remains deployed and verified;
all four application heads were already merged and aitherdev was normally released.
No additional activation or machine reservation is needed for this test correction.
The user's same runtime/master integration direction covers its normal merge-only
follow-up after these checks. No archive/delete or rewriting of merged history is authorized.

Evidence: http-host-vm-stable-review-result.md and the prior retained review reports;
http-host-vm-stable-exact-result.md/.log/.exit/-command-result.json;
http-host-vm-stable-feature-ci-final.json; original http-deployment-acceptance.md.
