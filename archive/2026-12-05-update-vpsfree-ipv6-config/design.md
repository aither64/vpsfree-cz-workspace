# mx2 IPv6 configuration replacement

## Release boundary and ownership

Sufficient for lead acceptance and release of one package to `implementer0`.
Architect `architect0` owns this brief; implementer0 owns the three configuration
files, quick checks, commit and review evidence, and follow-up corrections.
The lead owns tracking, acceptance, independent review, publication coordination
and the required post-review build. No parallel project edit package is needed.

Repository: `vpsfree-cz-configuration`; branch and worktree group:
`2026-12-05-update-vpsfree-ipv6-config`.
Inspected base: `f131e4649168fe1c06758eff9f64a9d36653b41c`.
The registered worktree exists and the lead reports pinned-shell hooks ready.
Initial plan/state are committed. No remaining design dependency blocks these
three edits; live operational gaps below remain with the user.

### User correction: IPv6 prefix

The user explicitly corrected the new IPv6 prefix to 64 in `module.nix`.
This intentionally changes the old metadata prefix from 128 to 64. This amended
brief is sufficient for implementer0 to correct the same package and fold the
correction into its logical unmerged commit. Preserve IPv4 `37.205.11.114/32`.
The lead retains approval interpretation, claim and integration ownership; no
deployment or old host-address removal is included.

## Authorized scope and exact inventory

Replace mx2's published/configuration IPv6 `2a03:3b40:100::1:95` with
`2a03:3b40:101:a9::1`. The user reports the new address is already present and
will deploy, then arrange old host-address removal later. This package performs
no deployment, default-branch integration, runtime network change or removal.

| File and base location | Required edit |
| --- | --- |
| `cluster/cz.vpsfree/containers/mx2/module.nix:24` | Replace the sole `addresses.v6` address and change its prefix from 128 to 64, yielding `2a03:3b40:101:a9::1/64`. |
| `configs/public-dns/zone.vpsfree.cz.:28` | Replace mx2 AAAA; advance SOA serial at line 4 from `2026111000` to `2026120500`. |
| `configs/internal-dns/zone.vpsfree.cz.:76` | Replace mx2 AAAA; advance SOA serial at line 4 from `2026111000` to `2026120500`. |

If the base changes, preserve a monotonically newer serial rather than overwriting
a later concurrent serial. The inspected tree has exactly three old-address
literals and no new-address literals. Expanded-address and complete reverse-nibble
searches found no additional references.

Related references inspected and deliberately unchanged:

- Both zones' MX records name `mx2.vpsfree.cz`; its A stays `37.205.11.114`.
  SPF TXT records for `vpsfree.cz`, `lists.vpsfree.cz` and `proxy.vpsfree.cz`
  use `a:mx2.vpsfree.cz` and/or `mx`, not this literal IPv6. Updating AAAA changes
  their relevant address lookup without rewriting SPF policy.
- `configs/mx2.nix` forwards allowed domains to
  `prasiatko-mail.vpsfree.cz`. No mx2 IPv6 literal, explicit SMTP IPv6 source bind
  or address-specific allowlist was found. Keep relay domains, restrictions,
  queue behavior and Postgrey policy unchanged.
- `cluster/cz.vpsfree/containers/mx2/config.nix` keeps the same advertised name,
  certificate name, TCP ports, resolver and state version. The module retains
  container ID 27627 and deployment target `172.19.9.22`.
- `data/vpsadmin/containers.nix` maps mx2 to its hosting node and contains no IP
  needing replacement. Isolated tests use fixture addresses and remain unchanged.
- Confctl describes `addresses.v6` as machine-address metadata. Its primary
  address remains the first IPv4 address. The requested /64 corrects that
  metadata; editing it does not itself assign or remove a live address. The
  inspected site files have no mx2 network-interface assignment to edit; this
  package must not add one. This inspection does not certify the live host's
  address-management behavior.

## PTR boundary and DNS consumers

There is no tracked PTR entry for either address. Repository public-DNS reverse
zone declarations cover `2.0.0.4.b.3.3.0.a.2.ip6.arpa.` and
`3.0.0.4.b.3.3.0.a.2.ip6.arpa.`, not either affected address. Do not invent a
reverse zone or external management operation. The authoritative owner and live
PTR state are unverified; the user must verify/configure the new address's PTR
to `mx2.vpsfree.cz` through its actual owner and retain old-address recovery.

The public zone source is consumed by primary
`cz.vpsfree/containers/ns1`; ns2 and the ns0/ns3/ns4 zone configurations consume
secondary data. The internal zone is imported by four configurations:

- `cz.vpsfree/containers/prg/int.ns1`
- `cz.vpsfree/containers/brq/int.ns1`
- `cz.vpsfree/containers/prg/int.mon1`
- `cz.vpsfree/containers/prg/int.mon2`

Account for all four internal consumers in the user's deployment, plus public
secondary transfer/convergence. No edits to those consumer files are needed.

## Compatibility, deployment and recovery

