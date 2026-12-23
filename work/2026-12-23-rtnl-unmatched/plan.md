# Investigate RTNL release accounting

Explain why node2.stg reports multiple unmatched releases in one window.
Use read-only production metrics and existing reports, inspect the vpsAdminOS
collector and the running kernel's source and compiled call sites, and test
the explanation in an isolated VM. Compare observed counters with known
operations. Track investigation evidence for maintainers here. No product
or Linux edits, persistent format, compatibility or rollout changes, operator
action, node access or deployment. Preserve the existing reporting policy.
