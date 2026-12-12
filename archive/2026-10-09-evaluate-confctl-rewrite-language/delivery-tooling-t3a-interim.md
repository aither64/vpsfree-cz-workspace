# Reviewer2 interim T3a report

Received directly from retained reviewer2 during new final438ca6e review.
This report is verbatim; full final review remains pending.

New Important finding T3a (general/risk) at immutable 438ca6e / owning cb0585ad: internal/hookcheck/runner.go:616–623 gates the new semantic callback only on s.selected. Capture builds that set with git diff --diff-filter=ACMR at index.go:187 and parseDestinations retains only rename/copy destinations. Consequently a commit consisting only of deleting go.sum/go.mod (root or extensions), renaming a manifest away to a non-Go name, or a manifest type change can skip preflightGoModules entirely and return success with the old trusted manifest binding. This breaks the new exact-presence/changed-manifests refusal contract; matchGoFile would reject, but is never reached. The callback tests stage additions/edits in an initial fixture, and absence/type tests call checkGo directly, so neither covers end-to-end trigger selection for these statuses. Please make the finite four-manifest trigger account for removal/rename-source/type changes without forcing deleted files through ordinary formatters, and add a disposable existing-HEAD regression proving these changes reach refusal before any semantic child. No runtime executed. Continuing the new final-head review; all other conclusions pending.

Lead disposition: accepted Important; implementer5 owns narrow correction.
Prefer existing validated HEAD and Entries for finite manifest disappearance/type
trigger, retaining selected regular edits; no context schema or deleted formatter.
