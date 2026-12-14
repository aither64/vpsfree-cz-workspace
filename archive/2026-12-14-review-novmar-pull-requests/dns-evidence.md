# PR #8 DNS evidence

## Candidate verification

The user accepted the original one-step DNS cutover with the private cache
window described below. The staged sequence in the advisory evidence records
the earlier recommendation. [Settled design](design.md)

**Pass on final candidate** `a7b194e1b88efe3c916228cc70a657ee559a8620`
(tree `dc14e19fd7acbc8107d25bf1c27fa981d31164fb`). The consolidated #8 commit
`707ffcc7aba2c24238d37923f080e18b7caebc06`, provisional import commit
`c46d7960d39f82bb696157d0490408936ecbbf57` and final candidate all have the
same DNS directories as the verified upstream PR head. The #8 import and
consolidated commit parents' DNS directories match `master` and the PR merge
base. `git diff --check` passed for both DNS directories on the final candidate.
The two zone inputs are as follows.

| View | Master blob | Final blob (identical to PR #8) |
| --- | --- | --- |
| Internal | `8924a36a5e68a5b4810ce37ef1e49234367fc523` | `8f255bd5da716ba9965eb0c8c9439fd9e942b922` |
| Public | `5eb60f3253c8066a13dd48f636b0da0f3afe0141` | `f6d36a44c5b0d363e1d7d91ca6cce2bed4cf0df6` |

Both final zones use serial `2026121200`. Fresh direct, non-recursive SOA
queries at 12:10:48 UTC on 2026-12-14 confirmed `2026120500` at all five
public copies (`ns0`–`ns4`) and four internal copies (both internal NS,
`mon1`, and `mon2`). SSH `git ls-remote origin refs/heads/master
refs/pull/8/head` still returned the master and PR revisions below. The
proposed serial advances all observations under RFC 1982. No serial edit was
needed.

The DNS loader modules, host assignments, health checks, lock and package
inputs matched master. The prior BIND 9.20.31 checks and canonical record
comparison apply to those identical zone inputs. The only configured
monitoring references to the affected names or retained addresses concern
Meet. `ping`, auth/TURN, current video bridges and test records matched the
earlier verification.

## Advisory recommendation

Keep the cleanup as independent work. Stage the internal `meet` cutover before
removing its old target. Ask the Meet service owner to confirm there are no
direct consumers of the private `conference.meet` address records. The live
service still uses that name as its XMPP MUC component. Public alias cleanup has
no dependency on the internal `meet` cutover. [PR #8](https://github.com/vpsfreecz/vpsfree-cz-configuration/pull/8)

## Exact comparison and zone checks

- Exact remote `master` `5d10674376173165caa9294222ee87679b72b04e`, review
  ref `refs/reviews/2026-12-14-review-novmar-pull-requests/8`, PR head
  `1ac1f153afea9bc226eafda0123140d15b940ab0`, merge base
  `31c27b7645cb01ba748e7ffc95749406363e217d`. Read-only `git ls-remote origin
  refs/heads/master refs/pull/8/head` confirmed both remote heads. `git merge-base`,
  `git rev-list --left-right --count master...head` and the path-specific blob
  IDs confirmed 31 master-only commits, one PR commit, and byte-identical zones
  at the merge base and current master. `git diff --check` passed.
- Extracted both exact revisions with `git show REV:PATH` from the canonical
  bare repository. Substituted `@fqdn@` as the private Nix module does. BIND
  9.20.31 `named-checkzone vpsfree.cz. FILE` passed at both revisions for the
  public zone and all four private host substitutions. `named-compilezone -o
  OUTPUT vpsfree.cz. FILE` passed at both revisions for both views. The
  canonical diff confirmed the record inventory below. Temporary files were
  removed. [Internal DNS module](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/5d10674376173165caa9294222ee87679b72b04e/configs/internal-dns/default.nix)

| View | Record-level changes |
| --- | --- |
| Internal | SOA serial `2026120500` → `2026121200`. `meet` CNAME changes from `meet-dev` (TTL 3600) to `meet-nixos` (TTL 300), with new `meet-nixos A 37.205.14.113` (TTL 300) and deletion of `meet-dev A` (same IPv4, TTL 3600). Removes `pad A`, A and AAAA for `conference.meet`, `jicofo.meet` and `jvb1.meet`, and the A/CNAME records at `jitsi-videobridge.meet` and `jitsi-videobridge{1..9,12,16}.meet`. |
| Public | SOA serial `2026120500` → `2026121200`. Removes `pad A` (TTL 3600) and `meet-dev` and `meet-dev1` CNAMEs (TTL 300). The public `meet` CNAME already points to `meet-nixos` at TTL 300. |

`auth.meet`, `turn.meet`, `jvb1`–`jvb11`, the test aliases and their targets,
and `ping` have identical records before and after the patch in each view.
Internal `auth.meet` still traverses `meet`, so it shares the cutover risk.

## Serving copies, serials and caching

Bounded direct queries from the workspace on 2026-12-14 11:40–11:43 UTC used
`dig @SERVER OWNER TYPE +norecurse +tries=1 +time=2 +noall +comments +answer
+authority`. Queried the `.cz` delegation via `a.ns.nic.cz` and the four public
authorities over IPv4. The `.cz` parent and public zone list `ns1` and `ns2`.
`ns1` through `ns4` and the non-delegated `ns0` all answered authoritatively with
public SOA serial `2026120500`. `ns4` also returned the current `auth.meet`
chain, so the PR's note about `ns4` serving `2026092800` without that name is
out of date. Public recursive checks at `1.1.1.1` and `8.8.8.8` agreed on
SOA and NS. [Public zone distribution](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/5d10674376173165caa9294222ee87679b72b04e/configs/public-dns/zones.nix)

The two internal NS (`ns1.int.prg`, `ns1.int.brq`) and the BIND instances on
`mon1.int.prg` and `mon2.int.prg` all served private serial `2026120500`. They
are independent primaries loaded from the internal file, with their own SOA
MNAME. The public secondaries use the public `ns1` primary. Internal resolvers
authoritative for `vpsfree.cz` do not fall back to the public zone for names
missing in their local copy. The proposed serial `2026121200` is greater than
both Git serials and every observed live serial under RFC 1982 arithmetic. At
each rollout stage, pick a serial newer than every relevant live and source
serial for that view. Restoring older record contents also needs a newer
serial for the public secondaries. A DNS observation establishes current
answers, while successful transfer and rollout require their own verification.

Both internal NS return the old `meet` CNAME and `meet-dev` A at TTL 3600.
All four internal authorities return authoritative NXDOMAIN for `meet-nixos`
with a 3600-second SOA TTL and SOA MINIMUM. Public negatives carried TTL 300.
Resolvers can retain the private CNAME and its target independently, so
removing the old A at the switch can strand an older CNAME. A cached NXDOMAIN
can also prevent a client from resolving the new alias immediately.

1. Publish internal `meet-nixos A` while retaining the current chain. Wait at
   least the observed negative TTL (3600 seconds) after every serving private
   copy publishes it.
2. Switch internal `meet` to `meet-nixos`, retaining `meet-dev A`. Wait at
   least the previous CNAME TTL (3600 seconds) after every private copy has
   switched before removing `meet-dev A`. A rollback while both addresses are
   present can restore the old CNAME with a new serial while retaining both
   target records until caches expire.
3. Verify `meet` and `auth.meet` across private copies and representative
   recursive consumers at each step. Include the two monitors, whose configured
   resolver is local BIND. These waits cover the observed DNS TTLs, while
   resolvers serving stale data or clients keeping their own caches can vary.

## Service use and history

- At 11:41–11:43 UTC, direct, bounded `curl --noproxy '*' --connect-timeout 2
  --max-time 4 --resolve HOST:PORT:IP --head` confirmed trusted HTTP 200 on
  HTTPS for `meet` and `meet-nixos` at `37.205.14.113`. The public dev aliases
  return HTTP 301 to their own HTTPS hostnames, fail certificate hostname
  validation there, and return 200 when the test disables validation. They
  are poor entry points for ordinary browsers. This cannot rule out clients
  that tolerate the mismatch or use the DNS names directly.
- `pad` at `37.205.14.208` did not accept the HTTP connection. HTTPS did
  connect, failed certificate hostname validation, and returned 404 when the
  test disabled validation. The PR's HTTPS-refusal wording overstates the
  result. Public `config.js` contains no reference to `pad` or Etherpad.
  The bounded checks establish current visible behavior, with no privileged
  service configuration or historic access-log evidence.
- The live Meet `config.js` names `conference.meet.vpsfree.cz` as `hosts.muc`
  and uses `meet.vpsfree.cz` for both BOSH and the XMPP WebSocket. The public
  authorities already return NXDOMAIN for `conference.meet` A/AAAA. Public
  `ns1` and both internal NS returned NXDOMAIN for the queried Jabber/XMPP SRV
  names under `meet` and for XMPP client/server SRV under `conference.meet`.
  This supports the MUC name being an application-level XMPP domain for the
  public client connection. Private direct DNS consumers, Prosody/Jicofo/JVB
  deployed configuration and successful calls are outside these probes.
  [Public Jitsi config](https://meet.vpsfree.cz/config.js)
- The legacy bridge hostnames were removed from the public zone in January
  2024 (`149bd34a`). The current monitored bridges use `jvb1` through `jvb11`
  at different IPs. `0c6b844e` added current auth and TURN aliases in both
  views in November 2026 and explicitly preserved the old internal `meet-dev`
  route at that time. The internal legacy address records therefore look like
  a separate cleanup from the active `meet-dev` dependency. One old bridge
  address (`37.205.12.167`) now has public PTR `mail.1k-1m.cz.`. A bounded
  PTR check for all removed A/AAAA target addresses via `1.1.1.1` returned
  that PTR and otherwise NXDOMAIN. PTR alone cannot establish service ownership
  or whether anyone uses a forward name. [Configured Meet inventory](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/5d10674376173165caa9294222ee87679b72b04e/data/meet.nix)
- `git grep` at exact master found the affected names only in the two DNS zone
  files. Targeted `gh search code --owner vpsfreecz` returned current zone
  hits for `jitsi-videobridge` and `meet-dev1`; full-name searches for other
  names sometimes returned empty even when exact Git inspection found records
  via relative zone owner names. These checks cover source references and
  indexed code within their scope. No query/use telemetry or service-owner
  confirmation was available to establish universal lack of use.

Review scope was read-only. Focused zone checks validate syntax and effective
records. There were no Nix host builds, service activations, merges, PR changes,
or project edits. No database or application migration is in the PR. DNS cache
compatibility requires the staged rollout above.

[Development session](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-14-review-novmar-pull-requests/)
