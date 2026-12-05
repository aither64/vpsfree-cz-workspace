---
lifecycle: archived
---

# 2026-12-05-update-vpsfree-ipv6-config

## Status

- Phase: live relay test passed; internal DNS gap remains. Session identity verified against thread binding and
  both environment markers.
- User owns deployment and later removal of the old host IPv6.
- User now reports deployment completed and old IPv6 removed; explicitly asks
  to send a test message to `podpora@vpsfree.cz` through mx2. implementer0 owns
  one direct public IPv6 SMTP submission and read-only queue/relay verification.
  No further configuration mutation, deployment or outage simulation authorized.
- Integration approval: user said "merge it" in this conversation after the
  reviewed/published branch handoff; interpreted as explicit approval to merge
  `vpsfree-cz-configuration` into `master`, no other repository or deployment.
- User then said "wait" and corrected the new IPv6 prefix to 64 specifically in
  `module.nix`. No merge/push to master or claim acquisition had occurred.
  Integrating is held while correcting/reviewing this metadata change.
- User then directed "no need for a fresh build, fast-track it, merge". This
  explicitly waives the fresh scoped build and renews merge direction for /64.
  Retain focused quick checks/review; no new build is launched.

## Phases

- [x] Implementation
- [x] Local quick checks (corrected /64 metadata and hooks pass)
- [x] Independent final review (affected correction accepted, no findings)
- [x] Required scoped mx2 build (original passed; fresh build explicitly waived)
- [x] Feature branch publication / handoff
- [x] Deployment and old-address removal (user-reported)
- [x] Live backup-MX SMTP acceptance/relay verification (IPv4 ingress and primary handoff)
- [x] Integration (approved and verified on remote master)

## Packages

| Deliverable | Owner | Acceptance | Status |
| --- | --- | --- | --- |
| IPv6 reference inventory and sufficient brief | architect0 | Exact scope, transition invariants, focused checks | Accepted, amended to /64; [brief](design.md) |
| Configuration change, checks, commit and evidence | implementer0 | Accepted brief including /64, no unintended address removal | Accepted; [packet](review-packet.md) |
| Independent final review | reviewer0 | Complete committed range, history and migration conclusions | Corrected range accepted; [report](review.md) |
| One test email through mx2 to podpora | implementer0 | Direct SMTP acceptance + relay evidence, no duplicate accepted mail | Accepted; [evidence](mail-test.md) |

## Next actions

- User can check the labeled test email in podpora. Internal DNS authorities
  still need the new AAAA deployed; IPv6 ingress needs an IPv6-capable source.
- Session stays open. No further integration remains.

## Documentation

- [Accepted design and rollout brief](design.md): exactly three files; no
  repository prose update useful for literal address replacement. Existing
  `docs/operations/mx2.md` remains authoritative for mail/queue recovery.
- PTR for the new address is not managed by a tracked zone; user must verify it
  through the actual owner. Zone default TTL is one hour. Retain the old address
  until authorities and internal consumers converge and mail/source selection is
  verified; DNS rollback needs a newer SOA serial.

## Repositories

- `repos/vpsfree-cz-configuration.git` and
  `worktrees/2026-12-05-update-vpsfree-ipv6-config/vpsfree-cz-configuration`.
- Branch: `2026-12-05-update-vpsfree-ipv6-config`.
- Initial base: `f131e4649168fe1c06758eff9f64a9d36653b41c`.
- Final corrected head: `6e02eefacbf12b65dbb25a17df625ec55d090d88`.
- Previous /128 head: `5b2e951e338ddfb8a0660974c0f1dd1cc772ca5a`
  (historical review/build only; amended before integration).
- One logical commit; three files, six insertions/deletions. No migrations,
  superseded history or repeated update streams.
- Published exact corrected head on feature branch and remote `master`, verified
  by fresh `git ls-remote`. Worktree clean; hooks retained.

## Commands run

