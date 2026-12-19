# Fix automated Alertmanager silences on node halt and reboot

## Goal and scope

Restore authenticated silence creation on both configured Alertmanager peers when a vpsAdminOS node shuts down. The observed failure is HTTP 401 on both peers. Start with `vpsfree-cz-configuration`; change another repository only if the evidence requires it.

## Approach

Trace the deployed configuration path, authentication contract and relevant history. Implement the smallest correction that preserves authentication, the hostname matcher, and both endpoint attempts. Do not send live silence requests, reboot hosts, change credentials, or deploy as part of local verification.

## Compatibility and deployment

Check the pinned client and ingress configuration and any mixed-version or credential prerequisites. Prefer a rolling, staging-first change and retain existing credentials unless the diagnosis establishes another need. Integration and deployment are separate from implementation.

## Documentation and checks

The architect owns the design and verification brief. Record the incident, evidence and rollout limits here; put any enduring non-obvious configuration invariant next to its owner. Run quick checks with dummy credentials and a local fixture, independent final review, and a representative configuration build where feasible.
