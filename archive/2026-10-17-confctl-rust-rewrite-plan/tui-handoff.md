# Compact command activity and full views for builds

Implemented, reviewed, qualified and published for user testing:

- Product: `64b7cadb3b5ddcafcb0cac02aeb1211d0c41b202`
- Configuration test pin: `fe928204505df08648596c308c31ee72b9168683`

Unknown progress now uses a stationary ASCII spinner at100ms intervals. Measured
progress retains the `=` bars and the corrected Nix counters; fractional moving
segments and the30Hz refresh path are removed.

`build` and `deploy` use the full panel. Other commands keep ordinary output,
with a compact command spinner on stderr. When another command performs a build,
including default `status`, it temporarily enters the full panel and returns to
ordinary output before reporting generations and continuing its remaining work.

The compact spinner clears before the first visible child output or when a silent
child finishes. Captured results remain private. It clears only its own line;
diagnostics and real output are preserved. Prompts and foreground children park
painting. After incomplete or ambiguous output, it can stay suppressed until a
known stderr line boundary rather than risk overwriting required output.

Full panels still require usable terminals on both streams. Compact activity
needs only usable terminal stderr, so `confctl ls >file` keeps the file clean.
Redirected stderr, `TERM=dumb` or `CONFCTL_TTY=0` disables transient output.
Per-stream color policy and `NO_COLOR` remain independent of animation.

Reenter the existing configuration shell to select the update:

```sh
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-confctl-rust-rewrite-plan/vpsfree-cz-configuration
nix develop
```

Local checks and160 focused test executions passed. Independent source review
found one Important stderr-anchor issue; its requested narrow fix passed direct
inspection, final compilation/Clippy and78 affected test executions. Original
review and failure evidence remain at their actual identities. The paired site
review had no findings and accepted complete history, input preservation and
empty DB migration inventory.

Exact-head hosted default and native x86/ARM qualification passed. The cache job
qualified and published the same runtime; a separate fresh-store check copied
all142closure paths and verified contents and signatures without build fallback.
Guarded site metadata selects the same source/derivation/output, preserving the
latest upstream inputs, geminabox dependency update and independent Ruby tools.
Both guarded feature pushes passed; defaults and all other refs stayed unchanged.
The exact-head site CI query returned no runs under its existing schedule-only
policy; no site CI pass is inferred.

Selected x86 runtime:
`/nix/store/7iq20949jcxmv7360vnjkb6qnjsgrjjc-confctl-rust-3.0.0`.
Source `/nix/store/jw1bpfa65nwch1hc556d9wgczj01dsjv-source`;
runtime drv `/nix/store/xf7facikdvbi15avygxdn7hr39s95y2a-confctl-rust-3.0.0.drv`.
Runtime installation skips tests; explicit qualification runs them. Cache trust
settings were not changed. Public x86 substitution does not establish ARM/helper
cache availability or operational substitution on a target.

No shell entry, site system build, live refresh, host deployment or VM campaign
ran. Terminal appearance remains for user acceptance. The prior tested02c/site40f
pair and reviewedf3fa source remain preserved. Default integration needs separate
approval; the session stays active and open.

[Source review and remedy](review-scoped-live.md),
[paired site review](review-site-final-64b7.md), [state](state.md).
[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-17-confctl-rust-rewrite-plan/).

## Previous02c handoff (historical)

# Correct final counters and smooth uncertain progress

Implemented, independently reviewed, qualified and published for user testing:

- Product: `02c6a23ffc8144b157d4f10de72314183f8e7a86`
- Configuration test branch: `40f0a42694963b8d38e9775475fdb7e6defc7e5e`

Stopped Nix activities retain actual completed and failed work while retiring
unused estimates. The reported11/12 builds plus1/1 fetch can therefore finish at
11/11 and12/12 total once all relevant estimates retire, without inventing an
extra completion. Other active estimates remain authoritative. Failures remain
visible and suppress a misleading completion percentage. A missing final event
leaves the last observation unchanged.

