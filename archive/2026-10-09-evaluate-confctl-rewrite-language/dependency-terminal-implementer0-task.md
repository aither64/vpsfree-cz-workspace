Implementation release: maintained layout and terminal primitives ONLY.

User approved implementation; preserve retained session identity, Sol/xhigh and
workspace_write. Read workspace AGENTS and all applicable routed instructions,
documentation skill, confctl-dependencies/AGENTS and owning docs, accepted
dependency-simplification-design.md/design.md. Architect0 is reconciling accepted
wording now; follow approved layout/terminal sections, no new design needed.

Own source in new registered confctl-dependencies worktree, branch
2026-10-09-evaluate-confctl-rewrite-language-go-dependencies at b8a8f4bc.
Preserve confctl-final and config375 and every older worktree/ref. Shared new
worktree: module/Nix packaging and gen-data API adapters are other owners;
edit/stage ONLY your disjoint layout/terminal sources/tests/notices and concise
owning subsystem docs. Do NOT edit go.mod/go.sum/flake/Nix, generic gen-data
auth/provider code, workflow or dependency notices owned by packaging.

1. WrapBasic(string,*big.Int) adapter to x/ansi v0.11.9 Hardwrap(...,true).
Delete private wrapping/Unicode tables and exclusively obsolete fixtures. Keep
width-zero bypass, error on invalid UTF8 wrapping input, finite handling of
nonpositive/huge widths (huge=unchanged), clusters wider than viewport intact.
Replace Ruby-specific wrapping tests with indentation/LF/content/ANSI/grapheme
integrity and tiny/zero/huge widths/invalid UTF8 tests. Keep Basic q/Q/queued
permission input and SystemPager contracts. Retain surviving pager attribution.
2. term.IsTerminal/GetSize for reached current bindings; preserve borrowed-fd
SyscallConn ownership, descriptor/fallback selection and row/column order.
3. unix.Termios/IoctlGetTermios/IoctlSetTermios/PollFd/Ppoll replace private native
layouts/numeric polling. Keep current small Basic/auth termios masks, attempted
set restore/error precedence, wake-pipe/notifier join/cancellation/EINTR/POLLNVAL.
Make only required mechanical gen-data prompt binding/test type updates. No
ReadPassword, MakeRaw substitution, second reader or replacement process layer.
4. Keep live Nix logs with operation/machine context; no TUI redesign, SystemPager
discovery/shell/child changes, SSH/Git supervisor redesign or public status change.

Module owner will add term0.47.0/sys0.49.0/ansi0.11.9 and Go1.26.0. Until those
manifests are available, do not invent local replaces, run fetching go commands,
write module files or claim dependent tests. Run gofmt and known quick owning
checks once declared tools/modules are available. Root launches uncertain/long
tests via fresh watcher after committed review. Report exact quick commands and
gaps; stage owned code only, no commit/sign/ref/push/hook install. Compact evidence
in tracking/evidence/dependency-terminal-implementer0-v1; no /tmp roots/rawcopies.
Initial worktree creation hit ordinary post-checkout Overcommit signature refusal;
retry registered intact clean checkout. Root owns normal hook setup/trust.
Return SOURCE_READY and preserve all concurrent files/index changes.
