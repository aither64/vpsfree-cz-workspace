# Review of the status-page 26.11 port

Review F and G4 under [design.md](design.md). Worktree
`worktrees/2026-12-14-nixpkgs-26-11-upgrade/vpsf-status`. Target master, base
d126a1464ae5420d0ed22ca80fe67e0bf06f9dfe. Complete series:

- eab2e3961277f542ea16b3eb151e90a81ed8673d Keep Intel Mac builds on Nixpkgs 26.05
- a8404c044d470897db19baca59b6c0e26343f586 Move the vpsAdminOS package set to Nixpkgs 26.11
- e39eeb732c058412cf99dcc8b37e6f7a094aa089 Use the Nixpkgs 26.11 guard for dependency updates

Inspect the complete range from base through e39eeb7. One platform
compatibility input, one combined provider/OS lock refresh and one CI
tool refresh. Platform change precedes lock to preserve every supported
output across commits. No obsolete history, repeated streams, migrations,
release or deployment. Revert the corresponding commits to restore the
previous package/fixture and automation graph. Four changed files:
flake.nix, flake.lock, README.md, .github/workflows/update-dependencies.yml.

Package and fixture graph follows vpsAdmin a2c7a56f via OS staging
ecec859f to Nixpkgs ff8c1669 (26.11). Preserve semantic follows and
independent unchanged Home Manager subtree. Intel Mac alone uses
9338f65de96e9bbec48f5ca71bdffd197cc3becc, the last supported
nixpkgs-26.05-darwin branch. Verify both exported package and shell
select the same package set for each platform. Actual Darwin builds were
not run. The separate Confctl workflow switches to a5f0d8aa2, proven
26.11 in the [HaveAPI review packet](review-packet-haveapi.md). Reused
exact tool then validated this workflow's actual no-change, Go-only
and strict final-check paths via isolated fixtures without real push.
README contributor guidance owns the platform fallback and tool behavior.
Metrics, JSON, asset layout, Go source/contracts and service deployment
are outside this patch and unchanged.

Quick checks passed: Nix parse, diff, semantic graph and exact-head
metadata, all four package/shell outputs, status-page test discovery.
Normal pinned i18n hook passed on every commit. Native Go and i18n
health passed at e39eeb7 with Go 1.27.4 (operation
3441745b-ded1-4f82-b5d2-8d74a8312399). Actionlint/ShellCheck,
real packaged read-only strict guard and extracted workflow fixtures
passed. Longer native package and status VM verification follow review.
Verify exact fixture/OS kernel cache availability before starting VM
and stop unexpected local kernel compilation. Risk medium given the
platform fallback, provider fixture composition and scheduled workflow.
Review all four lanes on the affected contracts.