Uncertain bars use fractional block motion at about30 frames per second while
visible and active. Other views retain the existing10Hz refresh limit. Prompts
and foreground commands park painting; completed bars stop animating. Compact
completed bars, built generations, timing and semantic colors remain supported.

Live output uses stdout only when both stdout and stderr are usable terminals.
Redirecting either stream selects plain mode. `confctl build -t api >build.txt`
captures stdout; diagnostics and timing remain on stderr. Use `>build.txt 2>&1`
to capture both. Auto color follows each destination; `--color always` can force
ANSI. No stream policy changed.

Reenter the shell in the existing configuration worktree to select the update:

```sh
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-confctl-rust-rewrite-plan/vpsfree-cz-configuration
nix develop
```

All quick checks and116 focused filter test executions passed. Both affected
independent reviews found no issues, including complete history and empty DB
migration inventory. Exact-head hosted default tests and native x86/ARM package
qualification passed. Cache publication and public signature checks passed; a
separate fresh-store check substituted all142closure paths and verified their
contents and signatures without build fallback. Guarded site metadata selects
that exact source/derivation/output while retaining Ruby3.4.9 tools and unrelated
inputs. Both guarded feature pushes passed; defaults and all other refs stayed
unchanged. Existing runtime installation still skips tests; qualification runs
them explicitly.

Selected x86 runtime:
`/nix/store/a2ackvl613pdwj0s6lphxfi4wxzkq5xb-confctl-rust-3.0.0`.
Source `/nix/store/p33inx5bz7klzghgykq0i5f65l43186x-source`;
runtime drv `/nix/store/x2g9pa3n8jznb0p7vvrrvg87bxz8b6qn-confctl-rust-3.0.0.drv`.
The exact testedf65e/site480 pair and earlier recovery refs remain preserved.
The user's historical raw Nix sequence is unknown; the source fix does not claim
why one expected build was unused. Terminal appearance still needs user acceptance.
No shell entry, site system build, live refresh, host deployment or VM campaign
ran. Public x86 substitution does not certify ARM/helper cache availability.

Ready for user testing and awaiting separate merge approval. The session remains
active/open; no lifecycle action or cleanup was performed. All owned operations
are terminal. Daily automation activates after separate default integration.

[Source review](review-smooth-progress.md), [paired site review](review-site-final-02c.md),
[state](state.md). [Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-17-confctl-rust-rewrite-plan/).

## Previousf65e handoff (historical)

# Waiting progress, compact completion and colors

The correction is implemented, independently reviewed, qualified and published:

- confctl: `f65e19044d07a7aa45202e8ccb34d52dd064e0d5`
- configuration test branch: `480f973ef804d286f1ef501a68461e0288ae5b3e`

Waiting before Nix starts shows animated Preparing activity. Unknown build counts
animate until actual measurements arrive, without invented totals or completion.
At finish, compact completed bars remain above built generations and timing;
the padded live viewport and log tail are cleared. ConfCtl headings, generations,
paths and operation notices use the Ruby semantic colors. Native Nix log handling
is unchanged, and color controls still follow --color and NO_COLOR.

Focused renderer, presentation, PTY, build/deploy and command tests passed, along
with final formatting, compiler and strict Clippy checks. Both affected independent
reviews found no issues, including complete history, input preservation and empty
DB migration inventory. Exact-head hosted default tests and native x86/ARM
qualification passed. The cache job uploaded the qualified runtime and verified
its public signature. A separate check copied its142-path closure into an empty
store and verified signatures and contents without build fallback.

The site pin preserves the latest upstream devWorkspace update and every unrelated
input. Guarded settings/shell metadata selects the same source, derivation and
output qualified by CI and retrieved from the cache. Both feature pushes and full
remote ref comparisons passed; defaults and other refs stayed unchanged.

## Test worktree

