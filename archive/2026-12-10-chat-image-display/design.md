# Chat image display design

## Release status and scope

Settled and ready for lead release to **implementer0** as one package. No product
decision remains. Lead owns allocation, tracking, review invocation and approval
interpretation; architect0 owns this brief and routine technical clarification.

Keep images rendered in conversation Markdown within their message, expand an
image on click, and expose icon controls for download and opening the original
image in a new tab. Do not add a gallery, zoom/pan framework, image processing,
new file endpoints or backend-specific behavior.

Repository: `dev-workspace`; worktree:
`worktrees/2026-12-10-chat-image-display/dev-workspace`; branch:
`2026-12-10-chat-image-display`; inspected base:
`eee5aab473ed08c86a7e6e27d9556b85da5ca816`.
Lead has committed initial tracking as `811be6450` and registered this worktree.
No codex-web, extension, workspace pin or configuration change is needed for
this implementation. No merge or deployment is authorized.

## Evidence and existing conventions

- `portal/internal/web/static/app.js`: `renderMessageMarkdown` (near line 629)
  installs server-sanitized HTML and wraps tables. `appendMessage` (near 6106)
  uses it for the common transcript, including Codex and Pi. Transcript content
  projection also uses this renderer; keep image decoration deterministic.
- `portal/internal/web/static/style.css`: `.message` already has `min-width: 0`
  and `max-width: 100%`, but `.message.markdown` has no image constraint.
  `.document img`, `.artifact-view img` and source previews already constrain
  images. This omission explains the reported horizontal overflow.
- `portal/internal/web/templates/session.html`: existing native `<dialog>`
  controls supply the modal, close and focus conventions. Settings and source
  file controls use `quiet icon-button` / `button-link icon-button`, accessible
  names, tooltips and compact icons. Reuse those styles and SVG conventions.
- `portal/internal/web/server.go`: Goldmark plus Bluemonday owns sanitization;
  CSP is `img-src 'self' data:`. `/artifact-previews/<slug>/<path>` serves checked
  raster bytes inline. Native same-origin download links can use the existing
  image URL without changing authorization or adding a proxy.
- `portal/internal/web/question_browser_test.go`: `TestQuestionBrowser` serves
  real templates, scripts, CSS, CSP and existing image routes from disposable
  state, while Playwright scripts control conversation responses.

The supplied screenshot was inspected outside Git. Do not copy it or its
conversation contents into the repository or fixtures; use synthetic images.

## Package A — contained conversation image viewer

**Owner:** implementer0, including source, tests, quick checks, commits,
verification evidence and follow-up corrections. Same-session peer: architect0.
Only implementer0 edits application files or uses this feature worktree's Git
index/commit window. No shared machine or repository integration claim is needed.

**Owned files:**

- `portal/internal/web/static/app.js`
- `portal/internal/web/static/style.css`
- `portal/internal/web/templates/session.html`
- `portal/internal/web/templates/index.html`,
  `portal/internal/web/templates/automatic-archival.html` and
  `portal/internal/web/browser_asset_versions_test.go`: mechanical shared
  `app.js` cache-version bumps and corresponding test thresholds only, accepted
  by lead with package A executing; no other page behavior changes.
- `portal/internal/web/chat_images_browser_test.cjs` (focused new scenario using
  the existing harness)
- `portal/internal/web/question_browser_test.go` (register that scenario;
  minimal synthetic raster fixture support only if needed)
- Existing `portal/internal/web/browser_contract_test.cjs` or narrowly relevant
  Go tests only if needed for changed helper/template contracts.

No product-documentation expansion is required for this small self-describing
UI. The brief records implementation rationale; existing file-route and
sanitization documentation remains accurate. Lead settles visible labels under
the writing skill before the project commit.

**Implementation contract:**

1. Apply a chat-scoped image rule even before decoration: preserve intrinsic
   aspect ratio, constrain width to the message content box, and bound preview
   height (use approximately `min(24rem, 60vh)`). Do not crop or stretch images,
   force small images larger, or conceal overflow with transcript clipping.
