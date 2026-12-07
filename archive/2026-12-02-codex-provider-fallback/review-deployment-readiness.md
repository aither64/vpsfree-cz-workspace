# Aitherdev deployed; technical verification passed, UI review pending

The exact configuration `1b8b…` generation `2026-12-03--19-52-25` is active in both live system and system profile at `lg3s…`. User-profile application generation318 selects composed `gg1…` from workspace3e706/runtimeed817. [Deployed graph](deployment-preparation-ed817/rollout/deployed-graph.json) and [rollout receipt](deployment-preparation-ed817/rollout/rollout-receipt.json) bind exact full identities, root executions, private logs, source/input lineage and technical verification. Receipt SHA `0999f0e8f9a930914eda1afbb26080302ba43a70dfbdbf6f8e8f640a6b183831`.

System health and firewall checks passed; portal/router serve the selected application and return healthy responses. Existing session/team settings/provider controls remain readable. Native daemon PID/start/executable/launch marker are unchanged, retained reporting helpers continue through the stable selected profile, original canceled provider UUID is unchanged, and no package update is pending. No reboot, provider switch or paid model request was performed by E. Running kernel6.18.57 is distinct from candidate boot kernel6.18.66. Known confctl nominal-label/comparison/detail-log and earlier partial build-log limits remain explicit.

**Keep reservation held for the user's UI review. Do not merge or release it yet.** Root owns claim a0795010 and authoritative status. Technical deployment is complete; UI rendering/interaction and live-provider interaction are not claimed. Source/inputs/scripts/roots/generations/private evidence are preserved; session remains active/open. Prior preparation and review entries below retain their historical scope.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/)

# Current aitherdev configuration deployment preparation

The accepted ed817 / workspace3e706 / configuration1b8b candidate has completed source, quick, CI, independent review, build, actual artifact and required FULL native acceptance. The concrete current deployment preparation is [the private plan](deployment-preparation-ed817/plan.txt), with [current-versus-candidate evidence](deployment-preparation-ed817/current-vs-candidate.json) and [literal commands](deployment-preparation-ed817/commands.json).

The exact built system generation is `2026-12-03--19-52-25`. Its system and rollback-helper closure are already available on aitherdev, so a redundant copy is omitted. Dry activation, no-reboot switch, user-profile application selection, machine claims, live probes and default integration were not executed or approved by this preparation. Root owns later approval, monitoring, claims and activation. Retain the known confctl label/comparison limitations and original transition/recovery records; future activation needs fresh admission. Detailed live identities remain in ignored, untracked private receipts. Session remains active/open.

Earlier review entries below retain their original scope; their unrun wording is historical and does not replace the current accepted final receipts.

# Deployment-preparation source review

Current completion-fence successor review30da460f: committed DW10714100 /
WSd89ec413 / configurationa1260171, FINAL PASS/NO FINDINGS, including settled
INPUT binding. Retained reviewer0
Sol/xhigh/read-only independently verified the real worker ownership lifetime,
protected completion predicate, unchanged expiry/cut semantics, meaningful fourth
commit and no new migrations. Full native/build acceptance of this successor is
still unrun at review disposition. Root has now released one component BUILD ONLY
batcha0b57ab5, with actual constituent acceptance/full guest still pending. The
older PASS and input hashes below retain their8c81 scope.

Current107 CI provenance is independently verified from retained artifacts:
Check47111041780/attempt1/head107 SUCCESS, ci-source-reuse-10714100.json
SHA2919c368e9c592addb3428a743851802913d1a08c724e3f1c918efa7d257092b;
actualjvy7/wzav/bdwp, doCheck1, unchanged full phase4m53s, 28 derivations/four
sources, 24 Go package passes/two no-test skips, completed Node tail. No query
or check rerun by reviewer. Final graph3939466c/launch66ad2800/heads d9b7d89a/
commandsf95331f2/top5e82ee00/receipt2519015d are bound. Advisory wording correction
closed by reviewer:25PASSrecords includes parent nodes, not25leaf cases.

Patch provenance clarification: frozen/committed `git diff --binary` with
8-character index IDs hashes6e69e4c7 (23932B); reviewer `--full-index --binary`
uses40-character IDs and hashesda339de4 (24060B). Exact blobs/tree already agree;
reviewer independently normalized only the two index lines and found identical
patch bytes; discrepancy CLOSED. No source mutation or rerun requested.

Final disposition: PASS, no remaining Blocking, Important or Advisory findings.
This covers committed source, history, compatibility and input binding. Builds,
native acceptance and activation are separate outcomes.

Reviewer0 performed the review directly on retained thread
`01a23733-d37f-74d2-9243-b19659110cb5`, purpose `review`, read-only,
`gpt-6.1-sol`/`xhigh`, without overrides or nested reviewers. Assignment
`bd042640-ee2b-43f9-832c-89826ed845a1` covered general, architecture/repetition,
scope/proportionality and risk/compatibility. Risk is high because execution,
persisted authority and mixed-generation recovery are involved.