- `dev-session current`: verified exact bound slug.
- `dev-session team list ... --as-is`: Full team; architect0 and implementer0
  have workspace_write, reviewer0 is independent/read_only; saved settings kept.

## Results

- Live relay test passed: exactly one test accepted by mx2 at 10:32:42 UTC,
  queue `6284D69196`, Message-ID
  `<mx2-ipv6-20261205T102549Z-14e8c11d@mx2.vpsfree.cz>`. After normal greylist
  wait, RCPT/DATA250 via direct IPv4, TLS1.3 CA/hostname validation passed.
- Queue-specific log evidence shows primary IPv6 temporary greylist, then same
  queued message accepted by `prasiatko-mail.vpsfree.cz[37.205.15.53]:25` as
  `079A81A2D22` at 10:32:43 UTC, `dsn=2.0.0 status=sent`, and local queue removed.
  No duplicate or outstanding mx2 test item; all command effects ended. This
  proves normal forwarding/primary SMTP acceptance, not inbox visibility,
  outage queueing or IPv6 ingress. See [mail-test.md](mail-test.md).

- Live IPv6 attempt from aitherdev at 10:25:49 UTC failed before SMTP with
  `OSError errno101 Network is unreachable`; no MAIL/RCPT/DATA or message sent.
  Both public authoritative servers serve new AAAA, new-address PTR resolves
  mx2; aitherdev cached resolver still returned old AAAA.
- Original user asks for mail through mx2, not IPv6-only; lead authorized direct
  IPv4 test to 37.205.11.114 and told user the IPv6 reachability limitation.
  No routing/configuration repair, source-host change or duplicate mail.
- Direct IPv4 connected from aitherdev `172.16.106.40:40800` to
  `37.205.11.114:25` at 10:27:24 UTC. STARTTLS TLS1.3, system CA and mx2 hostname
  verification passed. MAIL FROM null accepted250; RCPT podpora rejected
  `450 4.2.0 Greylisted for 300 seconds` at 10:27:25 UTC. No DATA/queue/message
  acceptance. Same-token normal retry scheduled by owner after 10:32:26 UTC;
  no policy bypass or queue flush.
- Prague and Brno internal authoritative servers still serve old AAAA, while
  public ns1/ns2 serve new. User notified internal DNS deployment remains needed;
  no production DNS/service mutation performed by this check.

- Corrected /64 metadata parse/eval, diff and required hooks passed; IPv4 /32
  and DNS unchanged. Published correction with exact old-head force-with-lease;
  comparison captured for final base/head. Focused independent review by same
  reviewer0 accepted complete final range with no findings, no obsolete history,
  no migrations or repeated streams; unchanged docs/DNS conclusions retained.
- User explicitly waived a fresh build and renewed integration direction.
- Lead integrated from prepared detached target using `git merge --ff-only
  6e02eefacbf12b65dbb25a17df625ec55d090d88` with no hook errors, then pushed
  `HEAD:refs/heads/master` over SSH. Fresh `git ls-remote` verified remote master
  exactly `6e02eefacbf12b65dbb25a17df625ec55d090d88` at 10:11 UTC.
- Repository claim `a78af252-515c-4338-babb-659fedc58ac4` was held only for fresh
  checks/merge/push/remote proof, then explicitly released and resulting
  `released` state verified at 10:11:31 UTC. Both command sessions ended exit0;
  no unfinished effects. No machine claim/deployment. Feature refs retained;
  session/worktrees left open. No applicable push CI workflow per prior evidence.

- Integration prep stopped cleanly on user hold: no claim, merge, default push or
  source correction then in flight. Prepared detached target at base:
  `worktrees/2026-12-05-update-vpsfree-ipv6-config/configuration-merge-target`.
  Pinned shell profile: `configuration-integration-dev-shell` ->
  `/nix/store/kpq24600rlbg16mvbqws0nx19ka6r16f-nix-shell-env`.
  Target bundle/hooks/signature-verifying listing pass; no hook bypass.
