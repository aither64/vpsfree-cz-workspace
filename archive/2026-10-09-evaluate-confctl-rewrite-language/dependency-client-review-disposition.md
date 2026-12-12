# Generated client review disposition

Original independent final review COMPLETE at client
6c3b341d4dad728c65ca0bc3eaa87d1152e40f1c/tree
9ce4dfd7601449b500459443fa1e5d0260e9b434, sole parent1d9240.
Reviewer0 gpt-6-astra/xhigh/read_only, native turn
01a14389-574e-7e41-8603-80e994054d1e; session/current/env/live/native access
reverified, no overrides, delegation, writes or studied execution. All FOUR
lanes, overall High due to public/auth/protocol/compatibility contract.

Findings: no Blocking; Important C-F2 and C-F1; Advisory C-A1 and C-A2.
The full original report is retained in the reviewer's session conversation;
this record preserves the actionable findings and lead dispositions. No final
NO FINDINGS or client acceptance is inferred.

| Finding | Concrete issue | Lead disposition |
| --- | --- | --- |
| Important C-F2, Risk/General | Existing direct-struct/all-fields Vps.Replace requests now send new PreserveBackups/PreserveBackupHistory=false instead of omitting fields for captured true defaults. Network.Update likewise sends new Enabled=false. Source compilation alone does not detect this behavioral hazard. | Preserve existing selection behavior; owning README now explicitly warns about backup flags and Enabled, directs selected-setter or deliberate flag migration, and requires auditing other added write flags. No live effect or generator default framework. Direct requested documentation fix, step9 inspection; final owning commit still pending. |
| Important C-F1, General/Architecture | Four new write actions omit required Custom body fields; CallRaw only affects response. Same generator gap affects three older schema inputs. | Fix at generator owner with bounded RawMessage body-input API. Architect brief accepted; imp2 exact4-path capability committed b9bccbe47c9df901c3146a153926e14cc8f6ee07 after published3883. Static quicks/normal hooks passed; new public contract needs fresh affected review/runtime, then actual regeneration/final client review. No hand generated edit or interpreter. OPEN until completed. |
| Advisory C-A1, Architecture/General | uintptr language lookup does not keep ValidationError live until sync.Map.Load returns; finalizer can remove configured locale early. | Accept exact reviewer remedy runtime.KeepAlive(e) immediately after Load in generator types template, preserving layout/sidecar. Released only that path to imp2 after b9bccbe. Root verified exact requested line and static checks, then ordinarily committed159631d3ce7f6804222754a3c27510d360c7bd18 (hooks0/3.421s). Direct step9 closure of generator correction, no confirmation-only rerun; generated client correction awaits regeneration. |
| Advisory C-A2, General/docs | Each-call-sends-one-request claim exceeds one configured http.Client.Do dispatch: redirects/transport can send more. | README now states one dispatch, no generator retry loop, explicit configured client control for strict redirect/replay requirements. Direct requested prose correction, step9; final owning commit pending. |

Original report independently bound all687 tracked rows and682 emitted hashes,
complete612-path2852720B diff/SHA5eb9f490d7a6879570a203b121c98c314b5e1a67b19900c19de6bd2e200930d1,
exact approved LICENSE and actual consumer pins. Four lanes otherwise found
coherent shared request/body ownership and provider-derived code. Original
history: one coherent final regeneration, no obsolete/fixup/transitional code,
no repeated streams to consolidate, NO MIGRATIONS. Those conclusions stay bound
to6c; final amended client needs exact delta/history reconciliation.

Client quicks establish actual Go1.26.8/GCC15.3 offline compilation (no tests),
vet/format/whitespace on exact generated source. Generator10-example success and
hosted Ruby3.2/3.3/3.4 RSpec/i18n/RuboCop at3883 remain provider evidence. Go1.16
native compiler, live API/auth, exhaustive external consumers, actual-public
module and confctl runtime/adoption are not established. Terraform29b47 pins
client1d9240 and vpsf-status5f6db pins45a517; those pins remain unchanged.

Client6c remains unpublished and generated files frozen while source owner
remediations are reviewed. Root owns final regeneration/prose fold, same reviewer
for affected contract changes, publication/public module resolution and consumer
acceptance. No default merge, tag/version release or production operation.