## Reviewed final inputs

| Repository | Base | Final head |
| --- | --- | --- |
| codex-web | `3360e1bc6b8a56f1fcb5b235c4498dde6bad863c` | `e1c19b879fc8e01a6794feebe7b0f6197f6c4dbd` |
| dev-workspace | `68a6b94a20a4f35639b66b49f11ae20ebc959a06` | `8c8112cd3625ed09159250b15a65629d60030027` |
| workspace | `16e8d2d6e53a1dfe0c519e9e92a11a024886615c` | `f9eebf32e0023ae20e5699f0f9eaaa513d423190` |
| configuration | `cd4a33258877b5fca5e92ee40d35dcc005a6dfed` | `5ab2c786dc0595300c0fc68d575f0a484a0ef1db` |

The final packet SHA256 is
`f6cb64509bec913e2578721a028e7dcb6a7d7a9357e30b953c13973cad1b7f5c`;
graph `14effea58abd5ff621b733ddb88b92f6731b0790a6e737791e8e29a2a09cb20e`;
launch `f0ad094a4c1ab8dcacdb2b4a601966c342ab4a7c3a95f283499f0159d55dbb2f`;
heads `6d3ac4660ee22ccc03c74453423be6c8a6c8f6a353711f6d142524b3c8392bc8`.
Recipe `d48d7e0f3e37fd81686845eeebcd59133bed168a641b1cad0e427e831570076f`
is unchanged.

## Findings and closure

The reviewer found one Important queue-ordering error: the combined idle check
already rejected a nonempty queue before the new typed readiness branch could
observe it. This could recreate the worker restart loop without durable feedback.

The narrow correction observes the validated queue first, emits `source_queued`
through the existing strict result, and preserves the exact-operation/digest,
cancellation and absent-evidence CAS. Later combined idle, queue, prompt,
submission, goal, history and intent-recovery checks remain. No queue work is
started, dropped, transferred or replayed by this correction.

Root directly inspected the correction under mandatory-review step 9. The
committed `88ed..8c81` full-index patch SHA256
`3a3f0e50efa833b8830878246d6e6d90f8c308d4c4117bb239acc417f34a66fa`
equals the frozen monitored input. Monitor
`4a45cdef-5dc8-4e07-9705-18710fa56fa5` passed nine focused Go cases; Ruby
170 assertions, syntax, formatting and native-disabled compilation also passed.
The reviewer independently inspected the same correction and closed the finding.

Manual switching is independent of provider-error category and automatic-fallback
enrollment. The explicit cyber, usage, transient, capacity and unknown error
matrix covers the non-worker whole-switch engine and exact worker path. The
initial aggregate timeout remains a failed batch; four serial whole-switch rows
completed without failure, followed by a separate successful unknown whole row
and five worker rows. This is not a separately executed session-selector UI test.

## History, compatibility and documentation

Three logical DW commits remain: core `dd9cccfa`, native fixture `c6447ec2`, and
readiness correction `8c8112cd`. Both earlier feature patches replayed unchanged
onto the fixed baseline. The reviewer independently reconstructed all 1192 tree
entries and checked the ten upstream paths and three overlapping files. One CW
commit, the unchanged workspace policy plus one runtime pin, and one generated
configuration pin remain. No obsolete unmerged approach, fixup stream or redundant
final pin remains. Historical nonancestor refs and reports retain their scopes.

There are no SQL migrations or new persisted formats, capabilities or transitional
paths from this correction/refresh. Original feature-format lineage and forward
recovery remain required. Durable behavior and recovery stay in owning runtime
documentation; individual inputs and results stay in session records. Focused Node
coverage is proportionate to the readiness label; old Chromium results keep their
original scope rather than becoming final-head browser execution.

Current source acceptance is exact Check `47082697214`, attempt 1, workflow
`354263807`, at `8c8112cd`: SUCCESS. The reviewer verified actual source
`ps4r/58a8/jyb1`, `doCheck=1`, all 28 derivation and four source inputs, full
check phase 5m43s, 24 Go package passes/two no-test skips, and the Node tail.

## Execution and activation limits

Final configured application, component, host, fixture, manifest and native outputs
were unbuilt at review disposition. Actual constituent acceptance precedes the
maintained native guest. Member/reverse/automatic native cases and live Blue
entitlement are not established by this source review or CI.

A future authorized activation uses the exact composed candidate's documented
`--from-candidate` entry with ordinary identity, machine claim and preflights.
Fresh request/catalog/snapshot evidence determines whether a pending old operation
can continue. Waiting alone does not prove no snapshot; saved proof retains its
original package/recovery. Package selection alone is not worker liveness proof.
No live recovery, merge, activation, profile or lifecycle authority follows.

All earlier full, correction, predicate, paste, native-provenance and history
reviews and their actual execution limits remain preserved.
