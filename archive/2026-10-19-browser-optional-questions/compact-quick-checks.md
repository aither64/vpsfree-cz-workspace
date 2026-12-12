# Quick verification

- All74 helper conversation/questions/paging/sync/refresh/upload Node contracts
  passed using runtime Nix Node. The missing/empty delivery-ID regression and
  exact pending-answer acknowledgement passed again after the final guard.
- Runtime TestShippedBrowserClientMatchesSessionAPI passed (1.027s test runtime),
  using go test -mod=readonly. New browser script and app JS syntax passed.
- git diff --check passed for changed sources and generated inputs.
- Configuration Overcommit Nixfmt and commit-message hooks passed; generated
  input history retained unmodified (existing width warnings only).
- bin/check-dev-workspace-deployment passed for runtime3137d749, preserving
  extension767dfd58 and Codex0.163.0. Runtime reordering preserved an identical
  complete final tree; complete source heads are compact-final-inventory.json.
- Longer rendered-browser and package checks wait for committed final review.

The legacy browser string draft is retained; structured fields are ignored if
an older client changes it. Existing uncertain attempt envelopes/IDs remain
exact. No migrations or native protocol changes.

Helper CI39427998580 passed at c4ccdc65. Runtime CI39428533196 is in progress
at3137d749; no superseded current-branch runs needed cancellation.
