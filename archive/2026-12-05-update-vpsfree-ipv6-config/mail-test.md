# mx2 relay test

## Current result

**Passed: one test message was accepted by mx2 and forwarded successfully to the
primary.** At `2026-12-05T10:32:42.415987Z`, mx2 returned DATA
`250 2.0.0 Ok: queued as 6284D69196`; at `10:32:43.038364Z`, its delivery log
recorded primary acceptance `250 2.0.0 Ok: queued as 079A81A2D22`, `status=sent`,
then removal of the local queue entry. No second accepted message was sent.

Direct IPv6 ingress remains unverified because aitherdev has no IPv6 route.
The authorized direct IPv4 test verified STARTTLS and normal relay forwarding.
Both internal DNS authorities still answered the removed old IPv6 at test time;
public ns1/ns2 and the new address's PTR were correct.

The user requested this message to `podpora@vpsfree.cz` through mx2 and reported
the new configuration deployed and the old IPv6 removed. The lead clarified
that direct IPv4 is authorized within that request. No outage simulation,
configuration change, network repair, service action or queue flush is included.

## Message and transport identity

- Token: `mx2-ipv6-20261205T102549Z-14e8c11d` (unchanged across pre-DATA attempts).
- Message-ID: `<mx2-ipv6-20261205T102549Z-14e8c11d@mx2.vpsfree.cz>`.
- Subject: `[TEST] mx2 backup MX IPv6 relay check 14e8c11d`.
- From: `Codex mail relay test <postmaster@mx2.vpsfree.cz>`.
- Null envelope sender: `<>`; sole recipient: `podpora@vpsfree.cz`.
- Source host/EHLO: `aitherdev.int.vpsfree.cz`.
- Direct public SMTP endpoint: `37.205.11.114:25`; no local mx2 injection,
  authentication, trusted localhost submission or silent address fallback.
- Each connect/socket operation has a 20-second timeout. The sender records
  DATA attempts and refuses automatic resubmission if one has occurred.

Settled body for the IPv4 attempt:

> This is a test message requested during the mx2 IPv6 change. It was submitted directly to mx2.vpsfree.cz at 37.205.11.114 for podpora@vpsfree.cz to check backup MX forwarding after its IPv6 change. No action is needed.

## Attempt evidence

At `2026-12-05T10:25:49.538839Z`, an explicit AF_INET6 connect to
`[2a03:3b40:101:a9::1]:25` failed immediately with `OSError: [Errno 101] Network
is unreachable`. No connected local/remote socket, SMTP/TLS exchange, recipient
response, DATA response or queue ID exists for that attempt. Read-only route
inspection confirmed `RTNETLINK answers: Network is unreachable`, no global IPv6
address and no IPv6 default route on aitherdev. No repair or alternate host used.
IPv6 ingress remains unverified.

At `2026-12-05T10:27:24.802568Z`, AF_INET connected from actual local socket
`172.16.106.40:40800` to remote `37.205.11.114:25`. Greeting:
`220 mx2.vpsfree.cz ESMTP Postfix`. STARTTLS returned `220 2.0.0 Ready to start TLS`
and negotiated TLS 1.3 / `TLS_AES_256_GCM_SHA384`. System CA-chain and hostname
verification succeeded for `mx2.vpsfree.cz`; certificate SAN matches that name,
issuer Let's Encrypt YE2, validity `2026-11-06T19:31:56Z`–`2027-02-04T19:31:55Z`.
Certificate SHA256:
`c706203230917a7473dca88dcb7b4878692161f6ec5d19e26a3ae168d72341b1`.

`MAIL FROM:<>` returned `250 2.1.0 Ok`. At `2026-12-05T10:27:25.328042Z`, RCPT
returned:

```text
450 4.2.0 <podpora@vpsfree.cz>: Recipient address rejected: Greylisted for 300 seconds
```

No DATA was sent on this rejected attempt. QUIT returned `221 2.0.0 Bye`; the
command/socket ended. The explicit temporary rejection allowed a normal retry
of the same message after the interval.

## Accepted retry and primary forwarding

The one wait utility completed at `2026-12-05T10:32:27.000199Z` (exit 0, command
session `33009` ended). No sending occurred in that utility. The parent retried
the same token/Message-ID after the interval. At `2026-12-05T10:32:42.059766Z`,
the actual socket was local `172.16.106.40:45942` → remote `37.205.11.114:25`.
STARTTLS again verified the same mx2 certificate and negotiated TLS 1.3.

