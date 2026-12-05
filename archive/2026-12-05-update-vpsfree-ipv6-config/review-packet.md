# mx2 IPv6 change: final review packet

## Current corrected checkpoint

User corrected `module.nix` to `/64` and explicitly waived the fresh build:
“no need for a fresh build, fast-track it, merge”. Current complete range:
`f131e4649168fe1c06758eff9f64a9d36653b41c..6e02eefacbf12b65dbb25a17df625ec55d090d88`.
It contains one logical commit, `mx2: update advertised IPv6 address`, replacing
old reviewed head `5b2e951e338ddfb8a0660974c0f1dd1cc772ca5a` by amendment.
The sole source delta from that old review is mx2 `v6.prefix = 128` → `64`;
IPv4 `/32`, both DNS files, inputs and hook configuration are unchanged.
No migrations, obsolete branch commits or repeated update streams remain.

Focused parse/eval/diff checks passed; metadata is
`37.205.11.114/32` and `2a03:3b40:101:a9::1/64`. Nixfmt and all commit-msg hooks
passed without warnings on the final amendment, with no bypass. Unchanged zone
validation is reused; no fresh build or redundant CI check was run. Focused final
review of the corrected head was accepted. The user explicitly waived a fresh
build; the original `/128` build below is historical evidence only.

Explicit force-with-lease bound to old head `5b2e951e338ddfb8a0660974c0f1dd1cc772ca5a`
published the corrected feature; fresh remote equality verified
`6e02eefacbf12b65dbb25a17df625ec55d090d88`. Feature worktree was clean, and new
comparison capture succeeded for the current range. The lead subsequently
fast-forwarded the prepared target from the base to that exact head with no hook
errors and pushed `HEAD:refs/heads/master` over SSH. Fresh `git ls-remote` verified
remote `master` exactly `6e02eefacbf12b65dbb25a17df625ec55d090d88`.
Repository claim `a78af252-515c-4338-babb-659fedc58ac4` was verified held, released,
and verified released by the lead; no command effects remain ongoing.

No CI workflow has a push trigger, per the earlier workflow/API evidence. No
deployment or address removal occurred; those actions remain user-owned. Feature
refs, worktrees and the session remain open and retained. Implementer0 performed
no claim or master mutation. Essentials were delivered to lead in message
`bd6f7a16-7ecb-4d82-b67a-a9681a1b77bf`; this summary incorporates the lead's final
integration proof without additional checks or Git operations.

## Preserved original checkpoint and preparation provenance

The remaining record preserves the superseded `/128` checkpoint, original
review/build evidence and later integration preparation. Those old-head results
do not certify the corrected head; the current checkpoint above governs.

## Requested outcome and boundary

