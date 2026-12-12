# Layout and typed terminal implementation

SOURCE_READY for parent composition, ordinary commit and review. Shared worktree:
`confctl-dependencies`, branch
`2026-10-09-evaluate-confctl-rewrite-language-go-dependencies`, unchanged HEAD
`b8a8f4bc8c0e156f284e0009c460270cd5247ceb`.

Only the20 paths in source-status.json are owned/staged by this unit. Module,
Nix, dependency licenses and API adapters belong to other owners; their staged
and working changes remain. Outside index tuples were identical before/after
this unit's explicit-path stage. The shared worktree is not claimed frozen.

WrapBasic is now a32-line adapter to x/ansi Hardwrap in grapheme-width mode with
space preservation. It keeps the zero-width decoding bypass, rejects malformed
UTF-8 on other widths, returns valid text unchanged for negative/huge widths,
and keeps clusters wider than a viewport intact. Removed private wrapping,
Unicode tables, obsolete table tests and exclusively unused pager-source data/
converter. Tests cover indentation/LF, content and ANSI SGR/OSC integrity,
combining/CJK/flags/ZWJ/VS15/VS16/skin-tone clusters, tiny/zero/huge widths and
invalid input. The obsolete ANSI insertion-failure test is replaced by retained
content success. tty-pager and tty-screen source notice blocks stay byte-exact;
removed-only wrapping/table notices were retired. Dependency licenses remain
with packaging.

Current bindings use term.IsTerminal/GetSize and unix.Termios/IoctlGetTermios/
IoctlSetTermios/PollFd/Ppoll. SyscallConn-based borrowed-fd access, runtime file
lifetime, dimension ordering and fallback selection remain explicit. Basic and
authentication retain their existing masks, attempted-set restoration and error
precedence. Gen-data source changes are mechanically only the typed termios
import/type; a static reconstruction proves the complete file otherwise exact.
Required scripted/native test type updates retain assertions. Added native
row-column/TTY/borrowed-flag and pipe-readiness/HUP tests for later selection.
The shared inputWait, commandLine, UI paging/SystemPager and authentication UI
owners are byte-exact; no supervisor, input reader, log stream or status change.
Net production Go source reduction is1903 lines across owned files (source-line
count, not a new cloc benchmark). Layout removes1914; stable-fd checks/typed
terminal bindings add11 net lines while removing the private layouts/ioctl glue.

Owning docs: internal/ui/README.md and internal/core/terminal.md explain the
layout contract, terminal primitive/policy boundary and remaining process owners.
No product/config/state/protocol/SDK interface or migration changes here. The
module owner handles the approved compiler minimum/dependencies and Nix hooks.

Declared offline quick results:

- go test -mod=readonly ./internal/ui -count=1:0,11.99s.
- go test -mod=readonly ./internal/core -run
  '^Test(BasicLinux|GenDataLinuxPrompt|InputWaitLinux|ComparisonActualBasicZeroNegativeHeightsAndEmptyPuts|ComparisonPagerDecisionCachedLazyProbeAndBasicInputBuffer)'
  -count=1:0,18.82s; package tests0.203s. Only scripted/in-memory selections ran.
- go vet -mod=readonly ./internal/ui ./internal/core:0,6.42s.
- Explicit owned gofmt and formatting/whitespace checks:0.

All use declared Go1.26.5, GOTOOLCHAIN=local, GOENV/GOWORK=off, GOPROXY/GOSUMDB=off,
the supplied imp4 module cache and exclusive build/temp cache. Complete literal
argv/env/CWD/status/streams are in named JSON/stdout/stderr receipts. Initial
core-scripted failed1 before package compilation because my command PATH omitted
the declared GCC. Its actual output is retained; v2 adds the existing declared
GCC15.2/Go/Git PATH, without a CGO override or source workaround. The earlier
manifest display diagnosis was wrong: escaped display represented ordinary LF;
actual native go.mod bytes were valid, untouched, and dependent checks passed.

No native/PTY/helper/integration, full root/race, Nix/build or installed checks
were run. New native tests and existing Basic/auth/inherited/SystemPager suites
remain for root's post-commit/review fresh watcher; no runtime acceptance claim.
No commit/sign/ref/push/hook setup or session lifecycle action was performed.
Own paths/checks are held after this handoff; other owners may continue theirs.

Evidence is compact source metadata plus one250019-byte full owned diff, with no
raw source images or /tmp roots. The141MiB .work-cache stays owned here for root
reuse/cleanup coordination; do not archive it into durable evidence. Old worktrees,
configuration375, published b8 and historical results remain intact. Parent owns
normal commit/review, broader checks and final cache cleanup. commit-message.txt
is a rationale draft; source-status.json binds all owned postimages/deletions.

Session remains open. Portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
