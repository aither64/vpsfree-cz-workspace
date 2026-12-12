# Compact optional-question and refresh review

No Blocking or Important findings. Three Advisory findings remain. The general,
architecture/repetition, scope/proportionality and risk/compatibility lanes are
complete for the exact commits below. Record the disposition of the advisories
before proceeding with the planned browser/package verification.

Reviewer: `/root/optional_questions_review`; retained model `gpt-6-astra`,
reasoning effort `xhigh`; native thread
`01a155d6-4c16-78e1-b66a-e7b1ff13457e`. The shell's `CODEX_THREAD_ID` matches
the previously validated settings in `naming-reviewer-settings.json`. I remained
independent and followed the mandatory-change-review skill and all four lane
references, with applicable workspace and repository guidance.

## Findings

### CQ-1 — Advisory: final-question removal drops keyboard focus

General lane; codex-web `c4ccdc65`,
`conversation/assets/questions.js:281` and `:293`.

When a user dismisses or submits the last pinned question, its section is removed
and the panel is hidden. The focus-restoration branch explicitly requires the
container to remain visible, so it cannot provide a destination in this case.
Keyboard focus is left on the document instead of a nearby usable control.
This misses the design's requirement to keep focus local when a focused question
disappears.

Capture whether the disappearing panel owns focus before updating/removing its
controls, then use a consumer-supplied nearby destination, such as the ordinary
composer, when the panel becomes empty. Keep the existing rule against moving
focus from an unrelated control. Add a rendered-browser assertion for submitting
or dismissing the final question while using the keyboard. The current browser
script checks that the panel disappears but does not check the resulting focus.

### CQ-2 — Advisory: simultaneous removals can skip the next question

General lane; codex-web `c4ccdc65`,
`conversation/assets/questions.js:271` and `:277`.

The fallback selects the old numeric index from the new pending list. With
previous IDs `[A, B, C, D]` and current question `B`, a transcript refresh that
removes both `A` and `B` leaves `[C, D]` and selects `D`. The specified next
surviving neighbor is `C`. Multiple external answers can arrive in one snapshot,
so this can occur without a local batch-submission feature.

Find the next surviving ID in the previous ordering, then the previous survivor,
before falling back to a newly arrived question. Cover simultaneous removals in
the carousel regression. The ordinary single-answer path already advances
correctly.

### CQ-3 — Advisory: consolidated configuration changelog has the wrong base

General/history lane; vpsfree-cz-configuration commit
`fcf64d1e122c6c6e96175ec6b3330f35f0ffac94`.

The final commit message says `devWorkspace: d68f88aa -> 3137d749`, but its
parent's lock selects `6ab3b48f`. It retains the last intermediate update's
changelog after consolidating the full input stream. The lock itself is correct.
This description understates the source change represented by the final commit
and omits the intermediate upstream history from the actual base.

Make a concise semantic correction to the generated changelog using the actual
`6ab3b48f..3137d749` range. Keep the separately recorded deployed `d68f88aa`
identity in rollout evidence. This is a description correction, not a request
to retain redundant input commits.

## Reviewed ranges and consumers

| Repository | Base | Head |
| --- | --- | --- |
| codex-web | `c064ce09cfcea8d8af6bf676635a53cd823f772c` | `c4ccdc652705feed42884eaa9a064794f632ab2c` |
| dev-workspace | `ea3f9d36397e8c2c846bd456e51385d73a3a358a` | `3137d74956d26c014d55dd5353ba22a921954886` |
| workspace | `650495d6bea856c75c5d717526c9a888f7f2fcf6` | `cd3b66712b2895eae3fca5b536d365923f933459` |
| vpsfree-cz-configuration | `6e79db5ab5e3b4e35ba3db1c1c8b94c4b833abd2` | `fcf64d1e122c6c6e96175ec6b3330f35f0ffac94` |

I independently checked actual heads, merge bases, clean project worktrees,
complete series and final diffs against `compact-final-inventory.json` and its
diff artifacts. All match. I assessed the complete branch changes using the
earlier source review plus direct comparison and inspection of the new changes;
the history conclusion is not limited to the latest commits.

codex-web owns question metadata/reply framing, the shared controller, draft
state and both form renderings. Its mounted conversation and the portal both
consume `createAsyncQuestions`. The portal retains its existing authorized
message/acknowledgement adapter, target check and ordinary composer.
The receipt cross changes presentation and its accessible label; storage-first
dismissal, immutable retry identity and receipt retirement remain intact.

The refresh repair requires a nonempty incoming client ID and a real attempt
with that exact ID before reading the saved answer or acknowledging it.
Ordinary digest-bearing messages with absent IDs can no longer select an absent
question attempt and abort transcript rendering. The focused regression also
checks empty/unrelated IDs and a genuine matching acknowledgement.

