# Selection approval: 36 CVEs and four source prerequisites

## User authority and interpretation

Conversation references (this session, after the B2 coverage-documentation handoff):

1. User: "okay, selection approved, proceed". Lead stated it would use the recommended BASE-33; optional SCTP was left outside scope. The user did not explicitly name ALL-PROPOSED-36. This is the lead’s contextual interpretation, not a claim that the user typed BASE-33.
2. User challenged omission of CVE-2026-99288, then said: "well it's one of the more known vulns, so I'd like that one to be fixed... I dislike that the process has not included it by default". The referenced issue is the immediately preceding CVE-2026-99288 discussion.
3. User: "or it isn't safe to livepatch?". This requests a safety answer; it is not a waiver of compatibility, transition safety or qualification.
4. User answered **"Approve the required prerequisite"** to the exact question adding CVE-2026-99270, stable `f7fba81b00699360f96ed7d9a47b8c801e74c6f9`, before the requested 99288. Conversation reference: `request_user_input_async`, call `call_884550e418ac4bb5872a788284feb751`, item 0. The question explicitly proposed `.2` BASE-33, `.3` lifetime cleanup and `.4` lookup guards, authorized preparation/qualification, and kept rollout separate.

5. On 2026-11-19, after the lead restated the exact 99249/4b and non-CVE4a52 prerequisites for 99244, the user answered **"yep, add the prerequisites"**. This approves `4b47107f1a80c809c80093e872bcaccdbae13db4` and `4a52a339587ed193e1d956c9d609283ae3f7a377` before the already selected `30b274508c743f243c82904954c4e416d7143d4c`.
6. The user immediately clarified: **"you're going to add existing kernel patches, right? not invent something new"**. Security fix logic must come from the existing upstream/stable patches. Necessary backport or kpatch adaptation must retain that logic and record exact differences; an unproven semantic narrowing or newly designed replacement fix is not authorized. The proposed two-function localization is an adaptation rather than verbatim application and still needs source-faithfulness and safety proof.

Requested engineering scope: **BASE-33 plus CVE-2026-99249, CVE-2026-99270 and CVE-2026-99288 (36 CVEs)**, with the three BPF source prerequisites from r1 and the signal-guard prerequisite `4a52a339587ed193e1d956c9d609283ae3f7a377`. Proposed kernel is still exact downstream Linux `1dfea587406b7dd79973831d1677fb2418e5e9aa` at vpsAdminOS source baseline `52eb4de029f385c3e2d1b614d9b6ff32bbfb29bf`. Existing predecessor `6.12.113.1` remains required.

Original proposal r1 SHA-256: `a30d8fdc4583495a9e0eb9c8ceaf666cb9c7d40dc02a8528fc774b6f2272e32a`. It is preserved byte-identically in candidates-r1.md. The original native-update/closure-only judgments for 99288/99270 are superseded by the focused addendum and r2, while historical fragments remain unchanged.

## Safety and newly discovered scope dependency

No payload authoring had begun when the user challenged the omission. Breadth/hotness alone did not demonstrate unsafety. Implementer4 completed exact target refcount/source diagnosis; architect0 settled the mixed old/new KLP, reversal and supported additive design in design.md.

**CVE-2026-99270**, stable `f7fba81b00699360f96ed7d9a47b8c801e74c6f9`, supplies a timer-stop semantic that 99288’s refcount cleanup assumes. Complete source order is f7 then d691. The focused conclusion is include/conditional: no layout/object migration is needed, but a one-phase transition is not source-proven safe because new lookup references can meet old direct-free cleanup. Existing additive mechanics can first converge five lifetime functions in `.3`, then converge the two lookup guards in `.4`; reversal removes `.4` before `.3`. Only `.4` can first claim complete99288 correction. Producer closure and normal-operation qualification remain required.

99270 was originally conditional and outside BASE-33. The exact added-source question is now answered affirmatively as recorded above. Both request-socket tiers may be prepared under the accepted sufficient implementation brief, including bounded source splitting/adaptation of f7 and d691 to enforce the ordered transition. This is source-selection authority, not proof of emitted closure or runtime safety. No additional corrective source or semantic prerequisite is implied. That request-socket approval covered 35 CVEs plus three BPF prerequisites at the time. The subsequent 99244 prerequisite approval raises the current scope to 36 CVEs plus four non-CVE prerequisites: 40 original source objects. Physical split payload, fix-descriptor and oracle counts remain implementation evidence.

Accepted focused addendum: cve-2026-99288-feasibility.md, final bibliography-only durability hash `10acc73acde680556fe8d35ee7e6b99d4fdb498a89533e2a6f80ccdf42615fca`; original accepted source-assessment hash `becf284c248896b5e485c5f28d40e87d3048198132e665af7aa6933872c82d67` is retained in that file. No source/transition conclusion changed in the durability edit.

The optional SCTP trio (CVE-2026-53224/72398/74752) remains outside scope. No integration into vpsadminos/staging, native-kernel version upgrade, deployment, advisory writes/publication, email or session lifecycle action is approved. Ordinary scoped adaptation, module/reference-output build, review, qualification and addressed-issue documentation are authorized only after a sufficient implementation brief and necessary selected prerequisite scope.

## Exact requested fix objects

