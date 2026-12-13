---
lifecycle: archived
---

# Silence input-only GitHub pushes in #vpsfree

## Phase

- [x] Investigate the existing bot, site settings, confctl and example commits.
- [x] Prepare the [implementation plan](plan.md) and [technical design](design.md).
- [x] Assess every repository monitored in `#vpsfree`.
- [x] Implement and publish the initial exact-repository version for review.
- [x] Update both branches for the requested wildcard covering all channel repositories.
- [x] Verify and independently review the changes.
- [x] Integrate the reviewed bot into remote `master`.
- [x] Integrate the reviewed and rebuilt site configuration into remote `master`.
- [x] Observe the integration run triggered by the bot `master` push.
- [x] Clean up disposable verification resources.

## Handoff

- The recommended filter matches modifications to the configured path
  in every original commit of an ordinary branch push. All three example
  commits modified only root `flake.lock`.
- The latest request replaces the explicit three-repository mapping with
  one glob covering all repositories selected by `#vpsfree`, including
  future additions. The file stays an exact root `flake.lock` match.
- Published heads and both remote `master` branches match the exact
  reviewed, tested implementation and site revisions.
- The final feature branches consolidate the initial implementation and
  subsequent wildcard change. See the [review packet](review-packet.md)
  for the implementation and rebase history.
- Signed webhook tests verified IRC and archive behavior with the
  configured wildcard. The original delivery bodies were unavailable.
  Deliveries with insufficient evidence follow the existing rules.
- Planning used read-only Git inspection of `vpsfree-irc-bot`,
  `vpsfree-cz-configuration` and `confctl`.

| Package | Owner | Status and dependency |
| --- | --- | --- |
| Bot filter, specs, signed scenario and configuration docs | `implementer0` | Final `b2379d5c68cdcd19d1314009b7c12e3b56daa8d7` passed local checks, RSpec CI and signed VM integration CI. |
| Site rule and bot source pin | `implementer1` | Final `a6f69dbb05da500f6d640c82ecfd922abc15cbd3` passed route, pin, parse, hooks and host build after the patch-equivalent rebase. |

Two known bot pins reproduced their declared Nix source hashes from local
Git archives. Use the same method to prepare the new pin before review,
then verify the hash from GitHub after publishing the bot branch.

Independent review passed for the initial exact-match heads. `reviewer0`
(GPT-6.2 Sol, xhigh) covered general, architecture and repetition, scope
and proportionality, and risk and compatibility. The reviewer found no
blocking or important issues, obsolete history, repeated update streams
or migrations. The docs are in the existing operator reference and sample.
The advisory that the README could spell out the truncated commit-list
case is recorded without a commit change. The design documents the cap
and the code and tests cover it. See the [review packet](review-packet.md).

The initial published bot at `dbbb910f30df6481124d9310b9ede68b7c1a1296`
passed RSpec and integration CI. Its archive matched the declared NAR hash. The initial
published site at `72ef66eec259b00f792dd5eb44e90dab85fcff5f` passed its
build and produced generation
`2026-12-12--22-46-30`. These results apply to the historical revisions.

The wildcard site settings passed an exact Nix comparison with the
original base. Removing the one rule leaves the same GitHub webhook
settings. Both wildcard candidates are committed and quick-checked.

The wildcard review found no blocking or important issues. Its two
advisories concern rejection of an invalid NUL in a glob and documentation
of the Ruby pattern syntax. The narrow revision `b2379d5c68cdcd19d1314009b7c12e3b56daa8d7`
rejects the malformed input during configuration and documents the existing
pattern behavior. Its focused specs (109), full specs (189), RuboCop,
diff checks and hooks passed. The site re-pin changes only the source
revision and hash from the independently reviewed wildcard candidate.

