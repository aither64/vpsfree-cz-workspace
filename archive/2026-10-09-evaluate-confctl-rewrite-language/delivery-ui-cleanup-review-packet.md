# Final unused UI cleanup review

Select retained reviewer0 (lowest eligible ready independent member), saved
Astra/xhigh/read_only. Overall Medium: removes demonstrably unused private UI
components and adapts existing test subscribers. General, Architecture/repetition
and Scope/proportionality lanes apply. No public SDK/protocol/state/host-operation
or production logging policy changes; risk/compatibility lane is not independently
triggered by this bounded deletion. Report any concrete serious issue encountered.
Read mandatory SKILL and all three applicable full references, workspace routing,
local AGENTS and architect delivery-reset-design.md:1101 cleanup brief.
Direct read-only review: no tests/builds/source/logging/runtime or writes/delegation.

Worktree /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-09-evaluate-confctl-rewrite-language/confctl-ui-cleanup, branch2026-10-09-evaluate-confctl-rewrite-language-ui-cleanup.
Exact sole-parent unit f49454b12a52cd8d03966ee1f13f9851c7262861 -> 8f997da2c8c165614beb150d3d35016d045cfe14,
tree65c05dee25020ec8a20b8ac80cf5038afc4b6dc3, clean.25 paths,+50/-5540.
Full-index binary diff 195624B SHA2560ecc7bc379b6e82f57ba15ee17f9191cdc5f752bcc769b9f073bfeea5ead5c81.
Raw /tmp/2026-10-09-evaluate-confctl-rewrite-language-ui-cleanup.ikmWMZ/root-unit.diff; source-ready.json binds every pre/postimage/absence,
unit.patch and inverse checks plus test-body-scope inventory.

 experiments/confctl-go/package.nix            |    2 -
 internal/core/live_log_test.go                |  137 ---
 internal/core/live_terminal.go                |  333 -------
 internal/core/live_terminal_linux.go          |   87 --
 internal/core/live_terminal_linux_test.go     |   27 -
 internal/core/live_terminal_source.NOTICE     |   76 --
 internal/core/live_terminal_test.go           | 1327 -------------------------
 internal/core/log_process_error_linux_test.go |   23 +-
 internal/core/log_process_error_test.go       |   48 +-
 internal/ui/family_measure.go                 |   21 -
 internal/ui/family_measure_test.go            |   93 --
 internal/ui/family_progress.go                |  178 ----
 internal/ui/family_progress_multi.go          |   85 --
 internal/ui/family_progress_multi_test.go     |  543 ----------
 internal/ui/family_progress_render.go         |  205 ----
 internal/ui/family_progress_render_test.go    |  276 -----
 internal/ui/family_progress_source.NOTICE     |   82 --
 internal/ui/family_progress_test.go           |  355 -------
 internal/ui/live_view.go                      |  298 ------
 internal/ui/live_view_console.go              |   60 --
 internal/ui/live_view_console_test.go         |  135 ---
 internal/ui/live_view_render.go               |  196 ----
 internal/ui/live_view_render_test.go          |  254 -----
 internal/ui/live_view_source.NOTICE           |   58 --
 internal/ui/live_view_test.go                 |  691 -------------
 25 files changed, 50 insertions(+), 5540 deletions(-)

Scope: delete exact21 files for generic ui/live_view, family_progress,
family_measure and core/live_terminal, including three component notices. Actual
production caller investigation is in delivery-main-history-inventory-implementer2-v1
(report+JSON, bound cc40679..9a5bb49) and refreshed architect brief. Verify current
callers yourself, rather than accepting tests or notice stanzas as product need.
Preserve reached pager/width/notice, gen-data prompt, SSH display, inputWait and
checked logger/process/live_log production bodies/interfaces unchanged.
Three logging tests are decoupled only: SharedScopedOwner directly tests subscriber
bytes/borrow/error/metadata/detach; native ViewDetach uses actual temp log and
post-detach bytes/CloseLog; live_log_test removes only two deleted-renderer
composition tests, with all other test bodies unchanged. No logging refactor.
Prototype package removes only its deleted terminal notice installation stanza.

Current MAINdfdf75ab contains same accepted core/helpers/docs plus separate two-test
docgen stale availability fix, not part of this cleanup and not to be overwritten.
UI branch basef494 includes the older doc tests; full docgen failure is recorded
and corrected separately on MAIN. Unit paths are disjoint from that amendment.
Companion normal package notice omission is committed in isolated tooling b8ff62d
nix/package.nix (three exact obsolete notice-list lines); source cleanup must be
composed there before final package acceptance. Tooling runner review remains
reviewer2-owned; this cleanup does not request a repeat of it.

Author evidence /tmp/2026-10-09-evaluate-confctl-rewrite-language-ui-cleanup.ikmWMZ. All selected declared Go1.26.5 offline/local checks native0:
ui .102s/12.408s outer, affected core6.086s/33.198s outer; tagged single real
temp-log test.014s/9.842s outer; final narrowed subscriber tests.013s/9.395s;
vet including tagged compile0, gofmt/Nixfmt/parse/whitespace0. Exact argv/env/
CWD/separate streams/status in source-ready and named receipts. No full module,
race, installed, Nix realization or actual process/PTTY/host test selected.
Final regression assertion was tightened to actual scoped.logText callback error;
source/check histories are retained. Initial static rg no-match native1 is not
mislabeled a source check failure/pass. Original installed tooling failures remain
separate. Root normal sign0/.3734s and commit0/1.9832s; inspect actual hook streams.

No new product documentation needed: no active current generic UI description was
found. Existing notice/source files for remaining adapted code are preserved.
Separate tmp-only fixtures-wording-candidate.patch corrects old site/ownership
wording; it is deliberately outside this coherent UI commit and awaits root final
prose reconciliation. No documentation approval inferred from this unit.

Assigned complete unit is one logical removal and proportional tests/package
correction. No obsolete approach/fixup in unit, no repeated pin/channel/input/
lock/generated stream or migrations/schema conversion. Final complete MAIN series
must still be reconstructed/consolidated and independently reviewed; this unit
cannot certify inherited49+ commits or whole-product readiness. No merge/default
integration, publication/cutover/host/lifecycle action requested.

Return ranked findings or NO FINDINGS per selected lane, current-consumer/deletion
scope and retained active-owner conclusions, exact unit history/no migrations/
streams, native identity/settings and verification limits. Lead records/disposes.
