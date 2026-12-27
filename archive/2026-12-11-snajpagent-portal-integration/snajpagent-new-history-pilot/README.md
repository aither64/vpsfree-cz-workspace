# Installed snajpagent New and history pilot

A disposable NixOS test VM exercises one lead through the existing internal
New and history implementations. The VM keeps the native owner running while
one Web test process exits and a second opens the same receipt. The two
processes use the exact candidate package and trusted guest-only inputs. A
separate test derivation adds one same-package Go test to a copy of the portal
source. The installed application and host helper come from the ordinary
candidate and module.

## Inputs

| Input | Exact revision or identity |
| --- | --- |
| Portal, installed host module and tracking writer | `aither64/dev-workspace@c855d7991d85dfed8f99bf5c6fffb7812a2a8831` |
| Internal New, history and attached-owner verification in that revision | `f3ea4004f96b63356c35b2ab2b96a8cdb1dd6588`, `7e1434f6268926777cdfdcf6b3867b4c8c52eb83`, `0cc4e528f5e7c40ac83039e972e123ee2c370c99` |
| Pilot-local native input, shared by the portal package and Python response fixture | `vpsfreecz/snajpagent@9a88bb9babba15f2af9715e324c8f60e9f860a41`, `sha256-9v4whNvGk5ilpclaycIRFGINGnYpdurSh1Bad4ol2I0=` |
| Expected native bundle | `/nix/store/n7wac8bskfqnbny62p4zgqhn8c6mf9hq-snajpagent-0.99.9-9a88bb9b` |
| Portal and test VM nixpkgs | `NixOS/nixpkgs@a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4` |
| Native nixpkgs | `NixOS/nixpkgs@dd3cfcafd3168dacca0c76edcb40f60247041ade` |
| Required cached VM kernel | `/nix/store/q0l4jdiipfm38m9xd5gra3yv3b6mzm03-linux-6.18.49` |

The portal flake and lock files are byte-identical between the host-only
portal revision `e8bbf7f99a9bae4eed3d0bbd29bf1963698b4904` and the selected
New/history revision. [The copied host-only lock](src/flake.lock) is the
transitive lock baseline. [The fixture flake](src/flake.nix) selects the
new exact portal revision and makes its snajpagent input follow the same
locked native input used by the tests. The baseline lock retains the old
portal NAR. The approved runner will resolve the updated portal NAR
and save the effective graph and derivation/output paths before building.
Those artifacts remain pending.

[The original host-only pilot](../snajpagent-host-pilot/README.md) retains
its sources, candidate identity and evidence. This fixture uses
`/home/developer/new-history-pilot`, `/home/developer/new-history-private`
and `/home/developer/runtime-new-history` inside a separate marked VM. The
copied host checks use separate host and worker request IDs. Runtime state,
helper binaries, and provider inputs never come from the host workspace.

## Prepared command

After the lead approves the exact source and applicable independent review
allows the pilot, verify the selected portal revision is published and use
this single watcher command from the session tracking directory.

```text
["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-12-11-snajpagent-portal-integration/snajpagent-new-history-pilot/run.sh", "attempt1"]
```

The runner rejects existing attempt paths and roots, verifies the source
hashes and KVM, checks the exact resolved input graph, and refuses a missing
local kernel or a dry-run plan that needs to build it. It roots the
candidate, the guest Web test binary, and the VM result separately under
the session's `gcroots/` directory. Complete sources and results are
identified in this directory. The old host-only roots have distinct names.

Estimate five to ten minutes with a warm cache for the separate Web binary,
candidate build, VM assembly and two-process proof. This estimate carries
no cancellation deadline. Retain the exact plan and outputs if substitutions
or compilation require longer. No build, VM, watcher, service registration
or long check has started.

## Verification matrix

| Stage | Required evidence |
| --- | --- |
| Candidate and guest guard | Rooted normal app, pinned native bundle, independent test binary, exact copied module, cached kernel, guest-only marker, UID 1000 and restricted VM network |
| Fresh trusted New | Fixture-only private registry read fresh, exact selected profile, private transition and authority, new work destination, accepted immutable schema-6 receipt, tracked New writes real schema 8 and ready rev 3 |
| Initial dispatch | The separate fixture render marker distinguishes raw text from rendered wire. The original browser UUID, native operation and rendered hash match durable issuance. The original native receipt is committed `input_received` at a positive sequence |
| Model exchange | The exact loopback render yields one `POST /v1/responses` and one terminal response, using the pinned native test's SSE envelope. Separate counts identify token and catalog requests. The gateway uses an inert synthetic marker, the workspace enrollment directory is empty, the guest starts with a cleared environment, and no fallback is configured |
| First history GET | Existing handler returns the exact native thread and two stable committed item IDs using the production passive current-owner proof and warm helper. Synthetic content has an explicit generation-bound empty redaction admission |
| Fresh Web process | Cold replay reopens the same receipt without a renderer or a registration callback for package roots. Original invocation, staged worker, owner, initial sequence, receipt digest and rendered hash agree across two OS PIDs |
| CLI and history together | The real packaged CLI attaches using the full retained native ID outside scratch. The second Web process issues the same GET during the verified native controller lease. Native peer and journal frontier stay identical. Fresh newest page retains both item IDs and the provider POST count remains one |
| Host and exact drain | Installed `LoadCredential` reproduces the frozen launch bytes. Unit, cgroup, mount and UID match the authenticated supervisor and owner. Separate tmp sentinels verify both mounts. Wrong invocation is refused. Exact stop drains the cgroup, leaves one native ID and preserves the idle journal bytes and backing scratch sentinels |

The Python driver uses genuine HTTP GETs over guest loopback and an actual
native CLI. The authorizer is a fixture-only file for one workspace. Public
New UI, browser rendering, production redaction, real providers, account
enrollment and lifecycle archive remain outside this test. VM success
requires the final `PASS` evidence record. A failed or unstarted VM
establishes no installed runtime result.

## Source and evidence

- [Same-package test](src/snajpagent_new_installed_test.go)
- [Two-process guest driver](src/probe.py)
- [Adapted host assertions](src/host_probe.py)
- [Runner](run.sh) and [source hashes](source.sha256)
- [Pause checkpoint](checkpoint.md)
