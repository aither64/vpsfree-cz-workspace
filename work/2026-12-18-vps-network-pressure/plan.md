# Protect co-tenants during network overload

Design a node-local response for incoming and outgoing overload. Compare
extending osctl-oomd with a separate service. Decide how to identify a VPS
despite shaping, verify network relief, restore access after 60 seconds,
handle recurrences and deliver incident reports during management outages.

Study vpsAdminOS, vpsAdmin and the site routing configuration as read-only
references. Reconcile the proposal with today's node24.prg measurements.
Cover upgrades, recovery, administrator intent and reporting to the correct
owner. Use the coordination design brief for implementers and operators.
Keep the proposal separate from product documentation until implementation.

Verify against existing code paths and representative counter intervals.
Specify tests and rollout criteria for a future implementation. No production
intervention, changes to applications, branch publication or deployment.
