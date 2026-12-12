# Health Ruby-baseline presentation

SOURCE_READY; source held unstaged on core1882525f19a73fbb7410bcb145a7bd1d4c36115e.
Only three owned paths changed:

- internal/core/health_presentation.go
- internal/core/health_presentation_test.go
- internal/core/health_presentation_linux_test.go

Typed live header uses e.liveHeader("Health checks", detail). A single machine
has Detail="N checks on" and Target=Machine.Name, rendering
`Health checks: N checks on <name>`. Multiple machines use
`Health checks: N checks on M machines` with no Target. Command and full log
come from the shared helper. Exact wording sent to root for imp3 health-choice
expectations; no deployment/health.go/health_cli/shared-file edit was needed.

Rows retain IDs, counts and states; only the machine Label carries Target=true.
Description/attempts remain plain Detail, avoiding coloring child/configured
text as a host. Existing ordered summary loop is shared by plain/log and styled
output: e.liveText supplies green pass, red failure and yellow incomplete/host
fields. Plain raw header/event/summary logging remains unchanged. The run,
retry/cooldown, retention, confirmation, close/error-priority and partial-result
owners are untouched. No separate UI/state, renderer or framework was added.

Authored tests cover compact single/multiple headers and metadata, 80x24 frame
with >=12 log slots above <=6 progress slots, correct overflow, styled host vs
plain detail, sanitized semantic lines, finite summary palette, always overriding
NO_COLOR, never/auto/empty redirected output, and no style changes to the durable
round log. Existing production PTY test retains both standalone and deployment
branches, failed-attempt/success/partial-progress/release/log/join assertions;
adds explicit always/never with NO_COLOR, current complete80x24 repaint checks,
borders/logs before bars and target/title styling. The parent now checks stripped
summary text so generated SGR cannot hide a successful result. PTYs remain unrun.

Actual static checks only, declared Go1.26.5 environment: scoped gofmt0/0.017s,
empty gofmt-list0/0.019s, owning whitespace0/0.013s. checks.json records complete
argv/CWD/resolved environment/status/durations and separate raw streams plus
source hashes. No core compile/test/vet, PTY, runtime, Nix, network, product,
cache cleanup, staging, commit, ref or lifecycle action ran in this unit.
No check failure or material design deviation occurred.

source.json binds the three final sizes/modes/hashes/base blobs and unchanged
HEAD; owned.diff is the complete compact owned delta (24009B SHA256
24cf909761af021b727db38ca40aead27ceb2751cdedf0b700945d223ccc96d5).
Other owners' concurrent work was preserved. The accepted full brief and
current/native/live saved implementer2 Sol/xhigh/workspace_write identity were
verified before source.

Suggested root batch after all owners freeze:
`go test ./internal/core -run '^(TestHealthPresentation|TestHealthPresented|TestHealthRoundPresentation|TestHealthCLISelectionConfirmationAndReturnPolicy|TestHealthCLIRetrySuccessRetainsLog)' -count=1`
plus selected core compile/vet. After committed review, fresh watcher:
`TestHealthLiveProductionStandaloneAndDeploymentBeforeChildExit` (four cells),
and imp3's existing health retry-all/retry-failed choice PTY tests with the
header wording above. Earlier188/90 passes retain their original scope; no new
runtime acceptance is claimed here. Root owns checks/history/review/products,
final public prose and configuration pin. NO MIGRATIONS. Session remains OPEN:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
