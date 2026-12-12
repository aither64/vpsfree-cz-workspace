# Final verified source and consolidated pins

Source production behavior remains reviewed 8fce69b. Final source also contains
a separate one-line correction to a preexisting browser fixture: Operations has
autofocus, replacing the old assertion for Automatic archival. Chromium/Firefox
browser regression passed (23.993s). See test-review-supplement.md.

## dev-workspace
Base 3b5550fdb8724d886a2515dd535217d98a02f2e2
Head 536116139c2b9f65407c3906eba8a61538ac3233
536116139c2b9f65407c3906eba8a61538ac3233 test: match sidebar focus to the Operations entry
8fce69b882a3977c0473e150168200d728712d4d portal: dismiss restored-session notices without continuing work

## workspace
Base e99891bfed537293b417c316149367be741ac603
Head 48a53c7bfd81546c894e8b155b7c53c40bc15eb1
48a53c7bfd81546c894e8b155b7c53c40bc15eb1 inputs: select dismissible recovery notices
04bc7050edbb414bfad8a8ff4171f342a64e6780 workspace: establish archive fix conversation baseline
d99077fa152cc2eb2997382c75b52166448810ac workspace: initialize recovery notice ownership
fae29713fa4168cd00f4965454b3c69099170381 workspace: plan completed-session archive fix and rollout
3cf6a4082c1811cc8ccd89719a33da3d5b15c346 work: plan stale archive status recovery
0df836c1f722a2eb2696e21461e06667fc723bfc workspace: plan recovery notice dismissal
ca44b60055f922262afd53aa3ef20e333dd15e1a workspace: plan sensitive session support

## vpsfree-cz-configuration
Base c2fa9777e0c6a1fe52c6d6b24feb8dff9aeca645
Head 8b1832702f47369c31afff2898e7e8cb64a01596
8b1832702f47369c31afff2898e7e8cb64a01596 inputs: set devWorkspace to 53611613

One final pin remains per consumer. Superseded development pin commits were
consolidated before any deployment; generated configuration message now describes
3b5550fd..53611613 directly. No supported deployed consumer requires intermediates.
No migrations, no schema/protocol changes. Source feature and separate existing
fixture correction remain independently reviewable. Matching composition check
passes at 53611613. Assess general/history lanes and final pin dispositions;
prior production-source architecture/risk/scope conclusions remain valid.

All final worktrees are clean. Final source CI run 38600138005 is running;
previous source CI succeeded. Superseded pin branches were force-updated with
leases; they have no queued workflows to cancel.