Update mx2 references from `2a03:3b40:100::1:95` to
`2a03:3b40:101:a9::1`; the user reports that the new address is already assigned.
The lead accepted [the architect's brief](design.md) and released implementation.
Acceptance is exactly three address replacements and two SOA increments in the
three files below. IPv4, IPv6 prefix, hostnames, MX/SPF policy, relay settings,
container identity, deployment target and input pins remain unchanged.

The user owns deployment, live verification and later removal of the old host
IPv6. This package performs no deployment, runtime address removal, default-branch
integration, PTR update or permanent test-suite expansion. PTR is externally
managed and unverified; its actual authoritative owner must be used. No new
reverse zone or mail-source binding is introduced. No scope/design deviation.

## Identity and complete history

- Session: `2026-12-05-update-vpsfree-ipv6-config`.
- Context: [plan](plan.md), [state](state.md), [accepted design](design.md).
- Owner: `implementer0`; lead owns acceptance and review invocation.
- Repository: `vpsfree-cz-configuration`.
- Worktree:
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-05-update-vpsfree-ipv6-config/vpsfree-cz-configuration`.
- Branch: `2026-12-05-update-vpsfree-ipv6-config`.
- Origin: `git@github.com:vpsfreecz/vpsfree-cz-configuration.git`.
- Target: `master`; no integration approval.
- Base: `f131e4649168fe1c06758eff9f64a9d36653b41c`.
- Final head: `5b2e951e338ddfb8a0660974c0f1dd1cc772ca5a`.
- Fresh pre-commit `git fetch origin` found `origin/master` equal to the base.

One logical commit couples machine metadata with the public/internal AAAA records
and their serials so all configured views advertise the same mx2 address.
No superseded approach, fixup, unused compatibility path or obsolete branch
iteration exists. There are **no migrations**, hence no migration merge, release,
deployment or external-use provenance to preserve. There are **no dependency,
channel, input or generated-artifact update streams** and no intermediate update
requiring retention. The exact final head is now published on the feature branch;
no deployment or default-branch integration has occurred.

## File inventory

| File | Final change |
| --- | --- |
| `cluster/cz.vpsfree/containers/mx2/module.nix` | mx2 metadata IPv6 becomes `2a03:3b40:101:a9::1`; `/128` remains. |
| `configs/public-dns/zone.vpsfree.cz.` | mx2 AAAA becomes the new address; SOA `2026111000` → `2026120500`. |
| `configs/internal-dns/zone.vpsfree.cz.` | Same AAAA and SOA update for internal consumers. |

Final scope: three files, five insertions and five deletions. The complete patch
and exact commit list are recorded below after the hook-managed commit.

## Quick verification

The first batch ran in the repository's pinned `nix develop` shell. Zone checks
used BIND from `nix shell --inputs-from . nixpkgs#bind`, following the same locked
`nixpkgs` input rather than relying on the ambient profile tool.

| Command | Result |
| --- | --- |
| `git diff --check` | Pass. |
| `nix-instantiate --parse cluster/cz.vpsfree/containers/mx2/module.nix >/dev/null` | Pass. |
| `nix-instantiate --eval --strict --json --expr '((import ./cluster/cz.vpsfree/containers/mx2/module.nix) {config = {}; pkgs = {};}).cluster."cz.vpsfree/containers/mx2".addresses'` | Pass; output below. |
| `nix shell --inputs-from . nixpkgs#bind -c named-checkzone vpsfree.cz configs/public-dns/zone.vpsfree.cz.` | Pass, loaded serial `2026120500`, `OK`. |
| Internal zone after `sed 's/@fqdn@/ns1.int.prg.vpsfree.cz/g'` piped to pinned `named-checkzone vpsfree.cz /dev/stdin` | Pass, loaded serial `2026120500`, `OK`; substitution matches `configs/internal-dns/default.nix`. |
| `rg -n '2a03:3b40:100::1:95\|2a03:3b40:101:a9::1\|serial number'` on the three changed files | Exactly three new literals and two new serials. |
| `rg -n -F '2a03:3b40:100::1:95' .` | No matches (exit 1, explicitly checked). |

Metadata output:

```json
{"v4":[{"address":"37.205.11.114","prefix":32}],"v6":[{"address":"2a03:3b40:101:a9::1","prefix":128}]}
```

Pinned BIND: `9.20.31`, executable
`/nix/store/0208npp25kfdr30zhjl3s3w060zwhr13-bind-9.20.31/bin/named-checkzone`.
Unchanged verification inputs: confctl
`d8ab7d4c062a5d0b36ff65ac42c8617f10fb8c49`; `nixpkgsStable`
`02c2b5b48355961ddce5bb2b7d5dd1a56449ed65`; root `nixpkgs` follows
`nixpkgsStable`. No lockfile change.

The earlier worktree-creation hook error was repaired in the pinned shell without
recreating the worktree or bypassing hooks. Ruby `3.4.12`, `bundle check` and
`bundle exec overcommit --install` passed; executable pre-commit and commit-msg
hooks were verified. The final commit used a temporary message file and
`git commit -F /tmp/2026-12-05-mx2-ipv6-commit-message` in `nix develop`.
Required pre-commit Nixfmt passed; commit-msg TextWidth, SingleLineSubject and
TrailingPeriod passed. No hooks were bypassed. RuboCop was inapplicable because
no Ruby files changed.

Final committed-tree checks passed: `git diff --check <base> HEAD`; clean
`git status --short --branch`; exact three-file inventory from
`git diff --name-status <base> HEAD`. `git grep -n -F '2a03:3b40:100::1:95' HEAD -- .`
returned no matches (exit 1 checked explicitly); the corresponding new-address
search returned exactly the three listed files. The final head contains the same
source checked before commit; hooks made no source changes.

Exact zone-check wrapper used:

```sh
nix shell --inputs-from . nixpkgs#bind -c bash -c 'set -euo pipefail
 command -v named-checkzone
 named-checkzone -v
 named-checkzone vpsfree.cz configs/public-dns/zone.vpsfree.cz.
 sed "s/@fqdn@/ns1.int.prg.vpsfree.cz/g" configs/internal-dns/zone.vpsfree.cz. | named-checkzone vpsfree.cz /dev/stdin
'
```

After final review, the lead monitored the repository's required scoped build,
which passed on the reviewed head (receipt below):

```sh
nix develop -c confctl build --yes cz.vpsfree/containers/mx2
```

No full-fleet build or three-VM mail-policy check is warranted by these literals.
No agent deployment, including dry activation, is authorized.

## Documentation routing and preservation

No project-documentation change is useful for a literal address replacement.
Existing reusable mx2 operations and supported queue recovery remain applicable;
this individual transition's sequencing and evidence belong in session records.
No prose was moved, removed or newly made dependent on private session context.

| Topic → reader/class | Authoritative home | Evidence/applicability |
| --- | --- | --- |
| Configuration and operations entry point → maintainers/how-to | Repository `README.md` → `docs/operations/README.md` → `docs/operations/mx2.md` | README and mx2 operations guide read; existing entry-point links retained. |
| Relay behavior, live-network limits, ACME and queues → operators/reusable operations | Repository `docs/operations/mx2.md` | Read; explicitly distinguishes isolated checks from actual addresses/routing/DNS and preserves queues. No policy change. |
| CentOS/NixOS queue transition → operators/supported upgrade | Repository `docs/operations/upgrades/mx2-centos-to-nixos.md` | Read and retained; retirement unresolved, old-state/queue recovery requirements preserved. |
| This address transition, DNS targets/TTL, rollback and PTR gap → user/individual execution | [Accepted design](design.md), this packet and [state](state.md) | Prepared instructions only; no deployment or live PTR verification claimed. |

## Deployment, compatibility and remaining gaps

Public primary consumer: `cz.vpsfree/containers/ns1`; verify convergence of public
secondaries (`ns2` and ns0/ns3/ns4 zone configurations). Internal consumers:

- `cz.vpsfree/containers/prg/int.ns1`
- `cz.vpsfree/containers/brq/int.ns1`
- `cz.vpsfree/containers/prg/int.mon1`
- `cz.vpsfree/containers/prg/int.mon2`

Refresh mx2 metadata through normal user-owned deployment; retain container ID
`27627` and deployment target `172.19.9.22`. The architect's inventory found no
tracked interface assignment or additional IPv6 literal needing edits.

Keep the old host address operational during deployment and DNS convergence.
Before relying on the new address, the user must verify IPv6 SMTP and HTTP-01
reachability, routing, actual PTR ownership/configuration to `mx2.vpsfree.cz`,
primary-side acceptance and outbound source selection. Deploy both DNS views to
all consumers; check authoritative serial/AAAA answers and secondary/internal
convergence. Both records inherit a one-hour TTL. The waiting interval starts
when relevant authorities serve the new data; TTL expiry alone does not establish
that a secondary or internal consumer updated successfully.

Hostname-based SPF follows the new DNS records. Verify that outbound traffic
needing this authorization no longer uses the old address after that change.
No source-binding policy is included. Only after live mail, queues, ACME and
forward/reverse consistency are verified may the user arrange later old-address
removal. All live outcomes remain unverified here.

Rollback restores the old AAAA and metadata while the old address still works,
using zone serials **greater** than those deployed. Retain the new address during
reverse propagation and preserve/drain accepted queues. There is no schema,
persisted-state format, API/protocol or software-version change.

## Independent review request

Recommended risk: **high** because the public mail endpoint and DNS transition
have deployment ordering and rollback consequences, despite the small reversible
patch. Recommended lanes: general, architecture/repetition, scope/proportionality,
and risk/compatibility. Lead selects and invokes the review; no reviewer has been
assigned by implementer0. Live roster offers independent `reviewer0`, saved
`gpt-6.1-sol` / `xhigh`, purpose `review`, read-only; preserve those settings.

Require explicit conclusions on whole-branch history, no migrations, no repeated
update streams, documentation placement/preservation, and the live verification
boundary. Final review and the scoped build have passed; see the receipt below.

Session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-update-vpsfree-ipv6-config/

## Complete commit series and final patch

```text
5b2e951e338ddfb8a0660974c0f1dd1cc772ca5a mx2: update advertised IPv6 address
```

## Accepted review, build and publication receipt

- [Final independent review](review.md): reviewer0, retained `gpt-6.1-sol` /
  `xhigh`, accepted all four lanes with no findings, including explicit history,
  no-migration/no-stream and documentation placement/preservation conclusions.
- Required scoped mx2 build passed exit 0 on
  `5b2e951e338ddfb8a0660974c0f1dd1cc772ca5a`; lead supplied completion evidence,
  command session `91199` ended with no ongoing effects. Generation:
  `2026-12-05--10-47-50`; derivation:
  `/nix/store/jxzvy7r4bjdb3nwdap9w1qz10v8nl93w-nixos-system-mx2-26.05.20261202.02c2b5b.drv`.
  [Local build log](mx2-build.log); no deployment performed.
- Publication ran in `nix develop`; `bundle check` passed and the executable
  Overcommit pre-push hook was active. No hooks were bypassed. A fresh
  `git fetch origin` immediately before push found `origin/master` unchanged at
  `f131e4649168fe1c06758eff9f64a9d36653b41c`; guards verified the exact reviewed
  head, expected branch and clean tree. No rebase or source change.
- `git push --set-upstream origin HEAD:refs/heads/2026-12-05-update-vpsfree-ipv6-config`
  succeeded over SSH. Fresh `git ls-remote --heads origin
  refs/heads/2026-12-05-update-vpsfree-ipv6-config` returned
  `5b2e951e338ddfb8a0660974c0f1dd1cc772ca5a` exactly. Final status was clean and
  tracking the matching origin feature branch.
- CI disposition: `.github/workflows/daily-update.yml` is the only declared
  workflow; it has schedule/manual-dispatch triggers and explicitly operates on
  `master`, so this feature push starts no workflow. `gh run list --repo
  vpsfreecz/vpsfree-cz-configuration --branch
  2026-12-05-update-vpsfree-ipv6-config --limit 20 --json
  databaseId,headSha,status,conclusion,event,workflowName` returned `[]`.
  The exact-head check-runs API returned zero checks; status API returned zero
  statuses (its aggregate `pending` has no queued/running check behind it).
  No CI run was started, canceled or awaited.
- Portal comparison capture was attempted with
  `dev-session worktree capture-comparison 2026-12-05-update-vpsfree-ipv6-config
  vpsfree-cz-configuration --as-is` and refused because a workspace provider
  transition is reserved. Read-only status confirmed an applying transition.
  Capture remains pending that workspace operation; no transition mutation,
  investigation or recovery performed here.
- Deployment, live DNS/PTR/mail checks and later old-address removal remain
  user-owned. Integration still requires separate explicit approval. Session
  remains open.

```diff
diff --git a/cluster/cz.vpsfree/containers/mx2/module.nix b/cluster/cz.vpsfree/containers/mx2/module.nix
index 646f9ba9..f368a496 100644
--- a/cluster/cz.vpsfree/containers/mx2/module.nix
+++ b/cluster/cz.vpsfree/containers/mx2/module.nix
@@ -21,7 +21,7 @@
       ];
       v6 = [
         {
-          address = "2a03:3b40:100::1:95";
+          address = "2a03:3b40:101:a9::1";
           prefix = 128;
         }
       ];
diff --git a/configs/internal-dns/zone.vpsfree.cz. b/configs/internal-dns/zone.vpsfree.cz.
index c976437c..8924a36a 100644
--- a/configs/internal-dns/zone.vpsfree.cz.
+++ b/configs/internal-dns/zone.vpsfree.cz.
@@ -1,7 +1,7 @@
 $ORIGIN vpsfree.cz.
 $TTL 1H                  ; default expiration time of all resource records without their own TTL value
 @  IN  SOA  @fqdn@. podpora.vpsfree.cz. (
-              2026111000 ; serial number of this zone file
+              2026120500 ; serial number of this zone file
               1D         ; slave refresh (1 day)
               2H         ; slave retry time in case of a problem (2 hours)
               4W         ; slave expiration time (4 weeks)
@@ -73,7 +73,7 @@ mirror                         IN   AAAA    2a03:3b40:fe:4ca::1
 mx1                            IN   A       37.205.15.53
 mx1                            IN   AAAA    2a03:3b40:fe:1c3::1
 mx2                            IN   A       37.205.11.114
-mx2                            IN   AAAA    2a03:3b40:100::1:95
+mx2                            IN   AAAA    2a03:3b40:101:a9::1
 mxfilter                       IN   A       37.205.10.110
 mxproxy                        IN   A       37.205.9.45
 munin                          IN   CNAME   proxy.prg.vpsfree.cz.
diff --git a/configs/public-dns/zone.vpsfree.cz. b/configs/public-dns/zone.vpsfree.cz.
index 9051a9e1..5eb60f32 100644
--- a/configs/public-dns/zone.vpsfree.cz.
+++ b/configs/public-dns/zone.vpsfree.cz.
@@ -1,7 +1,7 @@
 $ORIGIN vpsfree.cz.
 $TTL 1H                  ; default expiration time of all resource records without their own TTL value
 @ IN  SOA  ns1.vpsfree.cz. hostmaster.vpsfree.cz. (
-              2026111000 ; serial number of this zone file
+              2026120500 ; serial number of this zone file
               1D         ; slave refresh (1 day)
               2H         ; slave retry time in case of a problem (2 hours)
               4W         ; slave expiration time (4 weeks)
@@ -25,7 +25,7 @@ ns4     IN  AAAA    2a03:3b40:101:4::1
 mx1		IN	A	37.205.15.53
 mx1		IN	AAAA	2a03:3b40:fe:1c3::1
 mx2		IN	A	37.205.11.114
-mx2		IN	AAAA	2a03:3b40:100::1:95
+mx2		IN	AAAA	2a03:3b40:101:a9::1
 mx1.prg     IN  A       37.205.15.52
 mx1.prg     IN  AAAA    2a03:3b40:fe:360::1
 mail		IN	CNAME	mx1.vpsfree.cz.
```

## Integration preparation, then user hold

The lead relayed the user's “merge it” approval for
`vpsfree-cz-configuration/master`, then the user said “wait” and corrected the
new IPv6 prefix to `/64` in `module.nix`. Integration is on hold pending the
amended architect brief and lead release; the previously reviewed head will be
superseded before integration.

Preparation completed without a claim or shared/default-ref mutation:

- Fresh origin fetch and remote reads still found master at
  `f131e4649168fe1c06758eff9f64a9d36653b41c` and the feature at
  `5b2e951e338ddfb8a0660974c0f1dd1cc772ca5a`; the one-commit range was unchanged.
- Comparison capture succeeded for that exact base/head; it must be refreshed
  after the prefix correction changes the feature head.
- Detached target prepared and clean at the base:
  `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-05-update-vpsfree-ipv6-config/configuration-merge-target`.
- Pinned development profile prepared:
  `/home/aither/workspace/ai/vpsfree.cz/work/2026-12-05-update-vpsfree-ipv6-config/configuration-integration-dev-shell`,
  resolving to `/nix/store/kpq24600rlbg16mvbqws0nx19ka6r16f-nix-shell-env`.
- Checkout initially exited 78 after creating the target because ambient gems
  were absent. Pinned-shell Ruby 3.4.12, bundle check and Overcommit installation
  passed in place. Configuration loading via `overcommit --list-hooks` passed
  signature verification, with Nixfmt/RuboCop enabled and
  `overcommit.configuration.verifysignatures = 1`. Required pre-commit,
  commit-msg, post-checkout, post-merge and pre-push hooks are executable.
  An unsupported `--verify-signatures` option was corrected to the supported
  configuration-loading command; no hook bypass or target recreation occurred.
- All preparation command sessions have ended. Target/profile/comparison are
  preserved. No rebase, source edit, merge, master push, deployment, lifecycle
  action or cleanup was performed in this preparation package.