2. Decorate Markdown images with a keyboard-accessible expansion trigger and
   adjacent Download/Open image controls. Use the existing compact icon styles;
   controls have `title` and accessible names and remain discoverable on touch.
   Keep DOM valid inside paragraphs/list items; avoid interactive descendants
   inside another button or link. Reuse an existing anchor as the expansion
   trigger only when it contains exactly one image and no other meaningful
   content; preserve its href for modified/middle clicks. For mixed text/image
   or multi-image anchors, leave the original anchor and its link semantics in
   place. Intercept only unmodified primary clicks directly on each image;
   text clicks and anchor Enter retain navigation. Each image gets its own
   toolbar outside the original anchor, with an explicit Expand image button
   for keyboard access plus Download/Open links bound to that image. A
   noninteractive span may wrap the image inside the link; do not add another
   button role/tab stop to the image. Keep toolbars in image order after their
   shared anchor. No link splitting or general link-rewriting framework is
   needed. This clarification addresses the mixed-content/multi-image review
   finding; ordinary text links and single-image modified clicks stay intact.
3. Use one native dialog outside the replaceable transcript entries. Opening
   selects the clicked image's source and alt text. Fit the full image within
   the available viewport while preserving aspect ratio, with a larger area than
   the chat preview. Keep its controls visible on narrow/short screens. A close
   control and Escape dismiss it; native modal focus behavior returns focus to
   the invoking control when it remains connected. No custom focus-trap system.
4. Provide Download and Open image actions for the selected image in the dialog
   too, using the same existing source. Download is a normal `<a download>`;
   raw view is `<a target="_blank" rel="noopener noreferrer">`. Preserve URL
   queries/escaping and original bytes. Do not route raw view through the source
   viewer or thumbnail, perform a privileged fetch, or weaken CSP to display
   currently blocked remote images. Browser restrictions on non-same-origin or
   data-URL top-level navigation stay unchanged.
5. Keep behavior local to the rendered DOM: a small decorator and delegated
   event handling suffice. Re-rendering, streaming, history paging and filter
   changes must not accumulate dialogs/listeners/duplicate toolbars. Decoration
   must be identical for transcript visibility projection and actual rendering;
   opening or closing the dialog cannot itself create new-output indicators.
   Preserve alt text and ordinary broken-image behavior. Reset/close an open
   viewer when changing conversation identity so it cannot silently display the
   previous member's image as the new member's content.

**Dependencies:** registered worktree and initial tracking are satisfied.
Relevant interfaces and authority rules are settled. Lead releases package A;
visible-label settlement precedes commit. No safely independent second package
is warranted for these tightly related rendering and browser changes.

## Compatibility, deployment and recovery

The change is browser presentation only. Conversation payloads, native protocols,
upload/file authorization, schemas, persisted session state, receipts and
package lifecycle contracts remain unchanged. The common renderer applies the
same behavior to each backend/member without backend-name branches. Attachment
lists and the Files/source viewer retain their existing behavior.

Old browsers/pages keep the previous presentation until reload; new assets use
the existing API and URLs. Keep asset-version conventions when changing the
session template. Rollback to the preceding package requires no data migration
and restores the previous rendering. No profile switch, restart, deployment,
cleanup or session lifecycle action belongs to this package. If deployment is
requested later, lead follows the selected package's coordination/profile
procedures, preserves its rollback output and verifies the installed UI.

## Acceptance and checks

Quick checks before commit/review, from the repository's Nix environment:

```sh
nix develop --command node --check portal/internal/web/static/app.js
nix develop --command node --check portal/internal/web/chat_images_browser_test.cjs
nix develop --command go -C portal test -mod=readonly ./internal/web -run '^(TestShippedBrowserClientMatchesSessionAPI|TestBrowserClientShipsMessageAndLifecycleInteractions|TestBrowserAssetVersionsForRetryAndQuestionUI)$' -count=1
git diff --check
```

Use the documented absent `DEV_WORKSPACES_CODEX_PROVIDERS` test-catalog path on
this configured host. Preserve required hooks. If setup/compilation is uncertain
or will exceed one minute, use the monitor workflow rather than repeated cold
runs. Do not run unrelated VM/live-native suites to diagnose this presentation.

After all intended changes are committed and independent review is resolved,
run the focused existing Playwright harness with Nix-provided Node, Playwright,
browser paths and the absent test provider catalog:

```sh
PORTAL_BROWSER_TEST=1 go -C portal test -mod=readonly ./internal/web -run '^TestQuestionBrowser$/^chat_images_browser_test.cjs$' -count=1 -v
```