- `MAIL FROM:<>`: `250 2.1.0 Ok`.
- `RCPT TO:<podpora@vpsfree.cz>`: `250 2.1.5 Ok` at `10:32:42.406491Z`.
- DATA start: `354 End data with <CR><LF>.<CR><LF>`.
- Final DATA: `250 2.0.0 Ok: queued as 6284D69196` at `10:32:42.415987Z`.
- QUIT: `221 2.0.0 Bye`; sender command session `6261` ended exit 0.

Read-only log-reader query matched only this queue ID or Message-ID in mx2's log.
Relevant log evidence (source timestamps use UTC+01:00):

```text
2026-12-05T11:32:42.403836+01:00 cz.vpsfree/containers/mx2 postfix[323950] 6284D69196: client=unknown[172.16.106.40]
2026-12-05T11:32:42.413880+01:00 cz.vpsfree/containers/mx2 postfix[323954] 6284D69196: message-id=<mx2-ipv6-20261205T102549Z-14e8c11d@mx2.vpsfree.cz>
2026-12-05T11:32:42.414412+01:00 cz.vpsfree/containers/mx2 postfix[322204] 6284D69196: from=<>, size=888, nrcpt=1 (queue active)
2026-12-05T11:32:42.750102+01:00 cz.vpsfree/containers/mx2 postfix[323955] 6284D69196: host prasiatko-mail.vpsfree.cz[2a03:3b40:fe:1c3::1] said: 450 4.2.0 <podpora@vpsfree.cz>: Recipient address rejected: Greylisted, see https://postgrey.schweikert.ch/help/prasiatko.html (in reply to RCPT TO command)
2026-12-05T11:32:43.038364+01:00 cz.vpsfree/containers/mx2 postfix[323955] 6284D69196: to=<podpora@vpsfree.cz>, relay=prasiatko-mail.vpsfree.cz[37.205.15.53]:25, delay=0.81, delays=0.18/0.03/0.34/0.25, tls=may, dsn=2.0.0, status=sent (250 2.0.0 Ok: queued as 079A81A2D22)
2026-12-05T11:32:43.038679+01:00 cz.vpsfree/containers/mx2 postfix[322204] 6284D69196: removed
```

The primary's first IPv6 relay endpoint temporarily greylisted the recipient;
mx2 then delivered the same queued message successfully to the primary's IPv4
endpoint. Primary SMTP acceptance is established, not final mailbox visibility.
No further submission, queue flush, server mutation or broad log read occurred.

## DNS observations

Bounded read-only DNS checks on 2026-12-05 around 10:24–10:26 UTC:

- Public authoritative ns1 (`37.205.9.232`) and ns2 (`37.205.11.51`) both
  answered mx2 AAAA `2a03:3b40:101:a9::1`, TTL 3600, authoritative flag set.
- New-address PTR resolves to `mx2.vpsfree.cz`.
- `vpsfree.cz` MX records remain priority 10 `prasiatko-mail.vpsfree.cz` and
  priority 15 `mx2.vpsfree.cz`.
- Aitherdev's resolver answered old AAAA `2a03:3b40:100::1:95`. Explicit
  nonrecursive queries to both internal authorities `172.16.9.90` and
  `172.19.9.90` also answered the old AAAA authoritatively, TTL 3600. This is
  not solely a local cache observation. No DNS change was made during this test.

## Logs, wait and limits

`log-reader@log.int.prg.vpsfree.cz` access succeeded using ordinary SSH identity
selection. mx2's log is readable at
`/var/log/remote/cz.vpsfree/containers/mx2/log`. Delivery searches were scoped
to this Message-ID/token and the resulting queue ID; no unrelated mail body read.

The complete SMTP transcript is [mail-test-transcript.log](mail-test-transcript.log),
verified Git-ignored and untracked before writing. It contains only this test's
commands, known body, responses, socket/TLS metadata and outcomes.

One fresh greylist-wait utility uses selected package
`/nix/store/sgif9rrq4q0ysqzaqzqaag8p7aszcjcm-dev-workspace-0.2.0`, validated catalog
SHA256 `21d167b143a8deb5d47120ccecfdd1b8d5010e28bcbc469a20af615d9251635f`, watcher
`gpt-6-luna` / `low`, full-access / approvals-never policy. It waits only until
the normal retry time and does not send mail, change policy, retry or diagnose.
The parent retains the one authorized send decision and subsequent log trace.

Final DATA acceptance and downstream primary queue evidence establish normal
forwarding. Primary outage queueing, inbox visibility and IPv6 ingress from
aitherdev remain untested. All SMTP, SSH and wait commands have ended; there are
no running operation effects. No duplicate accepted message or outstanding mx2
queue entry remains for this test.

Session:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-12-05-update-vpsfree-ipv6-config/
