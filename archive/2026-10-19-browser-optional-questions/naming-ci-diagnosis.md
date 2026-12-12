# Initial naming CI failure diagnosis

Runtime4df1052 / run39410404297: fast and archive jobs passed; creation failed.
Logs fetched before any rerun: naming-runtime-ci-detail.json and
naming-runtime-ci-failed.log. Failed job118586480605.

The real creation VM completed inherited primary automatic naming. Its later
explicit alternate naming failed at thread/start on both attempts in52/61ms,
with utility_error/server instead of reaching the fixture's expected bad-output
and retry response. Its global config defines primary only; alternate is supplied
only by the host provider catalog. Ordinary native processes import all catalog
providers via workspace-host provider native-args; the naming child omitted that
read-only export, so the explicitly selected alternate ID was unknown to it.

The repair imports the same native argument projection at naming-child startup,
then applies the fixed catalog override. It changes no global file or provider
account selection. The VM retains the primary-only global fixture and now checks
actual Luna route evidence for inherited primary and alternate initial/retry.
No blind rerun of the original failed source. New sourcec47e7b5 has its own
run39412930820 and affected final review before additional local long checks.

## Refined source's assertion failure

Runtimec47e7b5 / run39412930820: fast/archive and local runtime package passed.
Automatic naming returned model/ok in225ms and the created session's normal
proofs passed. The new naming_proof then parsed a large live requests.jsonl
transported through the guest console and raised JSONDecodeError at column53232.
The evidence does not distinguish a partial final record from console truncation.
The narrow correction filters complete JSONL records inside the guest and returns
only compact route IDs, preserving exact route/count expectations. Exact extracted
function checked with100KiB records and incomplete tail, passed.
Original logs: naming-refined-ci-{detail.json,failed.log}.
Final source d68f88a has new run39415027233; no blind rerun was used.