- Original comparison captured successfully before correction. Prefix brief
  amendment accepted; implementer0 released to correct /64 and consolidate the
  logical unmerged commit. Previous /128 review/build receipts remain historical.

## Earlier execution evidence (historical /128 head unless stated)

- Team dispatch initially refused during a provider transition. Read-only status
  confirmed it became applied; unchanged UUID retry dispatched architect0.
- Shared workspace has unrelated edits; preserve them and stage only owned paths.
- Initial tracking committed as `95e6c95dd` before project changes.
- Worktree creation completed with branch and manifest registration but checkout
  hook exited 78 due ambient Bundler gems. Exact worktree was clean;
  implementer0 owns pinned-shell hook setup, following the existing
  [worktree hook note](../../notes/vpsfree-cz-configuration/2026-11-26-worktree-hook-environment.md).
- implementer0 completed pinned-shell `bundle check` and
  `bundle exec overcommit --install` successfully (Ruby 3.4.12); worktree clean.
- Architect inventory: three old IPv6 literals (mx2 metadata and public/internal
  AAAA); SPF uses the hostname. PTR lies outside tracked reverse zones.
- Provider assignment refusal was `workspace provider transition is reserved;
  wait for completion or recover it`. Read-only `workspace-host provider status
  vpsfree-cz` later showed applied; no foreign state mutation or recovery used.
- Native `report_to_lead` refused implementer0 caller identity despite verified
  roster membership. CLI same-session messages deliver successfully; retain
  original settings and use that transport. Native reporting discrepancy remains
  unresolved, outside the configuration change.
- User passed the workspace errors to the responsible session and directed us
  to continue this task. No separate workspace investigation or messaging grant
  is authorized by that statement.
- Accepted implementation evidence: metadata parse/eval, both zone checks under
  pinned BIND 9.20.31, stale-reference checks, clean tree, and mandatory hooks pass.
  Lead targeted acceptance inspected the complete five-line diff. See packet.
- Final review assigned to independent retained reviewer0, native thread
  `01a24588-6a9e-7541-b5b3-d2f67efa2e43`, saved `gpt-6.1-sol` / `xhigh`.
  Risk: high because SMTP/DNS rollout and rollback ordering matter. Lanes:
  general, architecture/repetition, scope/proportionality, risk/compatibility.
- Final review passed with no findings, explicit sound history, no migrations,
  no repeated update streams, and documentation placement/preservation accepted.
- Runtime monitor status failed inventory verification and explicitly submitted
  no action; use the monitoring skill's standalone watcher fallback for the
  post-review scoped mx2 build. No workspace-tool investigation undertaken.
- Standalone watcher `/root/mx2_build_watch`, installed `gpt-6-luna` / `low`,
  launched the exact reviewed-head scoped build once. Selected package:
  `/nix/store/sgif9rrq4q0ysqzaqzqaag8p7aszcjcm-dev-workspace-0.2.0`;
  catalog SHA256 `21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f`,
  full-access/approvals-never native utility policy. Full local log:
  `mx2-build.log` (verified Git-ignored and untracked).
- Scoped build passed exit 0 on reviewed head, run once, about 87 seconds;
  command session 91199 ended with no ongoing effects. Generation:
  `2026-12-05--10-47-50`; derivation:
  `/nix/store/jxzvy7r4bjdb3nwdap9w1qz10v8nl93w-nixos-system-mx2-26.05.20261202.02c2b5b.drv`.
  No kernel compilation indication. No deployment performed.
- Publication accepted. No CI workflow applies to feature pushes; only scheduled/
  manually dispatched daily-update targets master. Branch run list empty, exact
  head has zero checks/statuses. See packet's publication receipt.
- Portal comparison capture refused during another applying provider transition.
  Not a deployment/publication blocker; defer capture until before future
  integration, without repairing foreign transition state. User assigned workspace
  tooling to its responsible session.

## Portal

- https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-update-vpsfree-ipv6-config/

## Open questions

## Cleanup
