# H1 independent committed-unit review

Retained reviewer0 (gpt-6-astra/xhigh/read_only) reviewed all four lanes at
bbde13f..dbdaec58. One Important and two Advisory findings; no Blocking finding.
This is bounded-unit review, not final inherited branch or product readiness.
The complete native report was delivered in the lead conversation.

| Finding | Severity / lanes | Required disposition |
| --- | --- | --- |
| H1-F1 | Important; general, risk | Correct case-insensitive segmented long-option matching and bash completion, preserving exact-match precedence, ambiguity/order and opaque values. --PROFILE and --d-g are source-supported, but literal HasPrefix rejects them. |
| H1-F2 | Advisory; coverage | Replace named CE36 standalone -- with the accepted valid profile/action plus final -- success case; retain standalone -- as separately named extra. |
| H1-F3 | Advisory; docs, risk | Add discoverable carrier-guide explanation of selected diagnostic differences, package-query policy, sequential callback failure and irreversible generation deletion. |

Reviewer source references: main.go73/114–123; main_test.go128/151–152;
docs/carrier.md125–138. Pinned Ruby3.4.9 optparse.rb has SHA256
4f480370a8f6158d80c957d5ed381808c86285adff10de287221e3c97fa0ed90;
Completion.regexp/complete(:long,..,true) establishes the finite matcher issue.
These are static source findings, not fresh original executions.

Lead accepts all three for correction. The concrete omitted Zsh name difference
is also source-dispositioned: omitted name is empty, not argv0 basename; explicit
names remain unchanged. Its finite tests remain source-backed, not observed
parity. Version=PKG's already accepted unknown-version policy is unchanged.
Implementer4 owns narrow fixes while preserving disjoint H2 work. Parent will
verify directly under the skill's narrow-fix rule; no automatic full rerun.

Architecture/scope: no separate findings. Local parser/action seam and direct
Start/Wait are proportionate; no core/SDK/runner framework. Package/module and
callback binding are coherent. Literal argv and surviving first effects follow
the intended interface. Actual nix.rb/generation-host/carrier consumers inspected.

History: one coherent four-file commit, no obsolete H1 iteration, repeated
update streams or migrations. Deliberately retained original Ruby/old closures
are supported history, not Go fallback. Complete inherited rewrite history still
needs final whole-product review.

Reviewer independently rebound delivery.json/final.diff and four source blobs;
quick check receipts and normal hook failures/re-sign/success were inspected.
H1 owners were exact at delivery; unrelated H2 paths became dirty during review,
so final whole-worktree cleanliness was not certified. Native reviewer0 thread
01a12199-a802-7142-b4ea-972500f82470/current/roster match; no overrides/nested agents.

Remaining gates: actual machine package/build/installed targets, all57 unchanged
candidate comparisons with explicit approved mismatches, mixed helper versions,
native signals/TTY/pager and unusual parser/encoding/spawn domains. Go1.26.5
quick checks do not prove independent1.23 execution. I2 and full47 stay unchanged.
No long integration starts until the Important finding is resolved.

## Corrected H1 verified by lead

The corrected unit is `ce15a6c40952cee32f80dd23198bd456096af827`, tree
`4c1f5d4fdcefe4db9b4b97f16cf87d3724b39f3c`, in the isolated
`confctl-carrier-h1-fix` worktree. Its complete bbde13f series is one coherent
five-path commit. The new carrier guide accompanies the same executable/module/
package unit; the remaining four owners retain their purpose. The old dbdaec58
ref remains available, but final integration will use corrected H1 once.

Lead inspected the exact narrow dbdaec58-to-ce15 diff: escaped anchored
word-segment matching, long case folding, exact-match precedence, declaration
order and opaque option values; requested action/completion cases; valid CE36
trailing terminator and separate standalone case; omitted/empty/supplied Zsh
names; and exact accepted guide prose. H1-F1/F2/F3 are resolved by these fixes.
This is direct remediation verification under mandatory review step 9, not a
new independent review or an expansion of its conclusions.

Lead rebound all five disk/committed files, the complete 33966-byte native diff
(SHA256 e93a74ad68b3ad8e9513f713d33efd4b765744045288c24a6b23c3e73bc1619d),
and the 21486-byte delivery.json
(SHA256287334af1cdd9eb4c3c6ceeff1cf0fac5d0541a95c1b21ec7ea1f8093e5cad23).
Quick-test raw output reports carrier-env0.121s; test, vet, Go/Nix formatting,
staged whitespace and ordinary pre-commit/commit-msg status records are zero.
The isolated worktree is clean. H2's old index still matches its retained hash;
all transfer guard records are zero. Hooks had no tracked unstaged differences
and therefore did not select the framework's stash/reset branch.

Only the three old H1 remediation worktree paths may now be restored to their
exact dbdaec58 preimages, with H2's six files/index protected. That restoration
is assigned to implementer4, followed by H2's own ordinary six-path commit.
No repository-wide reset/stash/clean, hook bypass, package verification or
production action follows from this reconciliation. Original residual gates
above remain unchanged.