- [Final bot RSpec CI](https://github.com/vpsfreecz/vpsfree-irc-bot/actions/runs/49031835872/attempts/1) passed.
- [Final bot integration CI](https://github.com/vpsfreecz/vpsfree-irc-bot/actions/runs/49031835876/attempts/1) passed.
- The final bot codeload archive matched site SRI
  `sha256-JTgBsVuL/1F9Wkd4+7A5fRKq/UBJrl3XjT1WXHeeGzM=`.
- Watcher `c9a37c96-7856-4e7c-bd3a-094dfd7e55e3` completed the wildcard
  host build on the original base (generation `2026-12-12--23-05-31`).
  Generated webhook JSON and packaged bot hash matched. Registered
  toplevel `/nix/store/4zisarjz4z7dql09nhzvy6plfjhgkcs7-nixos-system-vpsfbot-26.05.20261204.64ac961`
  remained protected through the final host build.
- Site remote `master` advanced to
  `c13c4d0345efc887df7c59ddab43343b1ca10c33` during verification.
  `implementer1` reconciled the branch and evaluated build-evidence
  reuse outside a merge claim. The new base updates both NixOS and
  vpsAdminOS inputs selected by the bot container and adds shared firewall
  code. The exact site build must run again on the rebased head.
  The feature branch now points to `a6f69dbb05da500f6d640c82ecfd922abc15cbd3`.
  Both stable patch IDs match and final quick checks passed. The existing
  merge authorization applies to the equivalent patch. `reviewer0`
  verified the complete refreshed site history, unchanged source pin and
  changed input baseline without findings. The refreshed branch was
  published with an explicit lease and verified over SSH. Local watcher
  `93a928ba-85ac-4f19-88f1-94be8f9764b3` built the exact new head
  successfully. Generation `2026-12-12--23-19-46` produced
  `/nix/store/wy8gzh96yh6xq8qsfr3lyxfdbdpxic3j-nixos-system-vpsfbot-26.11.20261211.66c57d8`.
  The generated service JSON matches the intended webhook route and
  wildcard. The packaged source hash equals the reviewed pin. Verified
  registered roots for the toplevel, rollback helper and both inputs.

- Configuration checkout hooks on the new base needed Ruby 3.4.13.
  The previous ignored gem cache was built with Ruby 3.4.12. The owner
  rebuilt the isolated cache, then reran checkout with hooks enabled.

The user authorized both merges after verification in the message
“you can merge it when you're done, you also have to update
vpsfree-irc-bot channel in vpsfree-cz-configuration”. The approved
targets are `vpsfreecz/vpsfree-irc-bot:master` and
`vpsfreecz/vpsfree-cz-configuration:master`. The site source selection
has no Confctl channel for the bot. The user confirmed “Use the updated
source pin (Recommended)” in the clarification prompt. The site keeps
its existing `fetchFromGitHub` package source selector. Rollout is separate.

The bot fast-forwarded remote `master` from `756a0edc` to
`b2379d5c68cdcd19d1314009b7c12e3b56daa8d7`. SSH verified the exact
remote head. Bot claim `3707a5d3-a493-4cfe-8fb7-4751428dc2f5` is released.
The clean disposable merge checkout was removed. The bot feature ref
and registered worktree were retained.
The [bot master RSpec run](https://github.com/vpsfreecz/vpsfree-irc-bot/actions/runs/49032732210/attempts/1)
and [bot master integration run](https://github.com/vpsfreecz/vpsfree-irc-bot/actions/runs/49032732208/attempts/1)
both passed at the exact merged commit.

The site fast-forwarded remote `master` from `c13c4d034` to
`a6f69dbb05da500f6d640c82ecfd922abc15cbd3`. SSH verified the exact
remote head. Site claim `e498d96c-f8a0-408c-b4b4-87de91d39ec7` is released.
No live rollout was run. The verified site generation is available as
the local current build for a later authorized rollout.

The site and bot disposable merge worktrees have been removed. The
registered worktrees and feature branches are retained. The final site
generation's registered roots live under
`.confctl/generations/cz.vpsfree:containers:int.vpsfbot/2026-12-12--23-19-46/`
in the site worktree. They protect the exact build candidate until a
later authorized rollout consumes it or a newer verified generation
supersedes it.
Both local predecessor generations (`2026-12-12--22-46-30` and
`2026-12-12--23-05-31`) and their root links were removed with
`confctl generation rm --local --no-gc`. The current generation
and its four roots were reverified, as were the generated settings and
packaged bot source hash. Build logs were retained.
