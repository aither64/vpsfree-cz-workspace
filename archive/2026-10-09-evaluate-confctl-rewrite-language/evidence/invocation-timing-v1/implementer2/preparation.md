# Health timing preparation only

Verified exact session/current/native identity and live retained implementer2 Sol/xhigh/workspace_write; DEV_SESSION variables are both absent. Current clean core is d9d22e5c0c51f814eb0938e90c6670dbba05a01c. Application source/index/refs remain unchanged; no checks or runtime operations were run.

The initial confirmation in health_cli.go already constructs one commandInput/commandLine and passes it to testConnectionConfirm. The shared presentation in health_presentation.go invokes attempt.runHealth once per admitted standalone/deployment round; core runHealth delegates to health.Run, which includes cooldown/retry work and joins all workers before returning. Presentation then closes its existing view and emits the existing summary. These are observations only, not a new timing API or placement decision.

Existing deterministic confirmation/refusal/EOF/no-check/retry/retained-log and presentation failure/close-priority cases provide owning test anchors. Existing production PTYs reach standalone and deployment branches; no new reader, view or harness is planned. Per-path timing is outside the assignment.

invocation-timing-design.md was not yet present during preparation; root SOURCE_RELEASE has not arrived. Await the architect's recorded exact seams and root release before source edits. Future static checks remain scoped gofmt/whitespace only; root owns assembled checks/commit/review. preparation.json binds the current owned preimages/index entries for reference; recheck them at release.
