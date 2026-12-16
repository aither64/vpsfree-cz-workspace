# Prasiatko Postfix and central logging

Eliminate the repeated NIS and Cyrus SQL startup errors on prasiatko.int.vpsfree.cz.
Preserve existing MySQL lookups, SMTP AUTH and delivery. Forward new messages to
log.int.prg.vpsfree.cz like the NixOS fleet. The user authorized changes on the
Debian sender and requested a configuration branch for the receiver. The user
will deploy the receiver. No log.int activation. Integration is now approved after verification.

## Approach

- Verify dependencies and rollback first. Use the existing local alias map
  without NIS. Avoid the unconfigured Cyrus SQL module while keeping
  postfix-mysql, saslauthd and the PAM MySQL module. Prefer a scoped change
  when it works. Keep failed login and ordinary error reporting intact.
- In vpsfree-cz-configuration allow only the sender IPv4 address to reach
  the existing TCP rsyslog service. Include its log identity in the exporter.
  Follow existing container file naming and rotation.
- Configure Debian rsyslog, leaving local delivery intact. Use the internal
  address as the sender cannot resolve the receiver name. Bound forwarding
  backlog so the delayed receiver deployment does not block local logs.

## Compatibility, checks and recovery

No database, API or message format migration. Match the deployed fleet syslog
protocol. Check Postfix configuration, plugin ownership and post-reload worker
logs, rsyslog syntax and local delivery. Check the generated firewall, exporter
and rotation with focused Nix checks, independent review and a logger build.
The user owns receiver activation. Verify receipt afterwards. Roll back via
saved sender configuration and package state, or the prior logger generation.

## Documentation

Use the configuration repository's existing log-reader-access and syslog-exporter
operations guides. Session state owns the individual changes, verification,
rollback details and deployment handoff.

## Updated instructions

The user subsequently requested merge into the configuration repository's
default branch after verification, and a recipient acceptance check for
podpora@vpsfree.cz. The user still owns deployment of log.int. Test the
envelope only, without sending DATA, and respect the normal greylist delay.

After the envelope check the user explicitly requested one test message
for their inbox. Send only to the same support address, mark the subject
as a test and follow the queue ID to server-side delivery.
