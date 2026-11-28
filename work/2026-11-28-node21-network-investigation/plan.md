# 2026-11-28-node21-network-investigation

## Goal

Today around 17:30, node21.prg dropped out of network due to high rtnl lock latency. This let to nodectld losing connection to rabbitmq cluster. it did not manage to recover its rabbitmq connection. I had to restart it. check the logs on log.int and find the root cause.

## Affected repositories

- Read-only reference: vpsadmin (nodectld and AMQP client), vpsfree-cz-configuration (logging/deployed inputs), vpsadminos if needed to interpret host events.
- No implementation, deployment, restart, integration or lifecycle action requested.

## Approach

Investigate the 2026-11-28 event around 17:30 Europe/Prague. Establish collector timestamps, correlate the network/rtnl incident with nodectld's disconnect, recovery attempts and manual restart, then match the decisive error to the deployed or pinned client code. Distinguish the initial network trigger from the reason reconnection did not restore service.

The retained architect owns investigation planning and synthesis. implementer0 owns bounded central-log extraction; implementer1 owns independent read-only source diagnosis. The lead accepts evidence and maintains tracking. Stop at a supported root cause and minimal recommendation; preserve unknowns rather than broadening into unrelated kernel or resilience work.

## Decisions

- Central-log route: documented SSH access to log.int.prg.vpsfree.cz; inspect node host and runit streams, then broker logs as needed.
- Evidence and findings stay in this session. Production access is read-only; never record credentials.

## Compatibility and deployment

No changed interfaces or deployed inputs. Record exact source/client versions where evidence permits. A future fix needs its own implementation and validation scope.

## Documentation

Readers: the operator investigating node21 and maintainers of nodectld. Current incident findings belong in investigation.md, with log-evidence.md and source-evidence.md for traceability; architect owns design.md as the bounded investigation brief. No reusable product documentation change is planned.

## Testing plan

No build or application test is needed for the read-only investigation. Acceptance requires timestamped logs, a matching recovery code path, explicit confidence and gaps, and the smallest recommended correction. Routine investigation findings and evidence do not trigger automatic final change review.