Expected focused browser cost: minutes, not a VM build. Lead coordinates its
monitoring under the monitor skill; implementer owns fixture/setup and diagnosis.
Use synthetic wide, tall and small raster images. Verify desktop and narrow
mobile layout: image/message/transcript bounds have no image-induced horizontal
overflow, aspect ratio is unchanged and the dialog fits the viewport. Verify
click and keyboard expansion, close/Escape and focus return, multiple image
selection, original-source new tab, and an actual browser download with matching
bytes. Include a single-image link with modified-click navigation, a mixed
text/image link, multiple images sharing one link, a surrounding text link,
a rerender and a member selection reset. Browser assertions must exercise shipped CSS/JS and real image
loading; CSS-string assertions alone cannot prove containment.

Acceptance evidence: exact base/final head, file inventory, commands/results and
log paths, browser geometry/action results, concise synthetic desktop/mobile
captures if useful, any unrun checks, and whole-branch history conclusion
including **no migrations**. Ordinary packaged CI follows repository policy;
long unrelated checks need their own identified acceptance purpose. Lead owns
final acceptance and review/feature-publication sequencing.

## Package B — aitherdev deployment preparation (2026-12-11)

**Ready for lead release now.** User explicitly authorized deployment to this
machine through vpsfree-cz-configuration. No merge or lifecycle action is
authorized. This extends package A's earlier implementation-only boundary.
Owner: **implementer0**, with architect0 for technical clarification. Lead owns
machine reservation, activation drivers, acceptance and any later integration.
Host-output equality is a gate before activation, not before pin preparation.

### Established live lineage

- Application profile `/home/aither/.local/state/dev-workspaces/profile`
  selects generation 361:
  `/nix/store/hr9namcc40d0kjqf0mrgdwldqxgdrn9x-dev-workspace-0.2.0`.
  Its derivation is
  `/nix/store/qbvdqmizvw2krwdpmqb6i5f7lwgckl1y-dev-workspace-0.2.0.drv`;
  its runtime source `/nix/store/3kzfsmxa2pih57m24in2zx91gspwqa1g-source`
  matches all 1,219 archived tracked files at
  `eee5aab473ed08c86a7e6e27d9556b85da5ca816` exactly.
- Its composed workspace source is
  `/nix/store/50dcxipi0vwxb4a7m628nhgaq1hcznr8-source`. Its lock selects that
  same runtime and extension `39470c642bace7a09d25194aea30100575c5efe2`,
  `sha256-UIx+27RBpsrPky38nNG0GKTGvppCGqvkks8kauD9i5E=`. Compared with
  the registered workspace base, nontracking source differs only by a later
  note; package/configuration inputs agree.
- Both `/run/current-system` and `/nix/var/nix/profiles/system` resolve to
  `/nix/store/vgg27nhz4276gm838jr9qfnbgs1f314q-nixos-system-aitherdev-26.05.20261204.64ac961`.
  Workspace native selection resolves to
  `/nix/store/bw7sgyqydxn8694d5w1xxn89dj7ag7qs-codex-package-0.174.0/bin/codex`;
  system native selection resolves to
  `/nix/store/xn8ymkwyjcvr2cw3f9fjl148aandma6h-codex-package-0.174.0/bin/codex`.
  Preserve each respective exact closure; equal version strings are insufficient.
- Fresh remote defaults at investigation: runtime `eee5aab4`, configuration
  `8fa3f4eadb87be5a6a011d2ac14fb002b7ee991d`, workspace
  `243ad7910b6276bd56775b4ab130923b9cea75ba`. The reviewed/CI-green image head
  `c360567db432eb33fc7633094ec1f0e0489f7039` descends from the live runtime and
  changes only portal UI/tests/templates. No `flake.nix`, `flake.lock`, `nix/`
  or `libexec/` change exists. No runtime rebase, upgrade or peer composition is
  needed at this checkpoint. Recheck live selection before activation.

These facts come from live profile/store sources and registered repository
objects, without retaining peer-session content.

### Owned files and immediate preparation

Use the existing session-owned worktrees under
`worktrees/2026-12-10-chat-image-display/`, each on the session feature branch:

1. `vpsfree-cz-configuration` at base `8fa3f4ea`: only channel-owned generated
   runtime lock selection (`flake.lock`, plus channel metadata if its existing
   command writes any). In its Nix shell run:
   `confctl inputs channel set --commit dev-workspace devWorkspace c360567db432eb33fc7633094ec1f0e0489f7039`.
   The channel/role maps to input `devWorkspace`. Preserve generated commit
   history/message and unrelated channels. Implementer owns the already
   identified post-checkout hook environment repair, without bypassing hooks.
