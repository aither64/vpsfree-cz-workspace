# Review of the HaveAPI CI Confctl pin

Package G1 in [design.md](design.md) updates the scheduled updater's
own tool package from a 26.05 closure to 26.11. The worktree is
`worktrees/2026-12-14-nixpkgs-26-11-upgrade/haveapi`. Exact base on master:
ce4ffa85fa147cd20d13b4d5e60ad6628f0445c0. Exact head and full branch
series: d0d57f94876834319f4a6db549432fe31d5a0382,
“ci: use the Nixpkgs 26.11 confctl package”. No superseded history,
repeated streams, migrations, deployment or release. Review its whole
range. Workflow and its current contributor guide change together.
The repository's regular unstable flake and behavior are unaffected.

Exact Confctl source 822c0e35dbe2549111912f539116b4225dfd3035 moves
to a5f0d8aa2eb0d46bfc7241524dc2426dd52a4f17. Effective Nixpkgs moves
from 8b8c811c7c2541c30382c5de7ed26be055569c60 to
66c57d8321982360dbdfea29dc7815778ae28b97. Scoped pin and command shape
remain. GitHub Action releases were checked and existing compatible
refs retained. Proposed behind-only candidate becomes a skip.
Divergence, unsupported source changes, unavailable ancestry and final
strict guard failures still fail. The final strict comparison and
ordinary non-force push stay in CI. Source revert restores the old
tool and guide. No actual updater or publishing run on this branch.

Hooks passed in pinned Nix shell. Actionlint with ShellCheck, shell
parse, diff check and exact locked metadata passed. Exact package
closure, read-only `inputs ls --json`, same/equal and ahead checks
confirmed. Disposable Git fixture ran the actual helper; ancestor-only
and equal returned success and preserved lock, Ruff pin, checked-out
tree, logical index and HEAD. The strict comparison rejected a candidate
behind (status 3) and absent lock (status 1). Current guide remains the
contributor reference for the updater, while the tool's pinned contract
owns supported ancestry semantics. Risk medium because the scheduled
branch updater will change behavior after integration. Relevant lanes
are general, architecture and scope.
