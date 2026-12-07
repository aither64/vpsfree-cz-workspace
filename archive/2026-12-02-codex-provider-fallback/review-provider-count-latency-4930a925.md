# Review: provider-count recovery scheduling

**PASS — no Blocking, Important or Advisory findings.** Covered all four mandatory lanes directly. Risk **MEDIUM**: reversible scheduling changes to an existing authority-sensitive read owner, with no change to admission or effects.

## Exact scope and identity

Reviewed complete `8407792c866fa7ad5131860ddb2862b20a4ec241..4930a925cb56ac1b8a0dd5ab142a1c7655648df4`: one commit, `portal: retry authoritative provider counts promptly`, nine paths, 282 additions/26 deletions. Exact parent 840, tree `9412081abb699a4124fbbf6487e0b488a672b339`, clean worktree/index. Binary patch SHA256 independently matched `736f88dd0123e4ed4762f66c0df95b51a4a544d5014adcacb2da687aeebb9200`. Ready receipt matched `a0f95be7795e89d53acf4371f397832212e7ce6d1b744fcbd22f2947d3374518`.

Read `design.md:7706`, the complete new diff/history, actual shipped helper/poll wiring, relevant fixtures, unchanged backend count/route context and final prepared inputs. Mandatory skill, all four lane references and applicable workspace/repository procedures remain unchanged from the retained reads. Reused the [840 review](review-reset-workspace-account-8407792c.md) and its referenced closures only for literal unchanged source/history.

Current same-session roster reverified **reviewer0 / gpt-6.1-sol / xhigh / read_only**, purpose review, state ready, thread `01a23733-d37f-74d2-9243-b19659110cb5`. No settings overrides, source authorship or nested agents.

## Correctness and authority

`static/codex-providers.js:17–31,69–141` adds only due-time/backoff metadata to the owning preview. A retry consumes that due time synchronously, coalesces with an in-flight catalog read, and uses the existing 2/4/8/16/30-second bounded policy. Accepted known counts clear due work and reset delay. Explicit unsupported/legacy absence and same-scope identity/generation refusals clear it; HTTP 401/403 do not fast retry. Rejected incomplete/regressed responses remain unavailable and may retry without admitting partial data, as designed.

`static/app.js:2519–2525` consumes due work through the existing one-second poll even with dialogs closed and no operation. There is no new interval, forced raw-limit read or replacement count path. Healthy known counts leave the closed sidebar on its ordinary cadence. Existing dialog/operation/manual/normal refreshes still use the same catalog owner.

The catalog gate/deadline is released after catalog/count processing and before awaiting raw limits. Scope, generation, abort, complete provider coverage, identity and revision validation remain intact. The released request retains its completion promise for callers awaiting limits. `catalogRead === read` plus generation/current checks prevent an old finally from clearing a newer gate/loading state. Raw provider reads retain their own aborts, provider identity validation, cache and single-flight map; count recovery does not cancel them or force cache misses. Existing active-provider/catalog-removal invalidations remain conditional on those actual changes.

Pause/stop and scope retirement clear due metadata and increment generation; old success/error/finally cannot rearm the retired owner. Shipped poll guards hidden/leaving pages, existing lifecycle callbacks pause the owner, and resume uses the existing fresh-read path. Subset filtering, contradiction latch, selected dot, Pi surface, reset eligibility/durable attempts and all effect/admission handlers are unchanged.

## Architecture, scope, history and documentation

The fix stays with the existing refresh owner, shared policy and provider cache. No new framework, backend reader, persistence, native/history call or generic cache is introduced. Separating catalog coalescing from unrelated limit completion directly addresses the demonstrated dependency; no speculative server optimization is bundled.

The complete new package is one coherent additive commit on the supplied deployed 840/profile339 boundary. No obsolete authored iteration/fixup chain, migration, schema/state conversion, repeated dependency/channel/input or generated-pin stream appears. Backend Go production, CW, counts/authority/locks and unrelated runtime/native/helper/reporting/comparator/settings paths are unchanged. Earlier reviewed history remains literal through parent840; no duplicate prefix investigation was required.

`docs/worker-provider-settings.md:41–45` is the appropriate existing user reference, reached through the README/provider guide. It explains bounded temporary-failure recovery and quiet unknown groups without promising immediate/live latency; existing provider/reset/recovery qualifications remain. No rollout details were moved into product reference, and no KB or screenshot contract changes are needed. All app entry templates use **v101** and all three provider helper imports use **v10**; unchanged CSS/reset assets retain their versions.

## Evidence and limits

Accepted supplied provider **61 tests/0 failures, 746.0ms**, reset **5/0, 192.6ms**, Go provider/asset selectors **0.202s**, current-route selectors **0.145s/0.098s**, syntax/diff and bounded benchmark results only at their reported scopes. No checks were rerun.

The actual shipped-poll clock fixture (`codex_providers_browser_test.cjs:411–424`) has a closed dialog, no operation, first busy response, a ready response at the 2s tick and unrelated limits still pending; it verifies two catalog calls with one limits read per provider. The helper fixtures cover backoff, known clearing, hard/auth exclusions, pause/resume, coalescing and retired old completion. This clock fixture asserts controller scheduling/state rather than DOM rendering: its card container is absent. Existing actual-renderer fixtures independently cover positive subsets/dot and unavailable/recovery behavior. Browser rendering and full visibility/event integration remain the planned Chromium scope, not a claimed result of the clock fixture. The deadline fixture injects a typed timeout; source inspection confirms the unchanged real request deadline/abort path.

The whole HTTP fixture uses real request handling, admission/locks and final validation with **1 or 47 retained workers plus the lead** (complete totals 2/48), two configured providers and current children. It reports constant per-request opens: manifest8, binding6, catalog6, contract3, authority2, roster2; native/history and display/recovery writes zero. Fixture setup and counter draining stay outside timed loops. Supplied full-caller results are **5.822ms/362706B/3629 allocations** and **18.376ms/1569776B/6102 allocations**, including response parsing/assertion by the helper. They characterize the unchanged synthetic backend path; they are not a production latency/CPU improvement or baseline comparison. Held-team-lock busy then released-lock known coverage is present.

Final prepared hashes independently matched recipe `c91fe4e791ad4905d61c928ef427b3311749413c68710c50f1e11d50c3805fcf`, guard `0a79279dc7222e21029c96a147252b80de78a7c9600cc5c21715f2317289207c`, launcher `2e16977362cd984fa5f3c472f96aa3bab6b0c77c5b8c4d53e4665a43491c261a`. Exact DW4930 and unchanged CW2cd/version/source NAR/vendor remain explicit overrides of the original pdx/z391 factory. The sourced guard falls through to the application build; `build-only.log`, `build-only-result.json` and `app-root` are absent. API/state compatibility and software rollback require no conversion or clearing of saved attempts; supplied recovery remains profile339/840/CW2cd.

No tests, builds, eval, CI, browser, profile or live/native actions were performed by this reviewer. Root owns Chromium/build/selection and natural-page timing acceptance. This review establishes the bounded retry mechanism, not the user's actual initial failure cause or closure of sustained contention, slow requests, CPU or parked helper/full-upgrade work.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-02-codex-provider-fallback/
