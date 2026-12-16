---
lifecycle: active
---

# Prasiatko Postfix and central logging

Lead in this chat owns implementation and checks. User owns logger deployment.
Merged on master at 03d13e93. Awaiting user deployment of log.int.
Next verify a new sender record at the receiver. See [design](design.md) for dependencies,
recovery, routing and the logger's generated rules.

- [x] Diagnose the repeated errors and compare the two hosts
- [x] Start tracking and register configuration worktree
- [x] Prepare sender changes and receiver branch
- [x] Check, commit and review
- [x] Apply and verify prasiatko changes locally
- [x] Build and publish receiver branch for user deployment
- [x] Confirm recipient acceptance via SMTP
- [x] Merge after verification
- [x] Send the explicitly requested test and verify server-side delivery
- [ ] Verify central receipt after user deployment

## Scope and evidence

- Branch 2026-12-16-prasiatko-postfix-logging in worktrees/2026-12-16-prasiatko-postfix-logging/vpsfree-cz-configuration from
  ecffb6037ef481804dcde614f2b7e0c73c3be96c (origin/master).
- No prior session binding. Created a new tracking session without starting
  a duplicate Codex thread. No retained roster, use standalone final review.
- Read-only journal counts through 22:57 CET on Dec 16 showed 474 smtpd
  workers with the same four startup messages. Worker 1160155 subsequently
  accepted a message with three sent deliveries. No authenticated submission
  observed. No test accounts used.
- postconf and dpkg distinguish Postfix MySQL maps and PAM MySQL from the
  unconfigured Cyrus SQL plugin. rsyslog and journal forwarding are active
  locally. TCP 11514 to 172.16.4.1 timed out from 37.205.15.53 and the live
  receiver firewall lacks this source. TCP reachability after deployment
  remains unverified.
- Worktree registration exists despite the Overcommit post-checkout hook
  reporting missing gems. The project Nix shell installed the gems and the
  hook passed when rerun with git hook run post-checkout.
- See [plan](plan.md). Operational details belong here and in the operator
  handoff. No archived artifacts or service registrations.

## Committed configuration and review scope

The user directed us to fix the four startup errors and configure the Debian
sender after explaining the plan, with receiver deployment reserved to the
user. This is a high risk review of mail, authentication dependencies and
staggered log delivery. Check general, architecture, proportionality and risk
lanes. Standalone reviewer from installed delegated catalog (no retained team).

- Base ecffb6037ef481804dcde614f2b7e0c73c3be96c. Complete series and diff in
  the clean worktree, git log and git diff from that base to head.
- f20880f3862adecbbafb022fd9aa2b902b35d29f fixes a removed NixOS test
  option independently of the sender.
- 03d13e930a1c2539ca1be654251f9c028b1e3db5 adds the receiver rule and
  exporter entry with their acceptance checks. No obsolete changes, input
  streams, migrations, new protocols or database changes.
- Nixfmt, git diff --check, Overcommit and both log-reader-access and
  syslog-exporter-config flake checks passed. The first check had failed
  before the generated logrotate.conf source fix. Logger build follows review.
- The deployment operator's guides docs/operations/syslog-exporter.md and
  docs/operations/log-reader-access.md still explain the unchanged listener,
  archive and reader contracts. An inline comment explains the sole external
  sender exception. This individual execution and recovery belong here.

## Prasiatko operations

Only smtpd had the SQL plugin loaded. No configured SQL auxprop consumer found.
The installed plugin passes dpkg verification. The simulated removal affects
only libsasl2-modules-sql. The unrelated dhcp3-client and dhcp3-common
transitional packages lack md5sums. Leave them alone. Prepared private backups
in /root/2026-12-16-prasiatko-postfix-logging on prasiatko. main.cf.before,
rsyslog.conf.before, authenticated apt download of libsasl2-modules-sql
2.1.28+dfsg1-9 amd64 verified against APT SHA256. One domain map test matched
and 28 local aliases were read. Both running and staged rsyslog configurations
passed rsyslogd -N1. Staging passed before sender activation.

