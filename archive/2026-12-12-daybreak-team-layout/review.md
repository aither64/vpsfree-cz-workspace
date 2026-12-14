# Final review of manual Daybreak settings

The operator requested an explanation and a fix for missing individual
Daybreak controls on idle subscription workers, and asked for the two bulk
controls below the member list. The session at issue was inspected read-only.
Use disposable data. Verify idle-worker identity and admission, actual native
idle and entitlement checks, pending model and original-input protection,
no implicit execution, and UI consistency with existing settings and errors.

| Repository | Base | Head and disposition |
| --- | --- | --- |
| dev-workspace | 74aeec7311fc6829e64ac2f2bfe549753e8a3e82 | c1ea108c separates the layout request, then 37a10f0c724a0cb521cd17ce96bd1cfe0715c444 fixes settings with tests and operator copy |
| workspace | 49ee2596cba73f36ab7be965f950431cdacfe242 | 7003581a11887124a34f17239a869c7732b5974f selects the published runtime |
| vpsfree-cz-configuration | b6f0f6d1316b21b84a568b8e0c1224caaeac4576 | 31c27b7645cb01ba748e7ffc95749406363e217d selects the matching host input through confctl |

All worktrees are under worktrees/2026-12-12-daybreak-team-layout. Inspect each
complete base..head series and diff there. No new migrations. There is one
selection per consumer with no superseded changes. Existing native metadata
owns the preference. The common browser interface is shared between the
composer and Team dialog. The component and its Codex dependency keep their
existing protocol. Host and application deploy from their usual separate
generations. No retry or model-routing change is requested. The source-owned
machine and profile rollback procedures apply. Treat the local operator as
trusted and preserve remote callers' validation and scoped execution rules.

The settings/placement how-to for operators is dev-workspace/docs/codex-providers.md.
Session records own release evidence. No host configuration behavior changes.
Quick checks passed for the focused Go settings group, JS parsing, whole
range whitespace, and cross-repository deployment contract. The isolated
0.175.0 runtime kept model, effort and notLoaded status after each on/off
write, and produced no inference request. The earlier unsubscribe-only fixture
kept its thread loaded, so the verified test restarts the isolated process
using the original socket pathname and submission database.

Assess all general, architecture, scope and risk/compatibility lanes. The
setting is metadata-only but the boundary affects access to retained workers
and a deployment. Status checks do not add polling. Browser eligibility is
only for display; backend admission owns writes. The saved model must match
the applied model for enabling. The new actions retain source identity for
bulk updates. Independent reviewer uses the installed delegated reviewer's
gpt-6.2-sol/xhigh, as this threadless initiative has no retained roster.

## Follow-up after review

The prior reviewed heads were f36d5931, 420952de and 1db7e556. Folded the
corrections into the corresponding runtime commit and regenerated one pin
per consumer. A member enable now validates the roster model under the
existing member lock. Deferred settings and pending inputs retain their
checks. A passive fallback read preserves the displayed member pair.
Turning off a confirmed flag is possible before a new model takes effect.
A failed write triggers a fresh settings read. Bulk enable detects a
known mismatch even when the flag is already on. Updated the provider how-to
and corrected forward recovery in the plan. There are no migrations or
changes to provider routing, execution admission or retry.

Focused Go settings tests, JS syntax, diff checks and the cross-project pin
contract passed. The added Team browser regression exercises retained roster
display, bulk count, disabling with a pending model, and a rejected write.
Full browser and artifact checks follow this focused review.

The next revision also uses the roster for both retained member transcript
projections and ignores an obsolete deferred member model on enable. Leads
use their own deferred model. A retained lead row is seeded with that saved
pair, and the worker-provider snapshot rejects an incomplete lead projection.
The on/off controls still compare against native metadata without activation.
The snapshot adds one local bounded deferred-settings file lookup for a lead
and none for each additional team member. No extra native RPC, transcript
load or polling loop is introduced by this projection. Regression checks
cover the roster switching back to the applied model and a pending lead model
in the Team row, dialog and bulk counts. The focused Go tests passed.

At ce158d67 the provider adapter is byte-identical to the master baseline.
Its response keeps the applied model and all provider reads, writes and
receipts retain their deployed semantics. The Team template marks the
deferred selection so provider display updates cannot replace it. The model
dialog consumes the Codex saved pair and uses the applied pair for comparing
Daybreak eligibility. Pi retains its behavior. Only an eligible lead page
projection with retained settings adds a bounded local read. The new Go test
also checks the applied provider response. The full Team Playwright case
passed at ce158d67 in 38.47 seconds. The earlier failed assertion had left
the architect enabled in the fixture after the lead bulk-action exercise.
The corrected fixture disables the team with its normal UI action before
checking a subsequent unavailable-provider scenario.

Reviewer review_idle_settings accepted ce158d67, 57ad0e4c and b09bbcb6
with no Blocking or Important findings. After formatting, the sole source
difference in 37a10f0c is gofmt whitespace on one boolean field declaration.
git diff -w ce158d67..37a10f0c is empty. The held-settings and provider
projection checks and JavaScript syntax passed again. Regenerated the single
consumer pins; the final deployment contract passed. The browser check
uses the same byte-identical browser code and fixture.
