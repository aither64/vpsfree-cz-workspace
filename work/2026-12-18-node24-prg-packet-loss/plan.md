# Packet loss on node24.prg on 18 December 2026

Investigate the operator's report of packet loss and identify the VPS associated
with the event, if the evidence supports attribution. Use the Prague log reader
and both production Prometheus monitors. Check host kernel events, interface
traffic, drops and probe failures against peer nodes and a pre-event baseline.
Compare per-container RX and TX with the host veth counters and verify the
exporter's perspective before identifying a source or a destination.

Only use read-only production access. The configuration and vpsAdminOS
repositories are references. No project edits, deployment, compatibility
changes, traffic filtering or VPS actions are planned. Record event times,
evidence limits and recovery checks in state.md for other operators. Leave
raw records on the logger and monitors.
