# RTNL response policy investigation

Check recent post-rollout captures against local watchdog delays and estimate
how early the available evidence distinguishes individual and shared
contributors. Compare the value of a reversible pause with recovery cost,
false positives and recurrence. Give operators a proposed sequence for
testing selective automatic responses, reporting incidents to owners and
protecting other guests. The user asked for a recommendation. No policy
implementation, node changes, notifications or deployment.

Review the vpsAdminOS watchdog, collector, oomd and osctld contracts, the
vpsAdmin node event and incident pipeline, and site configuration.
Consider lifecycle changes, incomplete observations, older components,
operator freezes, data safety and rollback. Use anonymous aggregate evidence
from central logs and Prometheus. Record findings here. Implementation
would need separate verification of attribution, recovery and delivery.
Reference docs remain vpsAdminOS docs/os/oomd.md and
docs/os/rtnl-watchdog.md and vpsAdmin docs/incident-escalation.md.
