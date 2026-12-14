# Bunny upstream check, 2026-11-28

Package U, implementer0. Official public metadata/releases and targeted source
checked on 2026-11-28, approximately 17:32 UTC. No production access, project
changes, dependency resolution, builds or reproduction. This is recommendation
evidence, not proof that an upgrade fixes the incident.

## Current versions

- **Latest stable: 3.6.0**, published to RubyGems
  **2026-11-09T08:32:34.203Z**; GitHub release published
  **2026-11-09T08:33:07Z**. Tag source commit:
  `421fb437aa50c2fb5f14fcd275cb4db35d2ecad2`.
- No newer prerelease is listed by RubyGems. Its newest listed prerelease is
  **2.12.0.rc1**, published **2018-09-08T01:46:26.244Z**; it is older than both
  deployed 2.24.0 and latest stable. The queried GitHub release list contains no
  prerelease entries. There is no reason here to prefer a prerelease.
- Deployed **2.24.0** was published to RubyGems
  **2025-03-23T23:22:18.716Z**. It remains the newest 2.x entry. Its later GitHub
  release publication date is not the gem publication date. RubyGems `created_at`
  / `version_created_at` is used, not the reproducible-build placeholder
  `built_at` (1980-01-02 for recent gems).

Official evidence:
[all gem versions](https://rubygems.org/api/v1/versions/bunny.json),
[3.6.0 metadata/dependencies](https://rubygems.org/api/v2/rubygems/bunny/versions/3.6.0.json),
[2.24.0 metadata](https://rubygems.org/api/v2/rubygems/bunny/versions/2.24.0.json),
[3.6.0 release](https://github.com/ruby-amqp/bunny/releases/tag/3.6.0),
[GitHub releases API](https://api.github.com/repos/ruby-amqp/bunny/releases?per_page=100),
[tagged changelog](https://github.com/ruby-amqp/bunny/blob/421fb437aa50c2fb5f14fcd275cb4db35d2ecad2/ChangeLog.md).

## Changes relevant to this incident

Dates below are RubyGems publication dates, which can differ from changelog
headings and GitHub release creation dates.

| Release | Relevant official change | Incident relevance and limit |
| --- | --- | --- |
| [3.0.0](https://github.com/ruby-amqp/bunny/releases/tag/3.0.0), 2026-04-01 | Moves topology tracking from channels to session; adds channel reopening; removes versioned delivery-tag objects. | Significant recovery redesign and a major compatibility boundary. |
| [3.1.0](https://github.com/ruby-amqp/bunny/releases/tag/3.1.0), 2026-04-02 | Channel on-error callbacks run in a separate thread to permit blocking reopen without deadlocking; connection failure marks channels closed immediately. | Relevant thread/state changes; does not establish the incident's exact callers. |
| **[3.2.0](https://github.com/ruby-amqp/bunny/releases/tag/3.2.0), 2026-08-20** | **“Overlapping (concurrent) connection recovery attempts could leave a client permanently disconnected.”** Adds recovery mutex; sets open/starts heartbeats only after connection.open-ok; handles negotiation connection.close through recovery retry; applies read timeout earlier; a failed topology redeclaration no longer aborts all recovery. Also guards framesets for already closed channels and preserves Consumer identity/callbacks on recovery. | Strong match to the suspected overlapping recovery failure class. Release notes describe repeated failures/maintenance mode, not a proven fix for this node's duplicate channel.open. |
| [3.3.0](https://github.com/ruby-amqp/bunny/releases/tag/3.3.0), 2026-08-30 | Stops replaying passive declarations; fixes reversed exclusive/auto-delete recovery properties. | Relevant to queue recovery and exclusive RPC reply queues. |
| [3.4.0](https://github.com/ruby-amqp/bunny/releases/tag/3.4.0), 2026-09-18 | Ruby minimum becomes 3.2; TLS handshake honors connect_timeout, requiring openssl gem >=3.3. | Ruby3.4 satisfies minimum; packaging/TLS dependencies still need resolution. Incident used plain5672, so TLS change is not its explanation. |
| [3.5.0](https://github.com/ruby-amqp/bunny/releases/tag/3.5.0), 2026-10-26 | Recovery respects no_declare; responds to supported server consumer cancellation with basic.cancel-ok. | Additional topology/consumer semantics to preserve. |
| **[3.6.0](https://github.com/ruby-amqp/bunny/releases/tag/3.6.0), 2026-11-09** | Fixes consumer work-pool thread leaked by Channel#reopen; maintains delivery tags across reopen/recovery and drops stale acknowledgments. | Useful recovery/thread fixes, but no proof they explain shutdown-only ThreadError in this incident. Stale-ack handling must preserve application data semantics. |

No selected official release/changelog entry explicitly names the observed
`second 'channel.open' seen` incident signature. Newer is plausibly better here;
it is not an established incident fix.

## Targeted source comparison

Compared official tagged
[2.24.0 session.rb](https://github.com/ruby-amqp/bunny/blob/2.24.0/lib/bunny/session.rb)
with [3.6.0 session.rb](https://github.com/ruby-amqp/bunny/blob/421fb437aa50c2fb5f14fcd275cb4db35d2ecad2/lib/bunny/session.rb).

- In 2.24.0, recover_from_network_failure clears its recovering flag before
  recover_channels (lines780–802). In 3.6.0, handle_network_failure uses
  @recovery_mutex to admit one owner, returns if recovery is already active,
  and clears the flag in ensure (lines819–869), after the connection/channel,
  topology and completion-callback path.
- 3.6.0 recover_connection_and_channels retries recoverable failures
  (lines1011–1052); recover_channels still calls ch.open for registered channels
  (1089–1097). This is improved ownership, not a general guarantee against all
  duplicate opens from application lifecycle operations.
- 3.6.0 completion callback follows recover_topology and channel completion
  marking (848–852), which fits NodeBunny's need to gate publishing through
  topology restoration. The before callback runs at1014 before transport
  replacement1016, after the outer recovery handler has stopped reader/pools.
  Unregistering a timed-out channel in that callback therefore still has an
  identifiable location, but its safety/order with existing adapter locks is
  untested.

## Bounded nodectld compatibility assessment

Current adapter references come from [source-evidence.md](source-evidence.md),
plus a targeted read of canonical
[NodeBunny](https://github.com/vpsfreecz/vpsadmin/blob/07b9fca3a5d6e54d38aae96b5db6a520840c8e80/libnodectld/lib/nodectld/node_bunny.rb).
That revision is not proven byte-identical to deployed libnodectld.

| Surface | Checked fact / required upgrade consideration |
| --- | --- |
| Ruby and gem constraints | 3.6 requires Ruby>=3.2; deployed Ruby3.4.12 satisfies that minimum. Runtime dependencies are amq-protocol~>2.10, logger~>1 and >=1.7, openssl>=3.3, sorted_set~>1 and >=1.0.2. Canonical lock already has amq-protocol2.10.0, but libnodectld's ~>2.24.0 constraint blocks3.x. Constraint, lock and Nix gemset must be updated together; dependency availability/build compatibility was not tested. |
| Constructor / public calls | 3.6 still accepts the connection option Hash (session.rb146), NodeBunny's before_recovery_attempt_starts/after_recovery_completed callbacks (622/628), and Session#create_channel (399). Existing RuntimeError text “this connection is not open…” remains at402. Current adapter uses Session#create_channel, so the changed third positional argument of direct Bunny::Channel.new is not itself an observed incompatibility. |
| Private registry / timeout cleanup | NodeBunny reads @channel_mutex and @channels via instance_variable_get and snapshots channels under synchronize; 3.6 still defines them (222/230). unregister_channel remains (1442), close_transport remains (1479), and connection-wide reset_continuations/wait_on_continuations remain (1820/1825). Their presence is not a compatibility contract. Timed-out registration cleanup, channel-ID release and callback reentrancy/lock ordering need a focused adapter test. |
| Exceptions / continuations | 3.6 Channel#with_continuation_timeout still uses Bunny::Timeout.timeout; Bunny::Timeout aliases ::Timeout. ClientTimeout still subclasses Timeout::Error, and ConnectionClosedError remains. RpcClient's Timeout::Error rescue therefore has the expected class relationship. No runtime test establishes every exception path/text or continuation-cleanup behavior. |
| Channel / topology changes | 3.0 changes direct Channel.new construction, removes Queue/Exchange/Consumer recovery methods and VersionedDeliveryTag, and puts topology tracking in Session. Current ordinary direct/queue/bind/subscribe/delete/close calls are not identified as removed, but RPC exclusive server-named queue restoration and cleanup require validation. No use of removed recovery methods was identified in the retained S surface. |
| Ack / reply semantics | 3.6 stale delivery-tag acknowledgments are dropped across recovery. Retained S finds RPC subscribe uses its default acknowledgment mode and requests do not opt into publisher confirms. Preserve correlation IDs, exclusive reply queues, existing request retry policy and uncertain-write behavior; neither new delivery-tag handling nor optional confirm improvements authorize replay changes. |
| Callback locking | NodeBunny holds a channel-creation mutex while waiting for completion generation. Moving before/after callback work under that mutex can deadlock; a simple create gate alone is insufficient. Upstream recovery mutex does not prove existing wrapper lock interactions safe. Do not add an untested locking shim. |

Source references:
[3.6 gemspec](https://github.com/ruby-amqp/bunny/blob/421fb437aa50c2fb5f14fcd275cb4db35d2ecad2/bunny.gemspec),
[channel](https://github.com/ruby-amqp/bunny/blob/421fb437aa50c2fb5f14fcd275cb4db35d2ecad2/lib/bunny/channel.rb),
[exceptions](https://github.com/ruby-amqp/bunny/blob/421fb437aa50c2fb5f14fcd275cb4db35d2ecad2/lib/bunny/exceptions.rb),
[timeout alias](https://github.com/ruby-amqp/bunny/blob/421fb437aa50c2fb5f14fcd275cb4db35d2ecad2/lib/bunny/timeout.rb).

## Recommendation evidence and remaining unknowns

There is sufficient official evidence to prioritize a **3.6.0 upgrade candidate**
with only the needed existing-adapter adjustments, followed by a focused
recovery test. That test must cover channel-open timeout, partial endpoint
reachability, repeated connection failure during channel/topology recovery,
concurrent RPC create/cleanup, completion-callback progress and restored actual
publishing/consuming. Pins or the Ruby minimum alone do not prove compatibility.

A bounded nodectld recovery deadline with process/supervisor escalation is a
separate availability defense if useful work cannot resume. It is not proof of
the exact race and must preserve transaction/retry safety. Architecture owns
that recommendation; no implementation is authorized by this research.

Unknown: exact incident interleaving; whether3.6 fixes it; compatibility under
NodeBunny's private registry/timeout cleanup and locks; dependency builds and
actual broker/recovery behavior. No reproduction, upgrade or production change
was performed. Package U is ready for acceptance; source comparison is bounded
to the relevant recovery/adapter surfaces.

[Session portal](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-28-node21-network-investigation/).
