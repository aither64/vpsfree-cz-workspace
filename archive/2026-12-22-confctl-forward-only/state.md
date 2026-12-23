---
lifecycle: complete
---

# Direct forward-only checks

Merged and verified across all eight repositories. No deployment.
See [final outcome](#final-outcome).

Lead owns this threadless initiative. Original request applies the policy
only to refs touched by confctl. Follow-up approval in this chat is
“ok, then please update confctl in all its consumers in the workspace...
and merge it all”. This covers confctl and all seven consumer defaults
listed below. No deployment. See [plan](plan.md) and [brief](design.md).

- [x] Inventory consumers and verify existing behavior.
- [x] Implement selected input checks and regression coverage.
- [x] Update seven consumers, check exact pins and workflow scope.
- [x] Independent review, packaged CLI checks and feature publication.
- [x] Integration verification and final-head CI. See Terraform limitation below.
- [x] Integrate, verify each default and release temporary resources.

Use worktrees/2026-12-22-confctl-forward-only/<repository> and branch
2026-12-22-confctl-forward-only. Target master for confctl, haveapi,
terraform-provider-vpsadmin, vpsf-status, vpsfree-irc-bot,
vpsadminos-org-configuration and vpsfree-cz-configuration. Target staging
for vpsadminos. See portal.yml for initial bases. Current confctl base
404450cc62dbdf13a6ab99de7e9d7f4ba15332ad. Workspace inventory found five
CI package references and two root flake inputs. No confctl channel
owns either direct input. No other consumable pins found.

dev-session current unbound. New isolated session under administrative
recovery after invalid portal session preparation identity. Worktree add
registered this initiative, no team or retained lead. Initial confctl
post-checkout found stale Overcommit signature. Inspected configuration
and plugin, ran bundle check, signed and reran the hook in nix develop.

## Confctl review packet

Provider first. Complete confctl range 404450cc62dbdf13a6ab99de7e9d7f4ba15332ad
to c7362312df2edcf2a62f598a796b93817ff0b943. One commit
c736231 inputs: limit forward-only checks to selected inputs.
Full diff in the registered worktree via git diff 404450c c736231.
The Ruby policy, transaction, CLI, regression specs, CLI reference in
man/man8/confctl.8.md, operator guide docs/flake-inputs.md and Unreleased
entry describe one behavior. No obsolete steps, repeated pins or migrations.
Selection, acceptance and limits in [design](design.md). High risk because
the publishing CLI is shared. No roster, standalone installed reviewer
Sol xhigh, all four lanes. Inventory found the seven downstream users
in portal.yml at the recorded bases. The five packages and two configs
need a published provider to generate pins. Adoption is the next
deliverable with separate whole-branch review by the same reviewer.
HaveAPI, vpsfree-irc-bot and vpsf-status select nixpkgs, Terraform selects
vpsadmin, vpsadminos uses --all, both configuration workflows use channel
roles. Pass the selected names to check-update for every subset.

nix develop focused RSpec 162 passing. All 110 Ruby files clean in RuboCop,
50 tracked Nix files checked with nixfmt, md2man:man, diff check and hooks
passed. Captured and verified comparison. Recovered fresh consumer hooks
by checking the declared hooks and signing and rerunning post-checkout in
the repository shells. No hook bypass. No prior tracking identity conflict.

## Provider outcome and full integration review

Independent standalone /root/directreview (Sol xhigh) cleared all four lanes
on c736231. Addressed its sole advisory about selection errors exiting 1 in
the docs, amended before publication to 3684ea7. Inspected that small diff.
No recursive fallback. Push verified. Full suite 319 examples with zero
failures and two pending package specs, then both passed explicitly with
CONFCTL_BIN from the built package. Source and GitHub package resolve to
/nix/store/swkrw2555w7jzb3yyyxb9xsalva3dk88-confctl. Verified local roots
gcroots/cli and gcroots/remote on aitherdev during validation. No runtime
observer, native Luna/low utility for local provider checks. GitHub RSpec
51174456837 and RuboCop 51174456814 succeeded. Tests 51174456840 running.

Full series for the eight branches. Base after target, then each commit in
order. Review final diffs with git diff BASE HEAD in each registered tree.

```
confctl/master 404450cc62dbdf13a6ab99de7e9d7f4ba15332ad
  3684ea7746b3d5c930d6c2fad25336230b88be56 inputs: limit forward-only checks to selected inputs
haveapi/master d20bb51fe188b420168d296a68eb71539277f1ca
  0268d480e43f3d30af813edc26cddad01f756c57 ci: scope the final ancestry check to nixpkgs
terraform-provider-vpsadmin/master 3fe3e765003c7b90d46dadc6973d7491cef74273
  4bcba9a6b8583d0b5102762f0503a0fd2e49c7b1 ci: limit the update guard to the vpsadmin input
vpsadminos/staging d601e8811c88fb212f325b7e60aca1c13d061498
  3e9af5c5d116a81be4e01a545c1d8fafc46572f2 ci: limit flake update ancestry checks to root inputs
vpsf-status/master 4641c756aedd1720b24846f53dedcc7121c03393
  94bc983d6f1df9fd4a0a9c739b6dcf0cd56a36b1 Check only the selected Nixpkgs pin during updates
vpsfree-irc-bot/master 6dfeaf90ed438a813bd768fa76a425b5211c6031
  f4f8618f61209b8b388f3bc9bdf21e611214a153 Check only the selected Nixpkgs pin during updates
vpsadminos-org-configuration/master 00113cd10c65b20286621e9f2f2f62d293e222c3
  71b7e4c37a37e4291b7f221b447c25c2137713b7 inputs: set confctl to 3684ea77
  9073a3971668fdd72cd0a2881a79d37851b23817 ci: check the channel inputs selected for daily updates
vpsfree-cz-configuration/master 65be458e6bb5422e2bda69fa44924a40bc4ec571
  3f03dda3a006863d821704f18a9496ee8fb0591c inputs: set confctl to 3684ea77
  a0e00fad6919078723b3b7dfe3f01e2ffa6c71bf ci: check the channel inputs selected for daily updates
```

All clean. Verified comparisons. No obsolete history, follow-up fixes to
retain, repeated dependency streams, migrations, public state changes or
deployment. Each CI-only consumer needs its package, supported invocation
and matching operator docs together. Both configs keep a separate generated
confctl inputs set --commit before changing the workflow. Only confctl
rev, lastModified and narHash changed. No other updates. Selected the
latest compatible actions from upstream (checkout 7.0.1, cache 6.1.0,
install-nix-action 32.1.1), preserving major vs exact references.

High risk shared CLI contract, same independent reviewer, all lanes.
Acceptance in design.md. Review package behavior, subset scopes including
channel names, mixed versions and workflow safety. No CI dispatch, no
machine rollout. Reference for tool users in confctl man and flake-inputs,
linked at exact package revision from these operator and maintainer guides.
The two daily jobs are execution definitions using the config shell.

- haveapi .github/workflows/update-nixpkgs.yml selects nixpkgs, see doc/agent-instructions/development.md.
- terraform-provider-vpsadmin .github/workflows/update-vpsadmin-flake.yml selects vpsadmin, see README.md.
- vpsadminos .github/workflows/flake-update.yml selects all root inputs, see docs/operations/flake-updates.md.
- vpsf-status .github/workflows/update-dependencies.yml selects nixpkgs, see README.md.
- vpsfree-irc-bot .github/workflows/nixpkgs-update.yml selects nixpkgs, see README.md.
- vpsadminos-org-configuration .github/workflows/daily-update.yml selects nixpkgs vpsadminos.
- vpsfree-cz-configuration .github/workflows/daily-update.yml selects nixpkgsStable nixpkgsProduction nixpkgsStaging nixpkgsUnstable vpsadminosStaging vpsadminosOsStaging.

Quick verification passed on all seven with actionlint 1.7.12. Parsed the
committed final check arguments and ran them with the published package
and each real lock. On a temporary copy of the vpsFree lock, dropping both
references to treefmt-nix passed for llm-agents, failed with exit 3 when
selecting llm-agents/treefmt-nix explicitly. HaveAPI updater tests 13/13,
vpsf-status go fmt and go test ./..., git diff --check and applicable hooks
passed. No provider Go code changes. Integration verification follows review.

## Final review revision

The reviewer found that the Nix installer and CLI can be rolled back
independently. Split all five installer changes into their own commits on
the unpublished-to-default feature branches. No trees changed as verified
with git diff --exit-code for each old and new pair. Compared the exact
new portal endpoints. Hooks, actionlint, the seven invocations and the
removed-input regression passed again. This supersedes the earlier ranges
above for final review and integration. No migration or further pin streams.

```
confctl/master 404450cc62dbdf13a6ab99de7e9d7f4ba15332ad
  3684ea7746b3d5c930d6c2fad25336230b88be56 inputs: limit forward-only checks to selected inputs
haveapi/master d20bb51fe188b420168d296a68eb71539277f1ca
  09bf2472c0da3baf927dd2ba29dd03a057d62a91 ci: scope the final ancestry check to nixpkgs
  16d4ed015316320b1525fdd192f65c8366a6ea5a ci: use Nix installer v32 for dependency updates
terraform-provider-vpsadmin/master 3fe3e765003c7b90d46dadc6973d7491cef74273
  4bcba9a6b8583d0b5102762f0503a0fd2e49c7b1 ci: limit the update guard to the vpsadmin input
vpsadminos/staging d601e8811c88fb212f325b7e60aca1c13d061498
  3796efff4348d4349d817c30ecf803abba47cd09 ci: limit flake update ancestry checks to root inputs
  ae9de0c557189b6c3c95c9464cfc9cd60878433d ci: use Nix installer v32 for dependency updates
vpsf-status/master 4641c756aedd1720b24846f53dedcc7121c03393
  aec6b78447d4fbff19da75f69494d43d0b7d34fc Check only the selected Nixpkgs pin during updates
  e708e5ca48577eef2f2de5e361111a6f9f1e62ee Use Nix installer v32 for dependency updates
vpsfree-irc-bot/master 6dfeaf90ed438a813bd768fa76a425b5211c6031
  f8577db5b3c0559236fa98716bea5b81ec820b90 Check only the selected Nixpkgs pin during updates
  162f3c3e6af5dd21552a4c11f75c88dd06469161 Use Nix installer v32 for dependency updates
vpsadminos-org-configuration/master 00113cd10c65b20286621e9f2f2f62d293e222c3
  71b7e4c37a37e4291b7f221b447c25c2137713b7 inputs: set confctl to 3684ea77
  23cb2c60dcc8f9612f26561885293bc3d8e3f4be ci: check the channel inputs selected for daily updates
  2bb4c2c88277a678f874094e3402738a8102b0d4 ci: use Nix installer v32 for dependency updates
vpsfree-cz-configuration/master 65be458e6bb5422e2bda69fa44924a40bc4ec571
  3f03dda3a006863d821704f18a9496ee8fb0591c inputs: set confctl to 3684ea77
  a0e00fad6919078723b3b7dfe3f01e2ffa6c71bf ci: check the channel inputs selected for daily updates
```

## Review outcome and verification in progress

The same standalone reviewer cleared the 15-commit series across all
four lanes. Final diff and complete history reviewed. The installer split
resolves the history concern. No Blocking or Important issues, superseded
changes or migrations. Accepted the advisory that the man page groups
exit 1 failures generically. The pinned guide explicitly identifies
unknown and redirected selections and both errors stop publication.

vpsadminos-org-configuration master advanced from 00113cd to
31f08cdbd5e4756f4903824ca8e1be8a429ae0fc. Inspected the one restricted
publisher entry for int.cache. It affects neither update behavior nor the
tool and workflow tests. Clean rebase. Git range-diff marked all three
patches equal. New series d0eb349, 055a638,
0ca06226e7542fd8ee25d41bba169f9bb55871bf. Checked the unchanged workflow
and lock bytes, actionlint, diff check and both input names in the shell.
Updated the target checkout. Approval and review carry over unchanged.
Recaptured the new portal comparison and verified all final feature pushes.

The packaged binary also passed a real github input exercise. From a clean
scratch checkout, confctl inputs set pinned one input at 3684ea7, ahead
of tracked master 404450c. A second input started at 03c69d9. Updating
both with --forward-only skipped the first and took the second to 404450c.
The final check accepted that result and rejected a rollback with exit 3.
A preliminary git+file fixture separately demonstrated rejection of a
dirty index and a changed locked Git ref attribute. The configured GitHub
Nixpkgs inputs use original.ref and have no locked.ref attribute. Generic
Git source identity rules remain unchanged.

On aitherdev the native /root/guardintegration watcher owns the focused
Terraform workflows VM test at 4bcba9a. Log tf-test.log and disposable
state tf-state under this record. The selected installed catalog has digest
150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a,
verification utility dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43
(gpt-6-luna low). No runtime monitor tool. Tests and verification only.

## Integration evidence

Final-head GitHub Actions attempt 1 passed for HaveAPI server Ruby
RSpec 51176557906, performance 51176558201 and IRC RSpec 51176616037.
No push runs selected by paths for the other five consumer tips.

Terraform ./test-runner.sh test workflows exited 1 before VM boot after
144s. Detailed log in tf-state/os-test-workflows-45b34f16/test-runner.log.
Nix reported a fixed-output mismatch for nokogiri-1.19.7.gem. Checked the
official RubyGems release metadata. Pinned vpsAdmin 0287a7672 contains
the aarch64-linux-gnu checksum 8f5e15d2... in packages/api/gemset.nix
introduced by 25a77f880, while the platform-neutral gem Nix fetched
matches the published ruby checksum abe94507... . Upstream 13462e3d1
still has that same entry. The provider flake, lock, code, tests and
runner are unchanged against master 3fe3e76. The VM test does not run
the update job or use its separate confctl package. No kernel compilation,
hash override, unrelated dependency update or repeated failed run.
Use the actual updater and final gate in a disposable checkout to cover the
affected behavior. Full VM test remains blocked by this upstream mismatch.

Confirmed by evaluating .#tests.x86_64-linux.workflows.drvPath in a
detached, clean checkout of Terraform master 3fe3e76. Its baseline
pki8yc1jxgzrmmbcb11z7201pwlss3zf-os-test-workflows.json.drv includes
the exact same wrsyrxar4jdjdd119kv1w87wkvyndkqf-nokogiri-1.19.7.gem.drv
in nix-store --query --requisites. The job cannot exercise the changed
code. Keep this failure attributed to the pinned upstream and validate
the changed commands directly. No out-of-scope change to vpsAdmin.

The native /root/guardlive watcher has the same installed utility policy,
fresh for this batch. The runtime-ci monitor is unavailable and the local
watcher slot occupied. Lead checks existing GitHub results in bounded reads.

Live regression passed. In an isolated checkout of a two-input GitHub
flake the release-26.11 manual pin 6db0a410 was 214 commits ahead of
nixos-26.11 1fbe61b5. The packaged CLI skipped the older candidate,
retained the original nixos-26.11 ref, advanced the independent second
input and passed check-update. Forcing the downgrade in that final check
returned 3 as expected. Actual Terraform tools/update-vpsadmin-flake-input.sh
and the exact final command in a throwaway copy of 4bcba9a advanced vpsadmin
0287a7672 to 13462e3d1 and passed. Logs channel.log, terraform-update.log.
No fixture commits were pushed. The CI package change affects no VM inputs.
Only the confctl CI tests remain before integration.

## Pre-merge history check

Re-fetched each target and verified the current complete 15-commit
series and final diffs against independent review, including the equivalent
org configuration rebase. No obsolete steps or duplicate updates, one
final tool revision per consumer, no migrations. All eight comparisons
captured and verified at these bases and heads. Approval above applies.

- confctl/master 404450cc62dbdf13a6ab99de7e9d7f4ba15332ad to 3684ea7746b3d5c930d6c2fad25336230b88be56
- haveapi/master d20bb51fe188b420168d296a68eb71539277f1ca to 16d4ed015316320b1525fdd192f65c8366a6ea5a
- terraform-provider-vpsadmin/master 3fe3e765003c7b90d46dadc6973d7491cef74273 to 4bcba9a6b8583d0b5102762f0503a0fd2e49c7b1
- vpsadminos/staging d601e8811c88fb212f325b7e60aca1c13d061498 to ae9de0c557189b6c3c95c9464cfc9cd60878433d
- vpsf-status/master 4641c756aedd1720b24846f53dedcc7121c03393 to e708e5ca48577eef2f2de5e361111a6f9f1e62ee
- vpsfree-irc-bot/master 6dfeaf90ed438a813bd768fa76a425b5211c6031 to 162f3c3e6af5dd21552a4c11f75c88dd06469161
- vpsadminos-org-configuration/master 31f08cdbd5e4756f4903824ca8e1be8a429ae0fc to 0ca06226e7542fd8ee25d41bba169f9bb55871bf
- vpsfree-cz-configuration/master 65be458e6bb5422e2bda69fa44924a40bc4ec571 to a0e00fad6919078723b3b7dfe3f01e2ffa6c71bf

Confctl Tests 51174456840 attempt 1 passed on 3684ea7. All selected feature CI passed. Proceed with approved fast-forwards.

Verified normal SSH fast-forwards and released merge claims for confctl,
HaveAPI and Terraform master and vpsAdminOS staging at the checked heads
above. Removed these four temporary merge checkouts. Remaining integrations
are vpsf-status, vpsfree-irc-bot and the two configurations.

## Final outcome

All eight repositories merged by fast-forward with successful SSH push,
remote proof and separate released claims. Re-fetched all eight defaults
after the last merge. Each exactly matched its pre-merge head listed above,
including org configuration 0ca0622. Verified the CLI in confctl/master
and all five CI and two configuration pins at 3684ea7 against the remote
default contents. Feature refs and clean registered worktrees retained.
Removed all eight detached integration checkouts, fixture repositories and
both registered package links. Terraform created no VM disks. Only small
diagnostic logs remain. No rollout or scheduled workflow dispatch.

All selected feature checks passed at those exact SHAs except for the
separate upstream Terraform VM dependency issue documented above.
Master push duplicates already passed for confctl Ruby and lint, HaveAPI
Ruby and IRC Ruby. Confctl Tests 51180421324 and HaveAPI performance
51180577540 were running at the last observation on identical commits
already successful in 51174456840 and 51176558201. They were left intact
as ordinary default-branch automation. No session-owned checks remain.
No manual pin changes or further integration work pending.