2. `workspace` at base `243ad7910`: change only the direct nested runtime URL
   `inputs.vpsfree-dev-workspace.inputs.dev-workspace.url` in `flake.nix` to
   the same exact runtime; generate `flake.lock` with
   `nix flake update vpsfree-dev-workspace/dev-workspace`.
   Preserve extension revision/hash, sibling inputs, follows relationships and
   site policy. Do not update the extension's own lock or configuration's
   independent llm-agents input.
3. Keep runtime feature head `c360567d` unchanged. One implementer owns both
   pin streams, their index/commit windows, checks and receipts. Other sessions'
   branches, resources and files remain read-only.

Run quick lock-graph comparison, applicable formatting/hooks and `git diff
--check`. Run the workspace's existing
`bin/check-dev-workspace-deployment --workspace-root WORKSPACE_WORKTREE --configuration-root CONFIGURATION_WORKTREE`.
Report complete unchanged transitive identities and exact committed heads.
Consolidate each pin stream into one final logical update. No migrations.
Lead accepts preparation and applies mandatory review policy before long builds;
mechanical dependency exemptions do not remove history/lineage assessment.
Do not delay these settled edits for host-output evaluation.

### Build, activation gate and recovery

After the review checkpoint, implementer prepares exact committed outputs and
evidence under the monitor skill: workspace composed `.#default` with a unique
session-owned registered GC-root out-link; configuration evaluation/build for
`cz.vpsfree/machines/aitherdev` through its Nix environment and confctl. Retain
complete source/lock identities, derivation and output paths, and host generation
metadata. Protect required old/new closures and record roots in the rollout
receipt. No live service or package selection is part of preparation.

Compare the candidate host output and relevant host/native/provider contracts
with the live system. If identical, explicitly record **application-only
activation**: keep both configuration/workspace pins for reproducible agreement,
but do not activate NixOS merely because a runtime pin changed. If host output
differs, explain the exact difference to lead before activation; no unrelated
system updates, native upgrade, reboot or maintenance window is implied. When
necessary and authorized, prepare/copy the exact confctl generation before the
machine claim, then lead runs ordinary dry activation and no-reboot switch with
configured auto-rollback and verifies both system paths before the application.

Lead acquires the schema-2 machine claim for repository
`vpsfree-cz-configuration`, selector `cz.vpsfree/machines/aitherdev`, adapter
`confctl`, after build/copy preparation. Verify the exact held claim and mapping
once for this committed batch. Expected logical identity is
`machine:github.com/vpsfreecz/vpsfree-cz-configuration:cz.vpsfree/machines/aitherdev`;
retain the installed legacy alias bridge. No repository merge claim is needed.

The portal remains user-profile owned. Lead runs the ordinary stable
`workspace-host switch --source WORKSPACE_WORKTREE` with exact session identity
and `DEV_WORKSPACE_CLAIM_ID`. Candidate and live native executable, launch
arguments/policies, reporting compatibility, child capacity, cluster/service
schemas and retained-state readers must satisfy normal live-switch checks.
This browser-only change supplies no reason to interrupt active threads or guest
processes, restart native daemons, select a provider or invoke maintenance.
If the checks refuse, preserve state and return the concrete gap to its owner.

System recovery retains the previous confctl generation/auto-rollback and checks
both live-system and system-profile identities. Application recovery is
**forward-only**: retry the same supported switch for its pending target or
prepare a corrected compatible package. Do not run workspace rollback, select an
older profile, erase a journal, reset clusters or invoke lifecycle helpers.
Package A's no-data-migration statement is unchanged; it does not override the
installed forward-only selection policy.

### Acceptance and evidence

Implementer returns committed pin heads, quick-check/review inputs, full semantic
input graph, rooted package/system outputs, host equality result and any remaining
activation blocker. Lead verifies the selected application package, portal and
router health, same native process/launch identity, ongoing conversation
continuity and installed image behavior (containment, expansion, raw/download)
without generating unrelated provider work. Keep exact commands/results and
source/output/claim identities in this session's rollout/review receipt, not the
configuration repository. Reuse unchanged package A evidence within its scope.

Deployment leaves feature branches unmerged. With no integration approval,
retain the deployed machine claim until deployment effects are settled and the
complete deployed lineage is integrated into approved remote defaults. Release
only after fresh remote proof and authoritative exact-claim checks, then verify
the released state. Neither deployment nor eventual release authorizes session
closure or cleanup.