The sender is Debian outside the configured machine registry. Use the same
host-specific lock for preparation and activation with target and baseline
checks. Remove only this plugin using dpkg, set alias_maps = hash:/etc/aliases
by enabling the existing commented line, then reload Postfix. Restore main.cf.before and install the
saved .deb if necessary. Install the following staged rsyslog include under
/etc/rsyslog.d/90-vpsfree-central.conf, revalidate, restart and verify. Remove
the include and restart to revert. No repo tracks the Debian host.

```
# Match the fleet's RFC 5424 format and container path only on the wire.
template(name="vpsfreeCentral" type="string"
  string="<%PRI%>1 %TIMESTAMP:::date-rfc3339% cz.vpsfree/containers/prasiatko %APP-NAME% %PROCID% %MSGID% %STRUCTURED-DATA% %msg%\n")

# The receiver can be offline during deployment. Keep local delivery independent.
*.* action(
  name="vpsfreeForward"
  type="omfwd" target="172.16.4.1" port="11514" protocol="tcp"
  template="vpsfreeCentral"
  action.resumeRetryCount="-1" action.resumeInterval="60"
  queue.type="LinkedList" queue.filename="vpsfree-central"
  queue.size="10000" queue.maxDiskSpace="256m"
  queue.saveOnShutdown="on" queue.timeoutEnqueue="0"
)
```

Effective alias_maps was hash:/etc/aliases, nis:mail.aliases. A copy with
the one existing local-map line uncommented parsed with postconf -c. The
four MySQL map settings compared equal. Effective Cyrus smtpd.conf uses
PLAIN and LOGIN with pwcheck_method saslauthd, the daemon runs with PAM
and /etc/pam.d/smtp uses pam_mysql.so. Before reload the localhost EHLO
returned 250 and advertised STARTTLS and AUTH PLAIN LOGIN. No password test.

The two quick check outputs on aitherdev had registered roots under this
session's gcroots directory. Release after completing the quick checks.
- quick -> /nix/store/9z5k5i54hwacz3g7p172rn5mdy68rzjd-log-reader-policy
- quick-1 -> /nix/store/y0w9l7bdxn0s4djcg2rbgrii692sg98z-syslog-exporter-config

## Trust decision

Independent review flagged sender trust as Important. The user explicitly
requested the fleet logging mechanism for the organization's own mail server.
Accept this static sender as a trusted peer like mx2 on the same TCP listener.
The firewall authorizes the source address, and rsyslog trusts the submitted
hostname for archive paths and metric attribution. This is host trust, not a
per-process or cryptographic identity check. The new sender uses a fixed wire
name, and the rule covers exactly one TCP port and one source /32. Revoke
the rule before reassignment or any change to the host trust boundary.
No broader subnet, UDP grant, new receiver protocol or fleet-wide changes.

Review complete on 03d13e93. Standalone /root/review gpt-6.2-sol xhigh from
the installed delegated team default covered all four lanes. No Blocking
findings, redundant streams, obsolete history or migrations. The Important
trust decision is recorded above. Advisory checks cover worker messages,
delivery, queue and archive verification, with no credential testing.
Native utility /root/build_watch is assigned the confctl build (gpt-6-luna
low, full access, catalog 150d39be29740ba97d00cb69f043705f38d8c54f518a20098c3f856cb1536d4a).

## Approval and execution

The user's follow-up in this chat reads "when verified, merge the
vpsfree-cz-configuration change." It approves integration of the reviewed
branch into vpsfree-cz-configuration master after verification. The user
still handles log.int deployment. The next user message reconfirmed the
sender changes and requested a podpora@vpsfree.cz acceptance check.

Prasiatko, Dec 16 CET. At 23:20:41 removed only libsasl2-modules-sql via
dpkg, enabled the existing commented line, checked the exact diff, ran
postfix check successfully and reloaded Postfix. Domain query, all MySQL
map settings, 28 local aliases, chroot sockets and EHLO capabilities matched
baseline. Postfix check also reports unrelated deprecation, unused Mailman
settings and smtpd.conf ownership warnings. At 23:21:06 installed the tested
rsyslog include and restarted rsyslog. Both sockets, the forwarding worker
and journal and mail markers reached the expected local files as prasiatko.
Remote TCP connection pending. Startup errors absent from fresh workers.
Keep the root-only sender backups for operator rollback. Spool is writable
by rsyslog under /var/spool/rsyslog.

