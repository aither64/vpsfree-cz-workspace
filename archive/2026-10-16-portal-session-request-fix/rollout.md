# Aitherdev rollout

Status: deployed, verified live, and all three authorized master targets merged.
Final merged-source deployment and acceptance also passed. Normal coordinator
finalization is next; the reservation is retained until that succeeds.

Authorization: original deployment instruction covered aitherdev system switch and
application profile activation. Later user direction, "you can merge the fix after
deployment", covered the runtime, configuration and workspace fix branches into
master. Initial deployment and live acceptance completed before those merges.

Final integrated sources:

- dev-workspace: 2483b4eba6d3388bcbed0659f089f0e6edbe11bf
- vpsfree-cz-configuration: 29a9589f724829b2b1717a1a26b4d2c3f14165b3
- workspace: 90f878616573e3f16b444e3a28709293c0f552d2

Initial successful jobs6109ea54/5601d037 are retained with live-after.json. Final
system6894cf6a/profile725af212 succeeded and actual live identities match both
receipts. See final-live-acceptance.md, live-final-after.json and
post-integration-status.json. Integration run48f5faf2 owns completion and the
reviewed certified workspace replacement3755->90f8. No manual release or replay.

Original review/deployment refs, snapshots, attempts and GC roots remain retained.
No schema/state migration or coordinated fleet update is required.

The remaining paragraphs preserve earlier rollout preparation and recovery context.

The initial live check sent an intentionally invalid request ID with the browser
notification field. It returned HTTP 400 `unknown session request field`,
confirming the observed parser bug without admitting or creating a session.
Credentials were read privately and are not in this record. See live-before.json.

After successful exact-source builds and browser acceptance, prepare machine and
profile snapshots with review/check evidence. Record actual user deployment
approval for each exact snapshot, request one deploy-first aitherdev reservation
listing all three integration obligations, then submit machine activation and a
profile activation dependent on its success. Retain operation receipts and
reservation during feedback. Current shared state has a held machine owner;
recheck before submission and wait for the native queue to grant this owner.

Acceptance: exact profile package and /run/current-system/system-profile match
worker receipts; authenticated portal serves the icon markup and updated CSS;
notification true/false pass the field allowlist to invalid-ID rejection while
unknown fields still fail. Local integration tests prove real accepted requests.
No extra live Codex session is needed for that boundary check. Inspect desktop
and narrow recovery screenshots and successful clipboard evidence.

Recovery: profile selection is forward-only. Reconcile original jobs if an
activation effect is uncertain. Preserve journals, roots, artifacts and ownership.
A failed system/profile command does not prove no effect. Never force-release or
bypass the coordinator; deployment approval does not permit integration.

Earlier unsubmitted machine snapshot:
sha256:bf7c464064b39e07a2a3334db3f59c24662f581858f62caf300e6066e1b442e4.
The application candidate was already built and verified at
/nix/store/cb37xvqwlsvlps3916sbqqpbfvc9yr7n-dev-workspace-0.2.0.
Profile preparation refused while another session's archive and cleanup journals
remain unfinished. The user was asked for explicit recovery scope; no foreign
records were changed and no activation was submitted. See state.md.

Queued job identities and current ownership are recorded in state.md and
refreshed-deployment-jobs.json. Do not reuse earlier unsubmitted snapshots.


Final integrated-baseline consumer candidates (publication complete):
configuration 512af2a455ceed47d9460fcbbb929889cc58d0e2 over aed7d507 and
workspace 4f372416cc80476d6dff40ed0b9d3fb07dd68fa8 over 6bebd5ee, selecting
unchanged runtime 053c0ad2. Retained independent final-refresh-review.md accepted
both exact rebases and complete histories with no findings/no migrations.
These are new source candidates, not the snapshots currently queued. Original
refreshed-review.md and refreshed-verification.md stay frozen. Exact final
consumer checks are running; record results before preparing refresh snapshots.

Aitherdev ownership moved normally from update-codex to
2026-10-16-reservations-menu-refresh. Its first system attempt required a baseline
refresh before activation; it now holds the machine while its owner prepares that
refresh. Our jobs are unchanged and have no attempts. Do not refresh against a
moving foreign final baseline or bypass its held reservation. User was asked to
finish review/integration in that session; no response is implied by elapsed time.
