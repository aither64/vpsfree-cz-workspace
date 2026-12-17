# Review of the IRC bot 26.11 port

Review I and G5 in [design.md](design.md). Worktree
`worktrees/2026-12-14-nixpkgs-26-11-upgrade/vpsfree-irc-bot`, target master at
869c6004d95a03bff902fb8297d06876e1f4ec1a. Complete series:

- 618abf1c0e8a41ff1545bdc658187181e8c06a76 Prepare the bot and its tests for Ruby 3.4
- cf19746392444df1ff67cfd9524e7be1b69e1ee2 Move the bot's vpsAdminOS package set to Nixpkgs 26.11
- 266ddf93425f9c8d0d4bbbea5f2e7b31aa36039a Use the Nixpkgs 26.11 guard for bot dependency updates

Only flake.nix, flake.lock, README.md, .github/workflows/nixpkgs-update.yml
and spec/vpsfree/irc/bot/html_logger_spec.rb change. Use the complete
base-to-head range. Three related streams: Ruby compatibility prep,
one generated provider/OS lock and one CI tool update. Ruby 3.4 exists
on the prior package set, so the prep preserves usability. No obsolete
history, repeated pins, migrations, deployment/release, gem lock/versions,
runtime behavior or application source changes. Reverse the matched
source/lock changes together.

vpsAdmin a2c7a56f/ecec859f OS → 26.11 ff8c1669, with original follows
and expected upstream transitive changes. Both package and dev shell
select Ruby 3.4.13 instead of removed ruby_3_3. Flake shell makes the
already-documented source-gem policy explicit. Bundler 4 attempted
binary variants of Nokogiri and Prism and refused in frozen mode
because their checksums are outside the existing generic Ruby lock.
The fix selects matching published and checksummed source gems with
frozen verification preserved. The logger spec uses base_label under
Ruby 3.4, which prefixes the display label with the class. The actual
lock, handshake, timeout and assertions remain. No actual IRC.

Scheduled Confctl at a5f0d8aa2 uses 26.11 independently. Check
actual guard no-change, final strict and docs. Existing schedule,
action refs, cache and ordinary non-force push stay. README owns
contributor Ruby version and guard guidance. No user operations change.

Quick verification passed: locked semantic graph, both Linux package
and shell derivations, parser/diff, shell and workflow lint, test
metadata, ordinary isolated trusted Overcommit, frozen locked bundle
and all six native extension loads. Exact old/new Ruby probes proved
the changed test display frame. The corrected focused case passed
and full RSpec 189/0 and RuboCop 63 files/0 passed. Actual helper
fixture and final workflow guard boundaries passed with local fixture
only. Native packaged extensions and real fixture CI follow review.
Verify exact kernel availability and stop unexpected local builds.
Risk medium from native Ruby/toolchain and CI fixture differences.
Review general, architecture, scope and risk.
