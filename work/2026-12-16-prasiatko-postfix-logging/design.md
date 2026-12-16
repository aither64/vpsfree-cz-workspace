# Mail and log forwarding design

## Interfaces and boundaries

The Debian host is outside confctl. The logger owns one explicit exception
for 37.205.15.53/32 on its existing TCP syslog port. No UDP or exporter port
access. Register the forwarded identity cz.vpsfree/containers/prasiatko with
the exporter as Debian, without optional collectors. Existing container
rotation covers that path. No new listener, parser, retention or fleet change.

On the sender, set alias_maps to the current local hash map. Remove only
libsasl2-modules-sql if its installed version is recoverable and no other user
is configured. Keep Postfix's separate MySQL maps and saslauthd PAM stack.
Preserve existing main.cf settings and local logs. Forward all normal syslog
facilities from the current input sockets in fleet protocol format with the
container name in the wire header only. Use the existing private listener IP,
TCP 11514 and an independent, bounded queue with nonblocking enqueue and
retry. As in the fleet, this is plaintext syslog, without journal metadata.
An outage beyond queue capacity loses forwarded copies. Local files continue.

## Verification and release

- Compare active mail settings and alias and domain lookups before and after.
  Check package ownership, candidate validation and backups. Verify SMTP
  greetings, AUTH advertisement and fresh workers. Observe natural traffic
  without attempting any user login. The later explicit request authorizes
  a single inbox delivery test.
- Validate rsyslog syntax, forwarded identity, local files and both sockets.
  Check the receiver-only Nix diff, existing log checks and firewall and
  exporter values. Require independent final review and a confctl logger build.
- The receiver can precede or follow the sender. The operator deploys log.int
  and can return to the previous generation. Verify receipt afterwards. Until
  then retries and a bounded backlog are expected. The sender rollback restores
  the saved package and Postfix config, reloads Postfix, removes the new rsyslog
  include and restarts rsyslog. Preserve any spool if reverting.
- No application data or schema changes. No production logger change, account
  changes, credentials, legacy warnings outside the four messages, or unrelated merges.
