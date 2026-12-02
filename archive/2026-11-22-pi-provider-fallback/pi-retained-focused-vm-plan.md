# A-only packaged transition: disposable VM boundary

This is a plan and cost estimate, not an executed test. The reviewed A-only
application is `4dd565e4e2238e299baee52dd1e6fa0fd16ac38c` on
`f3bd843f9858b87cef66d0949706f8af16ba9b13`, composed from the site snapshot
`5a4748bb992a86497060de6d72e4e2e289d8a4a8`. The realized packages are
`/nix/store/60kkim4kzpy1cp2qvbbyfyd4n5nvy3jf-dev-workspace-0.2.0` and
`/nix/store/jzn0wlyjmm886ya8qzscdc6mhm8aprb1-dev-workspace-0.2.0`. Keep the two
private roots recorded in `pi-retained-app-roots.log` until lead disposition.
If the deployed base changes, this remains baseline evidence; do not install
it over a newer base.

## Measured cost and limits

`pi-retained-focused-vm-estimate.log` records a configured-substitutes dry plan
of 31 local derivations and 7 substitutes (2.6 MiB download / 14.0 MiB
unpacked), no planned kernel or bootstrap rebuild. It uses the session-creation
VM's host module and ordinary machine settings with the two exact app outputs
in the guest closure. It drops browser, maintenance-target and test TLS extras.
The test script hard-fails if run; this is a closure estimate, not a final test
identity, isolation proof, timing estimate or pass. The final script and guest
network/claim additions will change the closure. Reconfirm their exact plan and
obtain the lead's acceptance before realization or VM execution. No full
browser/maintenance suite or production test seam.

## Narrow driver, five checks

1. Reuse `nix/tests/session-creation.nix`'s ordinary guest registration, private
   roots, real installed portal/host/supervisor/Manager, and ready proof collector.
   Supply the predecessor and candidate as immutable paths. Compare installed
   provider/model/team/worker/runtime/contract bytes before creating any scope.
   No host profile, auth, socket, or coordination mounts. No VM NAT, routed
   external interfaces, DNS or proxy; deny outbound traffic by default for both
   address families. Claim and registration inputs must be wholly guest-owned.
2. Before any synthetic input, prove the site endpoint address is assigned to
   a guest-local interface, the route stays local, the finite fixture owns its
   listening socket/port, and the effective egress policy cannot route outside
   the guest. Adapt only the disposable responder/request assertions to the
   installed primary model and Responses API. Install only synthetic private
   auth and never run a host-side probe of the configured endpoint.
3. Create one predecessor-owned ready Solo scope with a single finite synthetic
   initial input. Capture original request/launch/config and ordered account map,
   ready authority/handle and applied settings revision, history and original
   Accepted receipt, and live supervisor and worker identity. Create a separate
   coherent stopped pre-native owner under the existing stopped-creation rules:
   accepted immutable intent and matching failed/paused receipt, creating
   journal with no native marker/generation/result, revision-one creating
   binding, no completion evidence. Use existing ownership fixtures or ordinary
   publication boundaries; do not relax privacy, manufacture native proof, or
   retry that owner to get across the gate.
4. Use ordinary claimed package transition only if the guest can independently
   prove the claim, native registration and unchanged maintenance. Preserve
   the exact stopped bundle. Verify the candidate executable behind authenticated
   portal/Manager read, with original ready generation, ordered bindings, exact
   settings/policy revision, original history and receipt unchanged. Compare
   timestamps/pids/observed host and fake endpoint effect counts against the
   captured baseline; no Pi restart, Configure, Create, Send or recovery retry
   caused by this read or transition. A certified preflight-only result must be
   reported as preflight-only, not as a profile switch; the ready Manager read
   is a separate required observation, not a preflight projection.
5. In a separate disposable copy/refreshed guest snapshot, alter one private
   retained config byte or its package-root link without changing the other
   owning evidence. Require the authenticated read to refuse before any new
   native effect. Do not poison the successful ready case or repair its state.
   Preserve compact identity/hash/effect logs and retire the guest and fixture
   roots through their owner.

Stop before sending any synthetic input if route, egress, socket ownership or
exact package identity is unknown. Stop on external routing, unknown guest
claim/registration, unrelated package work, native effects or state drift. A
real claim bootstrap and coherent stopped bundle still need an exact disposable
fixture: the existing Ruby preflight driver stubs external claim/registration
boundaries, and the existing VM only restarts the portal with a different test
catalog. Do not bypass the claim or conflate those existing paths with the
requested transition. No VM, profile transition, or live state was exercised.
