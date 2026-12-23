---
lifecycle: complete
---

# Terraform VM dependencies

Both fixes merged and verified on remote master. vpsAdmin
35c0f564c0e1896b776230d0d2b7f95d761e2e77 fixes Bundix source selection.
Provider 5651a4f272a525190242ed851fba655773df462d pins that revision.
[Provider workflows](https://github.com/vpsfreecz/terraform-provider-vpsadmin/actions/runs/51186416797)
passed 8/8 examples. [vpsAdmin CI](https://github.com/vpsfreecz/vpsadmin/actions/runs/51186113685)
passed all 25 scripts. No pending operator actions, deployment or blockers.
See [integration](#integration) and [package design](design.md).

Lead owns this initiative. User requested “resolve the vm test in terraform
provider please” and “..and merge the fix”. Scope vpsadmin/master for
the broken Ruby package, terraform-provider-vpsadmin/master to adopt it.
No deployment. [Plan](plan.md) and [design](design.md).

- [x] Reconcile the original VM error against upstream package inputs.
- [x] Correct gem generation and verify source metadata.
- [x] Review, publish and pin the fix in the Terraform provider.
- [x] Verify the actual provider VM test.
- [x] Verify upstream native integration CI.
- [x] Merge, verify remote heads and clean up.

Worktrees worktrees/2026-12-22-terraform-vm-gems/{vpsadmin,terraform-provider-vpsadmin}
on 2026-12-22-terraform-vm-gems. Bases in portal.yml. Original Terraform head 4bcba9a
pins vpsAdmin 0287a7672. RubyGems metadata confirms the pinned Nokogiri
1.19.7 hash is aarch64-linux-gnu while Nix fetches the source gem. No
Ruby platform, no mini_portile2. Current vpsAdmin master 13462e3d1 still
has that lock shape. No existing binding, no lead roster. Portal rejected
session preparation identity. Used worktree add under administrative
recovery to create the new initiative. No changes to other initiatives.
First post-checkout requires Overcommit trust. Reviewed config and all
plugins, next sign and rerun inside the declared shell.

## Packaging

The daily rake task removed the lock and ran bundix -l. Bundix selected
a native checksum on a platform-only lock and reuses cached metadata by
gem name and version even across platforms. The pinned Bundix uses
Bundler 2.7.2. Compared a direct bundle lock --add-platform ruby against
BUNDLE_FORCE_RUBY_PLATFORM=true scoped to bundix. The former changed
Bundler metadata and added unrelated checksums on a fresh lock with the
development bundle. Use the latter and clear old generated gemsets, as
the source package tasks already do. This affects the four plain Nix
bundles only. Application Gemfiles and the three source packages are
untouched. No node source or service wiring changes.

API and root declared shells installed successfully. Signed Overcommit
and re-ran post-checkout. Ran rake vpsadmin:gems:api and the client,
console_router and download_mounter tasks. No gem versions changed.
API gained mini_portile2 2.8.9, generic Nokogiri 1.19.7 with both build
dependencies and checksum abe94507... matching RubyGems. Standalone
fresh generation and the actual Rake run matched byte-for-byte on the
API lock and semantically on all 124 gemset entries. The other three Nix
locks drop unused native platforms only, gemsets unchanged. CI maps the
generator to the same selection as its outputs. 62 selector and 33
qualification tests passed (1,023 assertions). Inventory checked and 25
native scripts selected, including services-up. RuboCop for the two
touched Ruby files, ruby -c, Nix formatting and diff checks passed.

## Final review packet for vpsAdmin

Registered vpsadmin worktree, master 13462e3d1b1abbb77dfc50f5b5dc0acf91464196
to 5165a5f5ff7123d396652b73d41c2b7a1b08f2d7. Full series and final
diff via git log and git diff 13462e3d1..5165a5f5f. First b1166b307
packages: resolve source gems for Nix bundles, including selector and its
regression to cover its output consumers. Then 5165a5f5f packages:
regenerate source gem locks and the API gemset. One generation for each
of four plain package locks with one actual Nix gemset change. No
obsolete history, intermediate updates, migrations or released/deployed
transitions. No API, node, WebUI or KB contract changes. Maintainers use
docs/agent-instructions/testing.md for Rake and tests/README.md for
selection. Both still match. Explanation in task comment, no command
changes. Both hook runs passed, case filter returns services-up. Portal
comparison verified. See scope and acceptance in plan.md and design.md.

High risk shared packaged dependency, all four review lanes. No retained
lead or team, independent standalone gpt-6.2-sol xhigh per installed
catalog. Next consumer terraform-provider-vpsadmin master at
4bcba9a6b8583d0b5102762f0503a0fd2e49c7b1 needs a published revision for
a single mechanical flake.lock pin, with unchanged OS override and VM
suite. No other changes planned.


## Independent review and correction

Standalone gemreview assessed the history and final diff in all four
lanes. No blocking findings, obsolete commits or migrations. One important
finding confirmed. On a download failure Bundix can leave empty or
dependencies-only entries and still exit successfully. Added validation
of the generated sources with nix eval before formatting. Local path
sources need no hash. Empty, dependencies-only and missing-hash fixtures
all stopped the task. All four actual gemsets passed unchanged. Syntax,
RuboCop, hooks, and git diff --check passed.
Folded this narrow correction into 95b0e817f, followed by equivalent
generated commit 35c0f564c0e1896b776230d0d2b7f95d761e2e77.
Checked the pre/post tree, range-diff and refreshed portal comparison.
No other differences. Fetched master still 13462e3d1. No overlapping
feature CI, retain first runs for actual changed inputs.

## Provider test

Both feature refs published over SSH. Provider 4bcba9a6b8583d0b5102762f0503a0fd2e49c7b1
to 5651a4f272a525190242ed851fba655773df462d is one mechanical update of
vpsadmin from 0287a7672 to 35c0f564c with no repeated revisions, obsolete
history or migrations. Only lastModified, narHash and rev changed. Verified
the whole lock, including the OS override ecec859f124a3ceb6df0eced42f7d9993f5a54d5
and the original tracking ref, with Nix metadata and tree comparison. Both
comparisons refreshed and checked. No Go, workflow or test edits.
vpsfreecz/terraform-provider-vpsadmin integration 51186416797 and
vpsfreecz/vpsadmin CI 51186113685, API specs 51186113669, i18n 51186113646
and RuboCop 51186113647 on attempt 1. No runtime monitor tool. Native
watcher gemci, dev-workspace ygwcrfhqzgd3n5a5ixd75a54ig615j38, catalog
150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a,
dw_13fd26dc979c8f42bf9223b9d8c4bbd758ec35dac3231f43 gpt-6-luna low full_access.

Independent history and pin assessment by gemreview on the complete
published ranges through 35c0f564c and 5651a4f27. Important finding
resolved, no further findings, migrations, superseded commits or repeated
update streams in either. Reviewed the correction and package diff,
rechecked syntax, Nix formatting, generated dependencies and all 62
selection tests on the final revision. RuboCop and translation checks
green. Await API specs, CI and the provider VM workflow before merging.
Temporary detached targets worktrees/2026-12-22-terraform-vm-gems/merge-vpsadmin
and worktrees/2026-12-22-terraform-vm-gems/merge-terraform-provider-vpsadmin
at their unchanged bases.

The native utility returned before all existing runs finished. Continued
direct bounded attempt-specific observation. All 27 API jobs green.
The unmodified provider workflows test on 5651a4f27 passed 8/8 examples,
1/1 test, 1831.76 s in job 158094008707 on gh-runner1, including creation,
updates, imports, clean plans, key deployment and teardown. Run 51186416797
succeeded on the first attempt. CI selected 25 cases from cumulative base
bd8893d4d7f8be05091dd3aca03f96f8023fee74 with no unknown paths.

CI 51186113685 passed selection, 25 scripts across six integration
tests including services-up and final qualification. No retries. Checked
the full final series and diff against both reviews, fetched both master
bases unchanged. No obsolete history or migrations. vpsAdmin 95b0e817f
and 35c0f564c0e1896b776230d0d2b7f95d761e2e77, followed by provider
5651a4f272a525190242ed851fba655773df462d. Proceed with approved
fast-forwards one at a time on these exact heads.

## Integration

Approved fast-forwards complete in dependency order. Verified the hook
environment and syntax, Nix gemset and selector checks again in the
temporary vpsAdmin target. Checked Nix metadata and the OS override in
the temporary provider target. Both SSH pushes succeeded. Released the
claims, fetched master in each repository, verified exact branch and
master IDs and rechecked the actual provider lock. Both detached
targets removed, retained the clean feature worktrees and both branch
refs. Automatic master checks started on the same already green SHAs,
including 51193708314 and 51193889320. Left the repeat jobs intact.
No command or operator workflow changed. The task comment records the
Bundix behavior for maintainers. Existing
[testing guidance](https://github.com/vpsfreecz/vpsadmin/blob/35c0f564c0e1896b776230d0d2b7f95d761e2e77/docs/agent-instructions/testing.md)
still applies. No release notes or deployment steps needed.