| CVE | Stable corrective commit | First stable release | Scope |
| --- | --- | --- | --- |
| CVE-2026-43009 | `7c72e5f3741d1c5cc53439137162f0e09254e6e9` | 6.12.114 | BASE-33 contextual selection approval |
| CVE-2026-52956 | `ebc7eddf6225b87e3aae720875f9dd40cb6b1cef` | 6.12.114 | BASE-33 contextual selection approval |
| CVE-2026-72383 | `d49eff15261dd62e4fa3a316c26cb1f537a60464` | 6.12.114 | BASE-33 contextual selection approval |
| CVE-2026-72493 | `cbe10ea090ea9d6fa5ff50c9b44f2a86fe56f0b7` | 6.12.114 | BASE-33 contextual selection approval |
| CVE-2026-90111 | `42ef371466d5648f5c9e8bc219f0af0a2c2bbf8c` | 6.12.114 | BASE-33 contextual selection approval |
| CVE-2026-98019 | `627089c278df58749f25686c6a3caf7e181b5951` | 6.12.114 | BASE-33 contextual selection approval |
| CVE-2026-98084 | `cdc93c6370f792d0649df2a145ac0cdcd430e411` | 6.12.114 | BASE-33 contextual selection approval |
| CVE-2026-98085 | `12c064bcfa56e3631be9f5336ee113b7f849959a` | 6.12.114 | BASE-33 contextual selection approval |
| CVE-2026-98853 | `cadffc83ee1a560d5cd18e6d607c1d76f6fd4bd4` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-98978 | `6c8013ea84fcc51cf26aa870b61b5388c7196ed5` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-98985 | `3c2441e21c3df867e4131e0ff784ecdb3a7a55f8` | 6.12.114 | BASE-33 contextual selection approval |
| CVE-2026-98989 | `b82f3c1131456537a514595c3991b62652507c9d` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-98996 | `97c9ca40b67eafbe61a253e28cd51dddb7c6bec4` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-99117 | `e69d4927dacd6ddaff09777a89efc0d3143d3b0d` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99121 | `0800c92ca5d1983df6843a5435299978901d1d02` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99130 | `8a241d7ca23be2695a1fbe587ee12eae061c31af` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99167 | `969ad6f2b266f383b44194d50d15631969b26222` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99218 | `0fce73efee40c65ce26641c5d93942462f9e8307` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99220 | `2a40bdd4409567de4c2a141ac66439dc238af752` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99225 | `984a178d54515779a1bee100b92a6cee8777c830` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99228 | `62996803c1b5f18176de255db4c843021f2d19c8` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99229 | `a6cfc85c6bf9498aaf1978b503f9663635a1aa22` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99231 | `bf01da1a9cca4a54e5c30b8344e52c26afb87be7` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99244 | `30b274508c743f243c82904954c4e416d7143d4c` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99249 | `4b47107f1a80c809c80093e872bcaccdbae13db4` | 6.12.115 | Explicit prerequisite approval for 99244 on 2026-11-19 |
| CVE-2026-99254 | `61c761fc21e00e45c33c2bb596be442d92fb8792` | 6.12.115 | BASE-33 contextual selection approval |
| CVE-2026-99270 | `f7fba81b00699360f96ed7d9a47b8c801e74c6f9` | 6.12.117 | Explicit prerequisite approval; first correction planned .3 |
| CVE-2026-99283 | `4d39a039d0b7737f8475c2431f18572b3b186a3b` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-99284 | `fe8477e23dd2ee6bce231d65f2586a333b211dc0` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-99288 | `d69100340b4cae08d40f898f1b601032403f6be6` | 6.12.117 | Explicit additional request; prerequisite approved; full correction planned .4, qualification pending |
| CVE-2026-99296 | `c6696ac94c8c3ad79a9fa57fc334af2dc1a1f72e` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-99298 | `0a978359afe76aadfbc57acee88c08999543a7ae` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-99304 | `bf8f13872959af1d87e36b7d27096a09fdcf6e47` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-99306 | `7931e6798f419bda9ac8cf0c095323eff90a7f52` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-99307 | `380bc69a0dbc50549cb196da40409aed69c84cfc` | 6.12.117 | BASE-33 contextual selection approval |
| CVE-2026-99310 | `202b7a6c462daa55a9f4b01f0a25eca2b8d5f2e3` | 6.12.117 | BASE-33 contextual selection approval |

Ordered approved BPF source prerequisites for the backtracking group:

1. `45dd007c6a06b193ede8592f2fed3b24f0490e7b`
2. `ac18f999a73a0c4307ab03701119d2265b0f6bd5`
3. `dbc88b9d63ad3d99b3c2888a41af062ef86719da`

The separately approved non-CVE signal prerequisite is `4a52a339587ed193e1d956c9d609283ae3f7a377` (upstream `22b7f491be8f93ff72de0a3fe02b8ee9e64d3f21`). Its source order is 99249/4b, then 4a52, then 99244/30b. The three BPF prerequisites remain unchanged.

Existing ordered unions and profile/suitability conditions remain applicable, as corrected by the focused implementation findings. Source approval does not establish buildability, faithful adaptation, artifact closure or runtime qualification. No other fix or semantic prerequisite is implicit.


## Additional CI requirement

The user requires the ordinary CI regression suite to run with an added livepatch's target kernel and active required patch stack. Usual latest-stable CI remains appropriate; this is affected-target coverage, not a request to test every historical kernel. Dedicated livepatch transition/operation qualification remains required separately. This authorizes reusable CI/test integration work in vpsadminos, not production deployment or default-branch integration.