No database, persisted format, protocol, API, input pin or software-version change
is involved. Postfix queues and Postgrey data retain their existing formats and
recovery requirements in `docs/operations/mx2.md` and the linked CentOS transition
guide. This address change does not retire that supported recovery path.

User-owned sequence, provided for planning rather than executed here:

1. Retain the old address operationally. Verify the new IPv6 reaches mx2's SMTP
   and HTTP-01 service, and verify its routing, PTR, primary-side acceptance and
   outbound source selection. A local configuration check cannot prove these.
2. Deploy the changed public primary zone and all internal zone consumers; verify
   authoritative serials and AAAA answers, public secondary propagation and
   internal resolver answers. Refresh mx2 metadata as part of the user's normal
   configuration deployment. Do not remove the old host address in this step.
3. Keep the old address while stale answers and existing connections can still
   reach it. Both zone files give mx2 the default 1-hour TTL. The waiting interval
   starts after relevant authorities serve the new data; TTL alone is not proof
   that a failed secondary or stale internal deployment has converged.
4. Verify IPv6 mail delivery, queue behavior, ACME reachability and new-address
   forward/reverse consistency. Hostname-based SPF authorization follows DNS;
   check that traffic requiring it does not continue sourcing from the old IPv6
   after the DNS authorization changes. Any needed source-binding/policy change
   is separate consequential scope for the lead, not an automatic addition.
5. Old host-address removal remains a later explicit user action after those
   checks. Keep this session open.

For rollback, restore the previous AAAA and metadata while the old address still
works. Publish DNS rollback with serials greater than the deployed serials;
simply restoring the older file/serial may not update secondaries. Retain the new
address during reverse propagation too, and preserve/drain accepted mail queues.

## Acceptance and verification package

Acceptance: exactly the three listed files change, with three address replacements
and two SOA increments, plus the intentional mx2 IPv6 metadata prefix change
from 128 to 64. No IPv4, hostname, MX, SPF, mail policy, input or runtime-network
changes. No old-address literal remains in project configuration.
Document externally managed/unverified PTR and production checks in the handoff.

Quick checks, run by implementer0 from the repository root in `nix develop`:

```sh
git diff --check
nix-instantiate --parse cluster/cz.vpsfree/containers/mx2/module.nix >/dev/null
nix-instantiate --eval --strict --json --expr \
  '((import ./cluster/cz.vpsfree/containers/mx2/module.nix) {config = {}; pkgs = {};}).cluster."cz.vpsfree/containers/mx2".addresses'
named-checkzone vpsfree.cz configs/public-dns/zone.vpsfree.cz.
sed 's/@fqdn@/ns1.int.prg.vpsfree.cz/g' configs/internal-dns/zone.vpsfree.cz. \
  | named-checkzone vpsfree.cz /dev/stdin
rg -n '2a03:3b40:100::1:95|2a03:3b40:101:a9::1|serial number' \
  cluster/cz.vpsfree/containers/mx2/module.nix \
  configs/public-dns/zone.vpsfree.cz. configs/internal-dns/zone.vpsfree.cz.
```

The internal check substitutes the same SOA placeholder as
`configs/internal-dns/default.nix`, using a representative real consumer name.
Confirm evaluated metadata has new IPv6 /64 and unchanged IPv4 /32; inspect both
zone serials and the full diff. Repeat the old-address search across the repository.
Run the normal Nixfmt/commit hooks without bypass. If BIND tools are absent from
the dev shell, use `nix shell --inputs-from . nixpkgs#bind -c named-checkzone ...`
with the same inputs. Do not add a permanent test suite for literal replacements.

Expected quick batch: under a minute once the development shell is ready. Missing
tools or a parse/zone failure return to implementer0 for bounded diagnosis. The
architect verified direct metadata evaluation at the unchanged base; the other
commands are a plan, not passing candidate evidence.

After all intended edits are committed and quick checks pass, the lead invokes
independent final review. Repository AGENTS requires a build for a changed
node/module; retain this post-review check under the lead's monitor coordination:

```sh
nix develop -c confctl build --yes cz.vpsfree/containers/mx2
```

No full-fleet build or three-VM mail-policy check is warranted by these literal
changes. The scoped build is still not deployment or proof of DNS propagation.
No agent deployment is authorized, including dry activation.

Implementer evidence: exact base/head, changed-file inventory and diff, commands
and results, commit-hook outcome, remaining operational gaps, and complete
base-to-head history conclusion. There are no migrations or dependency streams
in this package. Follow-up fixes remain with implementer0.

For the prefix correction, rerun focused Nix parsing/metadata evaluation, diff
checks and normal commit hooks. Reuse unchanged passing DNS validation rather
than rerunning it. Supply the new exact base-to-head range and amended diff for
affected final review. After that review, run the scoped mx2 build afresh because
metadata changed; do not treat an earlier build as validation of the corrected
head. The lead coordinates that build under the monitor workflow.

## Documentation decision

No project-documentation edit is useful for this address replacement. Existing
mx2 operations documentation already covers live-network limitations and queue
recovery; this one-time rollout order and validation evidence belong in session
records. The lead links this brief from state and retains the user-owned checks.

Session portal:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-update-vpsfree-ipv6-config/
