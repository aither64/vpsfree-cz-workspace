# Provider HTTP admission review

No Blocking, Important or Advisory findings in this correction. The one production change repairs the demonstrated admission failure without weakening the surrounding validation or changing persisted request identity.

Continuing independent reviewer assignment `01a14fa1-fc33-7fb2-97bd-93f01a2946bc` under retained Astra/xhigh/read-only instructions. Applied mandatory-change-review and all four lane references, with high risk classification for public request admission and persisted acceptance. Reviewed the complete seven-file delta `f500440a4ad79dc360ddc4f5840908ce3cf9bb18..5c799c1783db2904300d2596de23deda96e5d7ef`, adjacent admission/persistence code, both test consumers, documentation, recorded failure/success evidence and the complete commit inventory. The worktree is clean at the stated head. No tests, builds, agents, source edits or operations were performed; this report is the only write.

## Admission and compatibility

`portal/internal/web/preparation.go:309` adds only `provider` to the strict form allowlist. Duplicate scalar rejection at line 305 and unknown-field rejection at line 311 remain. The existing decoder at line 324 already retains the exact provider string. Configured-provider validation still runs before acceptance at line 341, and `inputPreparationDigest` includes provider through the existing `preparationInput` JSON field. Reusing an accepted ID with another provider therefore conflicts at line 355 rather than replacing its selection.

The actual route still passes through origin validation, the package-generation/transition guard, bounded form parsing, upload coordination and preparation locking. Remote inputs remain untrusted; the test fixture's disposable trusted origin does not change production authorization. Empty provider retains inheritance, while an explicit ID equal to the default remains explicit in the snapshot and handoff. No trimming or fallback silently substitutes a different provider.

Durable acceptance still saves the intent and completed acceptance before HTTP 202. Inspected `preparation_store.go:393` and `:322`: publication writes/syncs the file, confirms the published record against the in-memory identity and syncs its directories. Existing preparation-to-creation handoff retains provider. The correction introduces no alternate persistence or routing path.

Previously rejected explicit requests remain frozen in browser schema 3. After deploying the corrected server, existing recovery can look up their exact ID and replay the original body when no accepted operation exists. A preceding f500 server continues to reject the provider field; rollback does not make explicit POST admission work there. Its persisted input/receipt structures already support provider, so this correction requires no new reader, schema or package capability. Preserve saved requests and use the corrected server for their admission.

## Test validity, architecture and scope

The new ordinary test, `preparation_browser_http_test.go:12`, starts the real `Server.Handler` and runs `static/preparation.js` through Node's real HTTP fetch. It has no mocked POST route. Both managed and unmanaged fixtures cover explicit nondefault `openai`, explicit default `pool`, and inherited empty intent. The CJS test at line 12 checks actual acceptance and submitted bytes; lines 21–36 exercise identical POST replay, changed-provider conflict, duplicate/unknown fields and an unconfigured provider. The Go assertions at line 37 verify the accepted snapshot's exact provider. The package check supplies Node and runs `go test ./...`, so this regression does not depend on the optional Playwright flag.

`creation_settings_browser_test.cjs:266` creates fresh pages without the earlier page's `/sessions` interception. Only model discovery is mocked on those pages. The cases submit the real form, require HTTP 202, inspect provider presence, navigate to the returned preparation URL and reload it. The Go harness at `creation_settings_browser_test.go:45` independently checks accepted snapshots by prompt and provider. These cases materially close the previous gap between correct outgoing bytes and actual server admission.

The shared fixture at `creation_settings_browser_test.go:64` reuses existing server/catalog helpers and holds only the naming adapter. Admission and persistence occur before that boundary; cancellation or naming timeout returns an error rather than creating a native session. This is a proportionate fixture for the HTTP contract, not proof of native initialization. No new framework, mirrored production policy or cross-project interface is introduced.

The recorded `http-admission-before.log` reproduces the exact unknown-field failure for both fixture modes. `http-admission-after.log` records the broader focused suite passing in 5.046 seconds. These are inspected parent-run artifacts, not reviewer executions. README now distinguishes real-handler acceptance from mocked browser error handling. `docs/session-preparations.md` correctly describes provider retention and the already deployed schema-3 browser envelope with schema-2 reading; no new behavior is added by those documentation corrections.

## Whole history and migration conclusion

The complete `705301228f726bcc9c5e0b516abc03f6f6c995cf..5c799c1783db2904300d2596de23deda96e5d7ef` inventory matches the supplied eleven commits. The new owner commit has deployed f500440 as its sole parent and groups the admission correction, relevant regression tests and documentation. Retaining it separately is justified by the real deployed defect. Prior whole-branch assessments remain applicable; no obsolete native approach, abandoned migration engine or superseded unconsumed format is introduced.

There is still exactly one codex-web dependency update, `6261dc0`, selecting unchanged `c064ce09cfcea8d8af6bf676635a53cd823f772c`. No repeated dependency/generated pin stream is added to runtime, and no additional consolidation is required there. Future downstream pin replacements require their own final composition/history assessment; the currently deployed workspace/configuration pins still select f500440.

**No database, native or provider-state migrations.** Browser draft schema 3, explicit-fork journal schema 2, inherited journal schema 1 and fork capability policy remain unchanged. The supported deployed lineage is preserved. Stock Codex 0.163.0 and the shared client remain unchanged; no native patch or rebuild is introduced.

## Remaining gates

The extended real-browser test has been inspected but has not yet executed on this correction. It must run before acceptance, followed by the required exact-source package/archive CI, final pin assessment and corrected deployment verification. Earlier intercepted-POST Playwright success and served-asset smoke checks do not prove this admission fix. Existing native evidence remains evidence only for unchanged native behavior.

The user's conditional authorization covers integration of the four registered repositories into their default branches and release of the aitherdev reservation only after successful corrected deployment and verification, with normal exact-head/history/coordination gates. This review does not satisfy those later conditions or authorize early integration, session archival/deletion, reboot or a live failed-provider retry.