Both MySQL virtual_mailbox_maps and virtual_alias_maps (email2email) matched
podpora. First SMTP RCPT from aitherdev at 23:23:09 deferred by Postgrey
for a new envelope, delay 180 seconds. RSET without DATA.
Feature head 03d13e93 published and confirmed. No push workflows configured.
First build prompt stopped at EOF. Fresh /root/logger_build verification
utility assigned the noninteractive build on the same head and lock.

Pre-merge inspection confirmed the complete reviewed two-commit series,
unchanged base ecffb603 and exact head 03d13e93, clean worktree, no obsolete
approaches or dependencies, no migrations. No GitHub Actions run on the
feature commit. Quick-check roots verified and removed once no longer
needed. The log receiver VM fixture uses UDP with its firewall disabled,
so it does not exercise this TCP-only addition.

Two newly accepted messages on prasiatko had sent deliveries by 23:24 CET.
Three timeout deferrals were older queue retries. Rsyslog is retrying TCP
while the receiver still lacks the rule. Local mail and system files work.

At 23:26:24 CET an unauthenticated retry from aitherdev over port 25 on
prasiatko-mail.vpsfree.cz returned 250 2.1.5 Ok for RCPT TO podpora@vpsfree.cz
with an empty MAIL FROM. Postgrey logged pass after 195 seconds. RSET and
QUIT succeeded. No DATA in that first check. This verifies envelope acceptance,
not final delivery to the mailbox. Through 23:26:33 five SMTP workers and
33 connections showed zero of the original four messages, with seven sent
delivery records. A successful authenticated submission has not been
observed. No SMTP passwords were tested.

Logger build passed (confctl build -y cz.vpsfree/containers/prg/int.log)
on 03d13e930a1c2539ca1be654251f9c028b1e3db5. Inspected the built firewall
(one TCP rule /32), rsyslog file naming, rotation pattern and exporter JSON.
Retain the registered generation root on aitherdev in the feature worktree
at .confctl/generations/cz.vpsfree:containers:prg:int.log/2026-12-16--23-24-28/toplevel
pointing to /nix/store/zx7s6sihsfw2ixqy03x9gwpml4zwa0jn-nixos-system-log-26.11.20261211.66c57d8
for the operator's deployment. Reassess after deployment or supersession.

## Completion and handoff

The released integration claim was 3cb4a1ac-de91-460e-8c78-9e2c1264b5eb.
The temporary clean checkout fast-forwarded from ecffb603 to
03d13e930a1c2539ca1be654251f9c028b1e3db5 with hooks enabled. Verified
both refs on GitHub over SSH after the push. Released the claim, removed
the temporary target checkout and kept the feature branch. No push CI run.
The logger was not deployed. Operator deployment target is
cz.vpsfree/containers/prg/int.log. After deployment, check the queue drains,
a fresh line reaches /var/log/remote/cz.vpsfree/containers/prasiatko/log
and the exporter counts the new identity. Until then retries are expected.
If TCP still times out, check routing from the sender before changing rules.

Post-reload sample through 23:33 CET showed five smtpd workers, 52 connections,
zero original messages, 14 sent deliveries and continued PAM MySQL queries.
Observed deferrals were older queue retries. No credentials were used for
a successful authentication test. Private backups and the package remain
in the root-only recovery directory on prasiatko.

The user then explicitly requested a test email for their inbox. Sent one
labeled Czech test, P1612-7F3B, to podpora@vpsfree.cz from aitherdev over
SMTP with STARTTLS. The first TLS handshake stopped before MAIL because
the certificate is self-signed. Verified the exact installed certificate
over SSH and pinned it for the successful connection. Postfix assigned
C0800258BB5 at 23:34:24 CET, virtual delivered to Maildir with DSN 2.0.0,
then qmgr removed the queue entry. No access to mailbox contents.