Radio groups have distinct names per view. Selection and note are shared across
inline/pinned forms; selection alone does not send. The composed draft retains
the selected label and trimmed note separated by a blank line. Other removes the
label while retaining the note. Panel expansion and navigation do not submit or
discard drafts, and new arrivals preserve the current question and collapsed
state. The two removal edge cases above are the remaining presentation gaps.

## Architecture, scope and compatibility

The redesign stays in the existing shared controller; the portal does not
duplicate question policy or add a second answer transport. No new generalized
framework, server API or native RPC is introduced. The extra panel state has a
current consumer and a bounded presentation role.

Browser schema 1 continues to store the complete composed string. Structured
choice/note fields are used only when their composition agrees with that string
and the choice is valid for the question; an older browser's changed string
therefore becomes free text. Pending attempt IDs, exact message envelopes and
answer strings remain immutable across retries. New-attempt persistence still
precedes network effects, and uncertain failures retain the original attempt.

Remote input remains text-rendered and uses the existing origin, target,
authorization and message-size boundaries. No private prompt or credential was
needed for review. Native Codex stays 0.163.0, and the earlier naming isolation,
provider routing and archive recovery behavior is preserved.

Helper imports and portal asset query versions advance coherently. The helper
reference and portal guide describe the new controls and persistent dismissal
in their owning projects. The plan's compact-question section explicitly
supersedes the original immediate-send interaction.

## Whole-branch history, pins and migrations

The helper has four logical commits: original question protocol/controller
support, utility provider selection, the observed delivery-ID regression repair,
and the requested compact presentation. The original support remains necessary;
the separately deployed earlier interaction is preserved by the source lineage,
while the final tree exposes the new behavior without an obsolete UI path.
The regression repair and new interaction are independently understandable.
There is no abandoned implementation or superseded fixup retained solely for
an unconsumed branch iteration.

The runtime has one final helper input/module/vendor update `7262017`, followed
by question integration `0093455`, archive repair `22cd727`, naming `a04ae23`,
and the compact integration/receipt change `3137d74`. Range-diff against the
deployed `d68f88aa` confirms that archive and naming patches are identical.
The original question integration loses only its relocated dependency files.
The narrow naming test-log correction is included in that deployed naming patch
and was inspected; it returns route IDs from complete guest-side records without
weakening the provider assertions.

The reconstructed runtime tree exactly equals retained
`2026-10-19-browser-optional-questions-before-compact-history` at `00d43f13`
(tree `4e6148db952d14269353f2aa03d5b5553651576d`).
The deployed `d68f88aa` remains reachable through that published retained ref.
Workspace `b0312c87` and configuration `e2013704` have their own local and
origin-tracking `*-before-compact` refs. Deployed provenance is preserved
without keeping repeated pin commits in the final series.

Repeated dependency streams are consolidated. Only codex-web changes in the
runtime lock. Workspace and configuration each have one final runtime update;
only their runtime and transitive helper nodes change. Both select runtime
`3137d749` with `sha256-IXyN9aQA0ElrBTWo/AOEqjuM825f/XmHxMM2K2VMZjo=`.
All helper locks select `c4ccdc65`, matching Go pseudo-version
`v0.0.0-20261020130918-c4ccdc652705`. The workspace extension remains
`767dfd58`. There is no redundant retained pin stream; CQ-3 concerns only its
final commit description.

**No migrations.** The complete branches add no database or on-disk format
migration, native protocol-schema migration, preparation-record migration,
archive-journal migration or cleanup-sidecar migration. Optional browser
choice/note fields preserve schema 1 and its complete-string draft. There is
no merged, released, deployed or externally consumed migration version requiring
an intermediate branch schema.

## Verification limits and next action

The packet reports 74 passing helper browser contracts, focused runtime
contract checks, JavaScript syntax, hooks, whitespace and matching deployment
checks. I inspected the tests and did not execute them. The expanded Playwright
script covers repeated digest-only snapshots, ordinary receipt/status recovery,
combined/custom answers, mirrored drafts, navigation, collapse/reload,
older-browser draft edits, retry identity and mobile width. The existing receipt
recovery script now uses the cross's accessible label.

Rendered-browser and final package verification remain outstanding. The current
browser script does not cover the two removal edge cases in CQ-1/CQ-2 or replace
the required final rendered verification. The reported helper CI result does
not establish runtime package or deployment success.

Next: record or resolve the three advisories, run the planned browser/package
checks, and continue the authorized system-then-profile rollout with the exact
matching sources. Integration still requires the separate user direction.
Only this review report was written; no source, session, worktree, deployment
or other initiative was mutated, and no nested agent was launched.
