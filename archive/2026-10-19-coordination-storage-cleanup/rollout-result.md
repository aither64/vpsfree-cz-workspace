# Accepted cleanup rollout

User direction "aha, ok. deploy and merge" authorized all three master targets,
the matching no-reboot aitherdev system/application rollout and initialization
of this initiative's empty runtime. No scope was added.

Native run fc106326-494a-4395-a530-72c9f547fbc7 finished at
2026-10-19T12:02:36Z. All three merge jobs and both activation jobs succeeded:

| Repository | Exact integrated feature head |
| --- | --- |
| dev-workspace | 7ceb6b943c7fa6e6db2b42b1fc2d9732c6413e03 |
| workspace | 30c7945873caafb160513f515d28a0c63c230eed |
| vpsfree-cz-configuration | 3195c4451dea8ffaff17d2974a5eca67d5d829a0 |

The workspace head was mechanically refreshed over concurrent tracking commits
with the installed semantic pin recipe. It retains the independently reviewed
runtime and unrelated inputs. The original review and exact verification remain
frozen; native admission built and checked the exact composed final package.
The exact workspace comparison was captured using final native base 392ae7c5.

Selected application:
`/nix/store/wws2shj3vc7j8sv7ay9z59i39bgjfj5v-dev-workspace-0.2.0`.
Both live and profile system identities:
`/nix/store/hah4s65d0m9l29y7xi05nixlnj3841c9-nixos-system-aitherdev-26.05.20261018.8ce7336`.
These match the original applied receipts. Router, portal, coordinator and App
Server services are active. HTTPS verifies with the public workspace CA and
returns the expected unauthenticated 401. Native session identity, retained lead
and stable URL survived the rollout.

The automatic collector removed 19 worktrees, 143 root links and 48 old profile
generations. Integration scratch fell from 37.3 to 5.0 GiB. Profile history fell
from 63 to 16 generations: selection/predecessor and generations required by
live work remain. Ordinary daemon Nix GC reports another 12.7 GiB and 81 paths
reclaimed. Final free space is 109.2 GiB, up 40.5 GiB from the initial baseline;
concurrent work and rollout allocations contribute to this net filesystem delta.

The final native preview has actions=[] and retry=false. Unknown/unfinished
integrations, live/preparation references and adoption grace survive. The
selected coordinator requests collection after ledger changes and every 300
seconds. No branches, session, legacy VM images or other-session evidence were
manually removed. Ordinary Nix GC handled store paths.

Foreground supervision resumed the same original run after exact driver-lock
contention and the expected package-generation fence. Neither required a new
job or activation replay. An initial sudo GC wrapper refused before doing any
GC; the successful invocation used the normal user daemon while holding the
existing cleanup lock through a read-only descriptor. Original failed attempts
and raw observer reports remain evidence. Parent acceptance reconciles those
reports with authoritative native receipts and actual process exits.

Finish request d20c5bb6-e9e3-4b2b-a5ed-1fb50d47afd8 successfully released reservation
a45ac159-f074-4206-b52c-db1ba8e6a043 at revision 5. It freshly proved all current
owned feature heads, deployed codex-web/extension inputs and unchanged live
identities. No pending operation, deployment, review or recovery remains. The
initiative is complete; the session and feature branches remain available.

Evidence: live-acceptance.json, native-status-after-release.json,
finish-result.json, automatic-collector-journal-full.txt,
collector-final-preview.log, nix-store-gc-2.log and storage-after-store-gc.json.

Portal: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-19-coordination-storage-cleanup/
