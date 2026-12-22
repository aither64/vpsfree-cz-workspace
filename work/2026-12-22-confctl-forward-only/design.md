# Direct input ancestry checks

Use the logical names that root, machine and channel commands already select.
Resolve follows to the same target throughout an update. Check all names
selected by the invocation at each step and from baseline to final lock,
including explicit nested targets. A later update must preserve earlier
selected pins. Retain the complete diff and lock structure validation but
never fetch or compare unselected dependencies for ancestry. Keep rejection
of removed, redirected, diverged or unverifiable selected inputs. Keep
behind-only skips and the single atomic install. A parent advancing can
remove treefmt-nix, change sources or rewind unselected children.

Allow check-update to take input names after its flags. Without names,
compare direct root inputs so --all and existing root workflows still work.
Use the same explicit selection in the workflows that update a subset.
An unknown selection fails. Keep the final check strict for a behind pin.
Select the exact published confctl revision for the two configuration
flakes and five CI packages. Keep commit boundaries between generated
inputs and workflow changes. No other dependency refresh.

Run focused specs for skips, nested updates, aliases, direct removals,
the treefmt case and pre-push CLI. Check man generation and formatting.
Run the full Ruby suite and packaged CLI after independent review.
Test consumers against that same tool with representative lock comparisons,
lint changed workflows and check their imported actions. No workflow dispatch
or live-system writes. Pull requests and deployments are outside scope.
