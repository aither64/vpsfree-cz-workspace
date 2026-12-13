# Review of input-only push filtering

## Initial review before repository patterns

This packet records the earlier exact-name implementation. The user
subsequently requested one wildcard covering all selected repositories.
The successor ranges and fresh verification are recorded below when ready.

The user asked for a generic bot option and a site rule that keeps
`#vpsfree` silent for pushes containing only flake input updates, regardless
of author. The rule applies to the three monitored repositories with a
root `flake.lock`. See [plan.md](plan.md), [design.md](design.md) and
[state.md](state.md).

## Review scope

- Both worktrees are under `worktrees/2026-12-12-ignore-input-only-pushes/`
  on the branch of that name.
- Bot base `756a0edc61e04e5888e1c71f3fc73d934adb9c40`. Initial
  review candidate `dbbb910f30df6481124d9310b9ede68b7c1a1296`
  is one commit, `github: suppress pushes that only modify a configured path`.
  The provider code, regression tests and operator docs describe one feature.
- Site base `520534cf45f4997c3fbc6471cbed64c62c502378`. Review the
  complete series through `72ef66eec259b00f792dd5eb44e90dab85fcff5f`.
  `3a834329b732ebe788a74af2950a4c0e4360a6cd` pins the bot revision
  and hash. `72ef66eec259b00f792dd5eb44e90dab85fcff5f` enables the
  rule on the three repositories. The package can be upgraded independently
  and the rule needs that upgrade.
- The provider owns `github_webhook.channels.*.ignore_pushes_modifying_only`.
  The site Nix module generates the consumer JSON for the bot in
  `cz.vpsfree/containers/int.vpsfbot`. Legacy per-channel repository lists
  and hashes without the option must continue working. The current bot
  package ignores unknown channel keys. Upgrade or roll back the site
  configuration and package together. The site's previous bot pin
  `94ac4eb5a7caf0456fff7df86a44cae198463276` predates dependency
  updates already on the bot default. Its webhook files match the bot
  base. Verify the bundled gems with the exact source pin in the site build.
- The new filter runs before the existing author filter and uses all
  original commits. Other changes, incomplete change lists, empty pushes
  and ref lifecycle events must go through the previous policy. A
  qualifying event must skip IRC notices and channel archive writes for the
  configured channel only. A hand-written lock-only update qualifies.
- No migration or persisted-state format change. No intermediate
  revisions or obsolete feature paths. The site source pin prepares the
  one bot revision needed by its settings. No changes to inputs outside
  that pin.

## Documentation and checks

- Operators configuring webhooks find the option in the bot README's
  GitHub notifications section and in `dist/config.yml.sample`. The two
  examples describe the same schema and path-based behavior. The concrete
  site rule lives in the instance configuration. The individual rollout
  and rollback are described in [design.md](design.md).
- Bot checks at the listed head passed. `nix develop -c bundle exec rspec`
  ran 184 examples. RuboCop checked 63 files. The focused set ran 104
  examples. The sample YAML loaded and normalized its rule. The signed VM
  scenario passed Nix formatting, Nix parse and evaluated Ruby syntax.
  Overcommit passed at commit time.
- The site author compared the Nix-evaluated route with its base. The
  exact three-entry mapping was the only change. The existing pinned
  source hashes for two known revisions matched locally extracted Git
  archive trees. The prepared hash for the new bot source is
  `sha256-RZV4fM9G2z5FTHoZMoIInJUc/6mfBUlV1pdjf4BLo/U=`.
  Both commits passed the Nixfmt and commit-message hooks. The two
  modified files passed Nix formatting and parse checks, the final range
  passed `git diff --check`, and targeted Nix evaluation verified that
  only the source revision and hash changed in the package fetch.
  The post-review checks are the signed VM scenario and the bot machine
  build after comparison with the published bot archive. Activation is
  outside this implementation run.

Review the general, architecture and repetition, scope and proportionality,
and risk and compatibility lanes. The cross-repository configuration and
rollout order warrant high risk classification. The retained independent
reviewer is `reviewer0`, GPT-6.2 Sol with xhigh effort.

The initial review found no blocking or important issues. Its advisory
asked the README to mention incomplete commit lists explicitly. The site
build for the initial range succeeded. The signed integration workflow and
host build must test the new wildcard revision before delivery.

## Wildcard revision