Reenter the existing shell to select the updated tool:

```sh
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-confctl-rust-rewrite-plan/vpsfree-cz-configuration
nix develop
confctl --help
```

Selected x86 public package:
`/nix/store/l2c14xhl19lyi7as03lyp1gaw5i26ibq-confctl-rust-3.0.0`.
Source `/nix/store/zyi61355452dn5b00nnfna0aqpilmhx0-source` and runtime drv
`/nix/store/7cdxpdf5gvwwv801g9s697dnl1pzhx4f-confctl-rust-3.0.0.drv`
match native qualification and cache publication. Rust PATH/manual selection,
independent Ruby3.4 site tools and typed settings passed guarded evaluation.
Normal runtime installation still skips tests; qualification runs them explicitly.

Clients need the existing vpsAdminOS cache URL and trusted public key from the
product packaging guide; the package does not change client trust settings.
Target helper cache hits also depend on actual target package identities.
The public x86 copy does not certify ARM/helper publication or target deployment.
No shell entry, live inventory/kernel refresh, machine build/deployment or new VM
campaign ran. Existing Ratatui/painter and native PTY assertions cover the corrected
transitions; appearance acceptance remains with the user's terminal.

Daily automation activates after separately approved default integration. The
session stays active/open; all checks, CI and feature publication handles are
terminal. Old product08d/site330 and earlier supported pairs remain recoverable.
Both uploaded screenshots stay outside version control.

[Correction review and results](review-compact-completion.md),
[final configuration review](review-site-final-f65e.md), [state](state.md).
[Stable session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-17-confctl-rust-rewrite-plan/).

## Previous097 handoff (historical)

# Shared TUI repair handoff

The repaired CLI is published and selected by the clean configuration test
worktree. Reenter the shell to replace an already-open shell's old PATH:

```sh
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-17-confctl-rust-rewrite-plan/vpsfree-cz-configuration
nix develop
confctl --help
```

The exact qualified and selected executable is:

```text
/nix/store/d8zx34yl4d17fg8rjg6hkhxrrks6vra6-confctl-rust-3.0.0/bin/confctl
```

The shared view has a compact header, full wrapped log path, human local time,
horizontal separators, readable concurrent attribution and separate Building,
Fetching and Total counters. Safe command announcements appear before native
output. Activity stays inside the live view; the painter writes changed rows and
skips identical frames. Required partial lines and foreground output survive
handoff. Raw logs and existing success/failure retention remain unchanged.

[80-column frame](tui-preview-80.txt) and [120-column frame](tui-preview-120.txt)
are unchanged actual test output. They show layout, not a subjective flicker
assessment in the user's terminal.

Product feature head097d10dbb396bf6d9459b56f4aac96f8ceba4c55, configuration
head402772aad58815b8476aee6fd91b0fc72f1576d7. Both SSH-published/verified; defaults
unchanged. Site includes fresh default270d348a and its devWorkspace960dd816 update,
with one unchanged migration and one generated final confctl pin. Old consumed
76f/provider09e and reviewed7ddec sources remain in preservation refs.

Independent product review found three Important issues; narrow corrections
passed focused inspection/checks. Paired configuration review had no findings.
Final local default and Nix package tests each638 passed/0 failed/2 ignored;
installed smoke/manuals/shell-selection checks passed. Hosted Rust and native
x86/ARM packages passed at the exact product head. The VM workflow was skipped,
and site push CI is absent as expected. Actual site settings and selected
source/derivation/output match the qualified package. No shell entry, site system
build, inventory/kernel refresh, host operation, deployment or VM campaign ran.

Work is ready for user testing. Appearance acceptance remains with the user's
terminal. Default integration requires separate explicit approval. Session stays
active/open; no lifecycle action is authorized.

Detailed evidence: state.md, review-tui.md, review-site-final097.md and
branch-history-final63-addendum.md. Stable session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-17-confctl-rust-rewrite-plan/