The user replaced the explicit map with `"*/*" = "flake.lock"` under
`#vpsfree`, so future repository additions inherit the rule. The package
owns Ruby repository glob matching with `File::FNM_PATHNAME` and
`File::FNM_DOTMATCH`. The selection gate, exact file match and webhook
completeness guard still apply. One entry must match the repository and
the entire push. Overlapping repository patterns do not combine paths.
The [design](design.md) defines acceptance.

- Bot base `756a0edc61e04e5888e1c71f3fc73d934adb9c40` to
  `e89be56ab975bd981617da2e1faec5b181a62a78`. One final functional
  commit with tests and operator docs. The published exact-match commit
  is replaced on this development branch. Final-head checks passed
  for full RSpec (188 examples), the focused webhook specs (108
  examples), RuboCop (63 files), commit hooks, diff checks, the sample
  YAML, Nix formatting and parsing, and the VM scenario's Ruby syntax.
- Site base `520534cf45f4997c3fbc6471cbed64c62c502378` to
  `11c4c9bb3c7deacdc0a741bbe1dc578be9684aac`. The two-file change
  consists of the source pin at `bc1d40396604eda6e5225a61855e4cc86b02b514`
  and the wildcard policy at `11c4c9bb3c7deacdc0a741bbe1dc578be9684aac`.
  The prepared archive SRI is
  `sha256-rZk6x9QkOPhc+U6s2VJE5pDYwClzn96NmQad9j+52/s=`.
  Hooks, final Nix parse/diff checks, exact site route comparison
  and evaluation of the new fetch pin passed.
  The earlier exact-rule and source-pin commits are replaced on the
  development branch.
- The updated README adds the glob contract and states the incomplete
  commit-list fallback. The sample and signed VM test use the wildcard
  that the site will deploy.
- No migration or new persisted data. Recheck all applicable lanes for
  the changed reusable setting and actual site consumer.

The wildcard review found no blocking or important issues. The one narrow
runtime fix rejects NUL in a glob at configuration load. The doc update
shows case-sensitive Ruby `owner/name` patterns and the current behavior.
Final bot head `b2379d5c68cdcd19d1314009b7c12e3b56daa8d7` passed
109 focused examples, 189 full RSpec examples, RuboCop and hooks. The
malformed-pattern regression failed before the fix and passed afterward.
The signed VM case and valid configuration semantics are unchanged.

The site pin refresh `6b7aa603c9325733d9b0e5824107de5ed17b0645`
updates the NAR hash and revision to the final bot. The policy patch
remains identical under `ac2934f101d6c3fd52651afcd65c2a8cb4ef5528`.
Site hooks, parse and format checks, route and exact pin evaluation
passed. The GitHub archive hash matches the new pin. No earlier pin
or rule is included in either final branch series.

## Configuration rebase for integration

The site remote default advanced from
`520534cf45f4997c3fbc6471cbed64c62c502378` to
`c13c4d0345efc887df7c59ddab43343b1ca10c33`. The latter changes
`nixpkgsStable`, `vpsadminosOsStaging`, and shared firewall code.
The bot container selects both changed inputs, so its closure and
generated settings will be verified by a new exact-head build.

- New site range `c13c4d0345efc887df7c59ddab43343b1ca10c33` to
  `a6f69dbb05da500f6d640c82ecfd922abc15cbd3`. The tested scratch
  checkout is at that exact site head. The pin commit is
  `50f4c3bcf7c241ecf133820331f6cb62e4ebac60`.
- `git range-diff` and stable patch IDs show the final pin and policy
  match the old-base site range through `ac2934f1`. Pin patch ID
  `ea77f28d878c2069ceda5e2da04dd657684d13a3`. Policy patch ID
  `6aeffa7faa33aa1c8e521fd28232710097499541`. Quick Nix and hook
  checks passed on the scratch candidate.
- The source revision and archive hash are the same verified pin.
  The bot `b2379d5c68cdcd19d1314009b7c12e3b56daa8d7` is already
  verified and merged into its remote `master`. No bot re-review is
  needed for the consumer's new base.

`reviewer0` verified patch equivalence, the exact source pin and the
changed build inputs without findings. The build of the final site head
passed and produced local generation `2026-12-12--23-19-46`. The built
service's generated webhook settings matched the exact Nix source and its
packaged bot source matched the archive hash. The build used
`nixpkgsStable` at `66c57d8321982360dbdfea29dc7815778ae28b97` and
`vpsadminosOsStaging` at `606b161262f37582f61c52b2ba318cd79f4a90d4`.
The reviewed site head was fast-forwarded into remote `master` after
the bot merge. No rollout was attempted.
