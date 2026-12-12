# Runtime history consolidation receipt

Status: consolidation complete at `d25b346de208a88e7113b4196b24a3f8a751f594`; tree/index clean. Exact content/input equivalence and bounded quick checks passed. Independent final review and native/VM execution remain pending.
This receipt records history/content equivalence, not final review or native/VM execution.

- Session: `2026-10-28-workspace-deploy-speed`; implementer0, retained Sol/xhigh.
- Runtime worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-10-28-workspace-deploy-speed/dev-workspace`.
- Fresh SSH target: `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6`; no remote runtime feature branch.
- Rewrite base: `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6`.
- Original head: `6b2b9c45825b17e49df5fc321eabcc0748903dc2`; tree: `e82988cc7a77b7f7d160dbdc3e6bdc1c4a92c9ff`; tree/index clean.
- Preserved local branch: `2026-10-28-workspace-deploy-speed-pre-consolidation-6b2b9c45`.
- No declared hook framework, core.hooksPath unset, default hooks directory has no active executable hooks. No hook bypass.
- Client published two-commit series `5830018..2ee1e8c` remains unchanged.

## Supported predecessor provenance

Already-default/deployed predecessor context, excluded from rewrite and own unmerged review range:

```text
cc106266345ebe5e3332561c7143947bc1415b69 communication: allow user-approved exchanges between session leads
e9153e614e44766d0f0efd6721b34b7bf2f4c14a portal: distinguish communication between sessions in the transcript
d0a9c5f6dc38220bed45d0d7ef631768ad538203 codex: retain retry proof after explicit recovery sends
fd9128a1c2dd81202c9b09b76e640e816f020524 portal: allow dropping pending sends without retrying
2beb55e23c4058660b8f414992739cb31f6031f8 portal: organize session settings into content tabs
2caa94192dcd058d7ba030d9ef7830a18c0ea0d6 portal: display durable session messages in the Codex transcript
```

## Original own series

```text
8c0b01c19e258018c5bcafe6c0d5e3284d3e2804 portal: cancel ordinary requests during shutdown
126d432fae0b299a93c9714ceea237834347c233 deps: select codex-web conditional steering support
b97417eee222af3d9c21f4ecfeb9e8fc5781af0c host: add package switch decision and timing diagnostics
95cc03e57a8ff40840c4928d34f4976a21ee00ad maintenance: retain update readiness and cancellation state
88a904827f2d2a62e96bcca8a29da84876db6cc0 maintenance: add concurrent acknowledgement transport
866470e2a53e0a25404278359aa297bb621f7a9d maintenance: document acknowledgement startup and call bounds
2c2a8a1194405ee2ff07592f32d733152e007b8c test: copy switch helpers into the host package fixture
96f7de2cdf7d94b156e9f2fb003086f516555a65 deps: select structured Codex RPC error data
90c9f27ea554e8cd883443048d9456e9c45c67b9 test: cover native maintenance wait and drain
9ee2f7a73ef66ae503144bea8404ba22a9952409 portal: show workspace update progress and cancellation
10bd740bf9da67109495255c730d074e40bbd2f7 maintenance: return retry-wait after confirmed call expiry
95723adffcf042c291d5fb98c76bac8d90682035 test: add production workspace maintenance VM acceptance
60426a9b2e076ccd130a373d5277570fb73cc6dd maintenance: verify native waits and retain startup admission
82bf25d92d175e1d7308f6fbd2597da0bd9617e5 test: expect source recovery before target activation
178d224ea279ce8bf256eab65ff5d7ce16e02296 ci: run maintenance acceptance with VM acceleration
6b2b9c45825b17e49df5fc321eabcc0748903dc2 maintenance: drain active work for workspace package switches
```

## Intended seven groups

1. HTTP: `8c0b01c1`.
2. One final client pin: `126d432f` + `96f7de2c`, selects client `2ee1e8c` directly.
3. Diagnostics: `b97417ee`.
4. Final end-to-end maintenance: `95cc03e5`, `88a90482`, `866470e2`, `2c2a8a11`, `10bd740b`, `60426a9b`, `6b2b9c45`. Introduces final schema/reader/worker/MCP/startup/host/recovery/packaging together; copied-helper fixture belongs with its library.
5. Operations UI: `9ee2f7a7`.
6. Native fixture: `90c9f27e`, after production verifier APIs.
7. VM acceptance plus KVM CI: `95723adf`, `82bf25d9`, `178d224e`; final source-recovery assertion only.

## Original complete input graph

Exact lock graph at the frozen head; source blobs are retained by the preserved Git ref.

```json
{
  "nodes": {
    "bun2nix": {
      "inputs": {
        "flake-parts": [
          "llm-agents",
          "flake-parts"
        ],
        "nixpkgs": [
          "llm-agents",
          "nixpkgs"
        ],
        "systems": [
          "llm-agents",
          "systems"
        ],
        "treefmt-nix": [
          "llm-agents",
          "treefmt-nix"
        ]
      },
      "locked": {
        "lastModified": 1790001035,
        "narHash": "sha256-1/SLBjSYBzDdDhvLQ83wrzBakyS/xNGgtxHGNuveOEQ=",
        "owner": "Mic92",
        "repo": "bun2nix",
        "rev": "07a5bfc8ac36c5370199343fa620b69f63186e33",
        "type": "github"
      },
      "original": {
        "owner": "Mic92",
        "ref": "llm-agents",
        "repo": "bun2nix",
        "type": "github"
      }
    },
    "codex-web": {
      "flake": false,
      "locked": {
        "lastModified": 1793209504,
        "narHash": "sha256-ikMRc8MsH73b0liht5AOEwk8HWBeRpA5rJgFQiHXi8U=",
        "owner": "aither64",
        "repo": "codex-web",
        "rev": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
        "type": "github"
      },
      "original": {
        "owner": "aither64",
        "repo": "codex-web",
        "rev": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
        "type": "github"
      }
    },
    "flake-parts": {
      "inputs": {
        "nixpkgs-lib": [
          "llm-agents",
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1790898470,
        "narHash": "sha256-zTwuwezD0w3hpga6a6P8emidzAZFyWqlNeRBlpWOOl8=",
        "owner": "hercules-ci",
        "repo": "flake-parts",
        "rev": "024633cd702b10285db5cb19b40ad48d2399ba60",
        "type": "github"
      },
      "original": {
        "owner": "hercules-ci",
        "repo": "flake-parts",
        "type": "github"
      }
    },
    "llm-agents": {
      "inputs": {
        "bun2nix": "bun2nix",
        "flake-parts": "flake-parts",
        "nixpkgs": "nixpkgs",
        "systems": "systems",
        "treefmt-nix": "treefmt-nix"
      },
      "locked": {
        "lastModified": 1792920017,
        "narHash": "sha256-a4mZGtaldWR0DIsFbLgj9DI/5lVGbKDgQ6tbb2vWPfo=",
        "owner": "numtide",
        "repo": "llm-agents.nix",
        "rev": "ea188d2f072e0ec8d5b71245e228803672801a22",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "llm-agents.nix",
        "rev": "ea188d2f072e0ec8d5b71245e228803672801a22",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1792116957,
        "narHash": "sha256-EjZqHKObBfIOeHZnMRVV87HB3pPq/WBkmRJWyFxmZu8=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "f20cd90e28fe0403873f473b29e42662cd86e8c4",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs_2": {
      "locked": {
        "lastModified": 1788405554,
        "narHash": "sha256-r2f1oUwixlgq9zOdYLqJLfS/lWBT60/IITjhTKI59JU=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-26.05",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "codex-web": "codex-web",
        "llm-agents": "llm-agents",
        "nixpkgs": "nixpkgs_2"
      }
    },
    "systems": {
      "locked": {
        "lastModified": 1791244623,
        "narHash": "sha256-uuanbkFk8a313Zfrxdcz8Us/yQtaxNnKJtX8v0ZPpd8=",
        "owner": "nix-systems",
        "repo": "default",
        "rev": "d36eeed142f88b5a636f2e3856a53c61654cf29b",
        "type": "github"
      },
      "original": {
        "owner": "nix-systems",
        "repo": "default",
        "type": "github"
      }
    },
    "treefmt-nix": {
      "inputs": {
        "nixpkgs": [
          "llm-agents",
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1791885023,
        "narHash": "sha256-C3alQ2MEt0zVrUSho5NUDo3jmhbff72++bfwoqT9Omo=",
        "owner": "numtide",
        "repo": "treefmt-nix",
        "rev": "0d6d739a833ba9a9c93034862e4a7b061a062a1c",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "treefmt-nix",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

## Original evaluated identities

Evaluation only; no build or native execution.

```json
{
  "assembledNativeDrv": "/nix/store/cjzwaczgsvfi41749cxvvl8cbfjfwjbb-codex-package-0.164.0.drv",
  "assembledNativeOutput": "/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0",
  "catalog": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json",
  "codexWebRevision": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
  "codexWebSource": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source",
  "codexWebVersion": "v0.0.0-20261028174504-2ee1e8cf3df1",
  "goModulesDrv": "/nix/store/39klc7204iwizxzvw6nkmfgff5zimczf-dev-workspace-0.2.0-go-modules.drv",
  "goModulesOutput": "/nix/store/0k4kbb2amx8fl4vxfv9wqjl88dw5r27v-dev-workspace-0.2.0-go-modules",
  "nativeDrv": "/nix/store/w0byl70npn8n740k0cqv0nca24kakn6i-codex-0.164.0.drv",
  "nativeOutput": "/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0",
  "packageDrv": "/nix/store/8mqayb31x529j92d82w4nphm93323mxb-dev-workspace-0.2.0.drv",
  "packageOutput": "/nix/store/k7gn9h4yz86vwp2am2yi97wf0jx6mai0-dev-workspace-0.2.0",
  "source": "/nix/store/skgi41r5kwyb92qwljz8zjizjgzxlk8s-source"
}
```

## Original content hashes

```json
{
  "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json": "049042aaadcf2f19722fa1e893f926d2bdbd4d0ff092d80704ff4256e2a45fb1",
  "flake.lock": "7c8d439b3bd233518440dd95e0c66682e47963e670ceb89f327b73219911ed45",
  "flake.nix": "525282d8c056c496876084daa1a0ca4a64d39547a4af42c8c9aeef6d5439d17f",
  "nix/workspace-portal.nix": "d90c64bb5dc644a5004b0b7779ce31559ffb82568f115e70dd69a71cb43519da",
  "portal/go.mod": "e67aacf3b71f9463765a7e3515bbccc9336802eac6c189e467cbb04f5a76d32f",
  "portal/go.sum": "c4832cadff2537aa657d909280674fb9ac80864f98d2e5ced49c953cf8a2992a"
}
```

## Existing quick evidence

The lead accepted the frozen source batch: full Go, maintenance/command races, host 256 runs/3444 assertions, and dev-session 5 runs/23 assertions. Full context and classified earlier failures remain in `implementation-evidence.md:236` and `state.md`. Existing raw evidence identities:

```json
{
  "/tmp/workspace-maintenance-sanitized-quick.log": {
    "bytes": 2259,
    "sha256": "0c6513df654ffbfc6792e5a5978b5c9fda3d5c75c54e1ce6ad8666b1ce964416"
  },
  "/tmp/workspace-maintenance-sanitized-quick.sh": {
    "bytes": 620,
    "sha256": "afe4a8ffaf0c24126e1f974c1b527e48f26b3104e79034810fae173837136bf5"
  },
  "/tmp/workspace-maintenance-sanitized-quick.status": {
    "bytes": 2,
    "content": "0",
    "sha256": "9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa"
  }
}
```

Tree equality alone does not establish Nix check reuse; exact evaluated derivation/input identities will also be compared. No native/VM execution or publication is authorized here.

## Persisted-format inventory

No database, native protocol-version, or submission-ledger migration. New private schema-1 `maintenance/<operation UUID>/operation.json`, `maintenance/active.json`, and `maintenance/startup.json` (including one-use startup grants) first appear with final fields and matching capability readers/worker in group 4. The initial schema definition includes worker/activation/source-recovery fields; no transitional schema reader is preserved merely for superseded development commits. Earlier supported session/lifecycle/reporting/cluster/submission/retry formats remain supported. Lead and owner receipts establish no deployed or externally consumed new maintenance state; only disposable quick-test state exists. The inherited deployed six-commit lineage is retained unchanged.

Session: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-28-workspace-deploy-speed/

## Rebase execution

Ordinary interactive rebase/fixup onto exact base, with no autostash/ref updates or hook bypass. Exit status: `0`.

## Consolidated result and exact equivalence

- Final head: `d25b346de208a88e7113b4196b24a3f8a751f594`; tree `e82988cc7a77b7f7d160dbdc3e6bdc1c4a92c9ff`.
- Own review range: `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6..d25b346de208a88e7113b4196b24a3f8a751f594` (fresh local origin/master merge-base after SSH fetch).
- Six supported predecessor commits remain unchanged ancestors.
- Clean tree/index; no conflicts, source edits, reset/clean/stash or hook bypass.
- Exact old/new tree IDs match; `git diff --exit-code 6b2b9c45825b17e49df5fc321eabcc0748903dc2 d25b346de208a88e7113b4196b24a3f8a751f594` passed with no output.
- Complete lock graph and all recorded source/module/vendor/catalog hashes match.
- Re-evaluated all original source/package/goModules/client/native/assembled-native/catalog identities: every field matches, including package and goModules derivation paths. No build or package selection occurred.
- Full ordinary range-diff: [history-consolidation.range-diff](history-consolidation.range-diff), SHA-256 `37275800ed2ad3b580e3f33ae10709fe292c743168b1671ace1fe4831d1e2c24`. Its expected aggregation differences are listed below; unchanged functional groups are patch-equivalent.

```text
8c0b01c19e258018c5bcafe6c0d5e3284d3e2804 portal: cancel ordinary requests during shutdown
4fee4df1b250502fbb30c5c817ac8d3b2eed585e deps: select structured Codex RPC error data
4993a9c19d01c66a5aca92e7a934f185889dd6ba host: add package switch decision and timing diagnostics
75bdb7594c9b8ce12c8c836d7bafb74fa39402f7 maintenance: drain active work for workspace package switches
a85b533de908e66b1f08546fd7178a557e6fad1d portal: show workspace update progress and cancellation
48fef40e13661fdad571df767c197e2cc49462e0 test: cover native maintenance wait and drain
d25b346de208a88e7113b4196b24a3f8a751f594 test: add production workspace maintenance VM acceptance
```

### Range-diff summary

```text
 1:  8c0b01c1 =  1:  8c0b01c1 portal: cancel ordinary requests during shutdown
 2:  126d432f !  2:  4fee4df1 deps: select codex-web conditional steering support
 3:  b97417ee =  3:  4993a9c1 host: add package switch decision and timing diagnostics
 4:  95cc03e5 <  -:  -------- maintenance: retain update readiness and cancellation state
 5:  88a90482 <  -:  -------- maintenance: add concurrent acknowledgement transport
 6:  866470e2 <  -:  -------- maintenance: document acknowledgement startup and call bounds
 7:  2c2a8a11 <  -:  -------- test: copy switch helpers into the host package fixture
 8:  96f7de2c <  -:  -------- deps: select structured Codex RPC error data
16:  6b2b9c45 !  4:  75bdb759 maintenance: drain active work for workspace package switches
10:  9ee2f7a7 =  5:  a85b533d portal: show workspace update progress and cancellation
 9:  90c9f27e =  6:  48fef40e test: cover native maintenance wait and drain
11:  10bd740b <  -:  -------- maintenance: return retry-wait after confirmed call expiry
12:  95723adf !  7:  d25b346d test: add production workspace maintenance VM acceptance
13:  60426a9b <  -:  -------- maintenance: verify native waits and retain startup admission
14:  82bf25d9 <  -:  -------- test: expect source recovery before target activation
15:  178d224e <  -:  -------- ci: run maintenance acceptance with VM acceleration
```

### Final complete diffstat

```text
.github/workflows/check.yml                        |  25 +-
 README.md                                          |   6 +-
 docs/maintenance-mcp.md                            |  82 ++
 docs/workspace-portal.md                           |  55 +-
 docs/workspace-updates.md                          |  61 ++
 flake.lock                                         |   8 +-
 flake.nix                                          |   5 +-
 libexec/dev-session                                |  15 +-
 libexec/workspace-coordination-host.rb             |  12 +-
 libexec/workspace-host                             | 145 +++-
 libexec/workspace-maintenance.rb                   | 414 ++++++++++
 libexec/workspace-switch-diagnostics.rb            | 157 ++++
 nix/systemd/workspace-maintenance@.service         |  12 +
 nix/tests/workspace-maintenance.nix                | 594 ++++++++++++++
 nix/workspace-portal.nix                           |   7 +-
 portal/cmd/workspace-portal/http_shutdown_test.go  | 148 ++++
 portal/cmd/workspace-portal/main.go                |  74 +-
 portal/cmd/workspace-portal/maintenance_control.go | 896 +++++++++++++++++++++
 .../workspace-portal/maintenance_control_test.go   | 202 +++++
 portal/cmd/workspace-portal/maintenance_cutover.go | 530 ++++++++++++
 portal/cmd/workspace-portal/maintenance_mcp.go     | 314 ++++++++
 .../cmd/workspace-portal/maintenance_mcp_test.go   | 347 ++++++++
 .../maintenance_native_integration_test.go         | 698 ++++++++++++++++
 portal/go.mod                                      |   2 +-
 portal/go.sum                                      |   4 +-
 .../agentteams/maintenance_registration.go         |  52 ++
 .../agentteams/maintenance_registration_test.go    |  57 ++
 portal/internal/maintenance/admission.go           |  62 ++
 portal/internal/maintenance/controller.go          | 361 +++++++++
 portal/internal/maintenance/controller_test.go     | 337 ++++++++
 portal/internal/maintenance/native.go              | 319 ++++++++
 portal/internal/maintenance/native_test.go         | 184 +++++
 portal/internal/maintenance/startup.go             | 178 ++++
 portal/internal/maintenance/startup_test.go        |  82 ++
 portal/internal/maintenance/store.go               | 335 ++++++++
 portal/internal/maintenance/types.go               | 140 ++++
 portal/internal/session/runtime-contract.json      |   3 +
 portal/internal/web/maintenance.go                 | 200 +++++
 portal/internal/web/maintenance_browser_test.cjs   | 115 +++
 portal/internal/web/maintenance_stop.go            |  56 ++
 portal/internal/web/maintenance_test.go            | 230 ++++++
 portal/internal/web/server.go                      |  40 +-
 portal/internal/web/shutdown_diagnostics_test.go   |  32 +
 portal/internal/web/static/maintenance.js          | 101 +++
 portal/internal/web/templates/operations.html      |   8 +
 portal/internal/workspacecodex/client.go           |   4 +
 portal/internal/workspacecodex/recovery.go         |  17 +
 portal/internal/workspacecodex/turn_retry.go       |  19 +-
 test/maintenance_model.py                          | 132 +++
 test/maintenance_transport.py                      |  31 +
 test/workspace_host/archive_recovery_test.rb       |  17 +-
 test/workspace_host/maintenance_test.rb            | 143 ++++
 test/workspace_host/switch_diagnostics_test.rb     | 210 +++++
 test/workspace_host_test.rb                        |   2 +
 54 files changed, 8216 insertions(+), 64 deletions(-)
```

The new maintenance commit introduces its final JSON schema-1 fields and matching reader/control/worker/startup contract directly. No obsolete intermediate client pin, incomplete MCP/store publication or earlier VM recovery expectation remains in the unmerged series. This is the implementer's inventory for independent history/migration review, not that review's conclusion.

## Final bounded verification and release

- Ordinary interactive rebase completed with no conflicts; runtime mutex released.
- `nix develop --command bash -c` batch passed: all portal packages compile with `go -C portal test -mod=readonly ./... -run "^$"`; tagged native fixture compiles with `go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run "^$"`; pin checker, pin contract and complete base-to-head whitespace check pass. Main package compile 0.047 s; tagged compile 0.044 s. No native test executed.
- Existing broad quick evidence stays scoped to the exact frozen source and preserved log/script hashes. No full suite was rerun solely for history changes, and no Nix check result is newly claimed from tree equality.
- Runtime contract comparison proves every predecessor capability value unchanged; only `maintenanceStateSchema=1`, `maintenancePolicy=1`, `maintenanceMcpPolicy=1` were added, all in the end-to-end maintenance commit.
- Client worktree is clean at published `2ee1e8cf3df10b74ab753ed5f99b23585d71667a`; its two original API commit IDs are unchanged.
- Final SSH remote proof again reports only master `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6`; runtime feature remains unpublished. Fresh actual own review merge-base remains exact `2caa9419`.
- No repository or machine claim, source/design change, tracking commit, runtime push, review assignment, native/VM/long test, default integration, deployment or session lifecycle action occurred.

The branch is prepared for the lead's final independent review. This receipt grants no merge or deployment approval.

## Corrective baseline refresh: original preserved snapshot

This separate receipt preserves the first consolidation and original review above. Original review `final-review.md` applies to `d25b346de208a88e7113b4196b24a3f8a751f594` and is historical evidence, not acceptance of the corrective behavior or new default. The lead authorized an exact baseline refresh and seven-group corrective fold after the architect's complete `design.md` assessment of default 76c9ad4f.

- Prior reviewed head `d25b346de208a88e7113b4196b24a3f8a751f594`, tree `e82988cc7a77b7f7d160dbdc3e6bdc1c4a92c9ff`.
- Corrective head `3f29d53c209c0f964a68eb49581694c892a07744`, tree `7ba47bdcdf8c6b5f258b0bfdc0005701056c3bc2`, clean tree/index.
- Prior base `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6`; fresh SSH target/new exact base `76c9ad4fbd877992464d2a7f2a1a2fe60db043b1`, sole parent `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6`; runtime feature remains unpublished.
- Preservation refs:

```json
{
  "2026-10-28-workspace-deploy-speed-corrected-3f29d53c": "3f29d53c209c0f964a68eb49581694c892a07744",
  "2026-10-28-workspace-deploy-speed-reviewed-d25b346d": "d25b346de208a88e7113b4196b24a3f8a751f594"
}
```

### Corrective full original series

```text
8c0b01c19e258018c5bcafe6c0d5e3284d3e2804 portal: cancel ordinary requests during shutdown
4fee4df1b250502fbb30c5c817ac8d3b2eed585e deps: select structured Codex RPC error data
4993a9c19d01c66a5aca92e7a934f185889dd6ba host: add package switch decision and timing diagnostics
75bdb7594c9b8ce12c8c836d7bafb74fa39402f7 maintenance: drain active work for workspace package switches
a85b533de908e66b1f08546fd7178a557e6fad1d portal: show workspace update progress and cancellation
48fef40e13661fdad571df767c197e2cc49462e0 test: cover native maintenance wait and drain
d25b346de208a88e7113b4196b24a3f8a751f594 test: add production workspace maintenance VM acceptance
2152fb5ff1df038897432cef06f388b0b4e11b74 maintenance: repair initial publication through worker recovery
096055d46e9f00bc908d958b979b47fb99fc76d0 diagnostics: document emitted switch observations precisely
60948a87c9c56b1172b714728aa206324b6f13b7 test: cover consumed startup recovery in maintenance VM
11c84732f00869a11ca49754018b558a54b67cfc test: check maintenance terminal eligibility receipts
3f29d53c209c0f964a68eb49581694c892a07744 maintenance: reconcile startup and finish owned restoration
```

### Explicit corrective behavior delta versus original review

30 files changed, 2594 insertions, 171 deletions. This scope growth requires independent general/architecture/scope/risk review after the final fold; it is not accepted merely through history equivalence.

```text
docs/workspace-portal.md                           |  30 +-
 docs/workspace-updates.md                          |  15 +-
 libexec/dev-session                                |  14 +-
 libexec/workspace-host                             |  11 +-
 libexec/workspace-maintenance.rb                   |  77 +++--
 libexec/workspace-switch-diagnostics.rb            |   7 -
 nix/tests/workspace-maintenance.nix                | 228 +++++++++++++-
 portal/cmd/workspace-portal/maintenance_control.go |  64 +++-
 .../workspace-portal/maintenance_control_test.go   |  60 ++++
 portal/cmd/workspace-portal/maintenance_cutover.go |  13 +-
 .../workspace-portal/maintenance_notice_cleanup.go | 130 ++++++++
 .../maintenance_notice_cleanup_test.go             | 153 ++++++++++
 portal/cmd/workspace-portal/maintenance_startup.go | 326 +++++++++++++++++++++
 .../workspace-portal/maintenance_startup_test.go   |  86 ++++++
 .../cmd/workspace-portal/maintenance_terminal.go   | 181 ++++++++++++
 portal/internal/maintenance/controller.go          |   9 +-
 portal/internal/maintenance/native.go              |  38 ++-
 portal/internal/maintenance/native_effects.go      | 314 ++++++++++++++++++++
 portal/internal/maintenance/native_test.go         | 103 +++++++
 portal/internal/maintenance/restoration.go         | 133 +++++++++
 portal/internal/maintenance/restoration_test.go    | 135 +++++++++
 portal/internal/maintenance/startup.go             | 125 +++++++-
 portal/internal/maintenance/startup_test.go        | 118 +++++++-
 portal/internal/maintenance/store.go               |  74 +++++
 portal/internal/maintenance/terminal.go            |  63 ++++
 portal/internal/maintenance/terminal_test.go       |  37 +++
 portal/internal/maintenance/types.go               |  85 +++---
 test/dev_session/tmux_runtime_test.rb              |  27 ++
 test/workspace_host/maintenance_test.rb            |  94 +++++-
 test/workspace_host/switch_diagnostics_test.rb     |  15 +-
 30 files changed, 2594 insertions(+), 171 deletions(-)
```

### Zero-overlap upstream/feature path proof

Exact upstream changed paths (feature changed paths have an empty intersection):

```text
docs/session-archive-recovery.md
portal/cmd/workspace-portal/archive_explicit_test.go
portal/internal/workspacecodex/archive_explicit.go
portal/internal/workspacecodex/archive_explicit_test.go
```

Source checksum of the ordinary binary upstream diff: `053179f6b78a7cdc39f7f68142faef15752cc0b37241d166fea86a08a84dea1a`. Source checksum of the ordinary complete feature diff `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6..3f29d53c209c0f964a68eb49581694c892a07744`: `e6b92c5cffaebb5cdcd02ff3112d404d720d910ac3936804b641d4abb99a954b`.

### Preserved corrective quick-check and review evidence

The lead accepted affected unit/web/race checks, full host 258/3496, held/quiesce 6/28 and tagged compile, plus the last multiservice test-only 0.060-second result. These remain scoped to the pre-refresh snapshot; the new baseline gets its own minimal affected batch.

```json
{
  "/home/aither/workspace/ai/vpsfree.cz/work/2026-10-28-workspace-deploy-speed/final-review.md": {
    "bytes": 15170,
    "sha256": "ef782f73cdd1e1d76551fec36c200385f48c9027064bad2193c3d14b36cb7749"
  },
  "/home/aither/workspace/ai/vpsfree.cz/work/2026-10-28-workspace-deploy-speed/review-packet.md": {
    "bytes": 15880,
    "sha256": "a7f938148a1d1270f2eec0871e7bae3bc3a7223fa3a9a18f8282a99a4b423b97"
  },
  "/tmp/workspace-maintenance-review-remediation.log": {
    "bytes": 1339,
    "sha256": "a228a71d5f6ec2adbc1f1ef98dff7e5bae31f3f7b0233659b78171a27172c02f"
  },
  "/tmp/workspace-maintenance-review-remediation.sh": {
    "bytes": 1128,
    "sha256": "2faca2b705ff20033d614e091ce65b8b8c9bb10407c42614d634a56d2ba4824c"
  },
  "/tmp/workspace-maintenance-review-remediation.status": {
    "bytes": 2,
    "content": "0",
    "sha256": "9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa"
  }
}
```

### Corrected old-baseline evaluated identities

Evaluation only. These are not new-baseline verification.

```json
{
  "assembledNativeDrv": "/nix/store/cjzwaczgsvfi41749cxvvl8cbfjfwjbb-codex-package-0.164.0.drv",
  "assembledNativeOutput": "/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0",
  "catalog": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json",
  "codexWebRevision": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
  "codexWebSource": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source",
  "codexWebVersion": "v0.0.0-20261028174504-2ee1e8cf3df1",
  "goModulesDrv": "/nix/store/f85hq699csma3fahpjgd2wirxbhv6faw-dev-workspace-0.2.0-go-modules.drv",
  "goModulesOutput": "/nix/store/0k4kbb2amx8fl4vxfv9wqjl88dw5r27v-dev-workspace-0.2.0-go-modules",
  "nativeDrv": "/nix/store/w0byl70npn8n740k0cqv0nca24kakn6i-codex-0.164.0.drv",
  "nativeOutput": "/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0",
  "packageDrv": "/nix/store/a317s1h8y75lcfqgsf5f8nm5s9hz7yx1-dev-workspace-0.2.0.drv",
  "packageOutput": "/nix/store/3b0s7p34y6s1ilgwrcd4cwcvw0x9z6hw-dev-workspace-0.2.0",
  "source": "/nix/store/aywpjiii624yiaagamcqn6awym71kcnc-source"
}
```

### Corrective lock/input and content identities before refresh

```json
{
  "lock": {
    "nodes": {
      "bun2nix": {
        "inputs": {
          "flake-parts": [
            "llm-agents",
            "flake-parts"
          ],
          "nixpkgs": [
            "llm-agents",
            "nixpkgs"
          ],
          "systems": [
            "llm-agents",
            "systems"
          ],
          "treefmt-nix": [
            "llm-agents",
            "treefmt-nix"
          ]
        },
        "locked": {
          "lastModified": 1790001035,
          "narHash": "sha256-1/SLBjSYBzDdDhvLQ83wrzBakyS/xNGgtxHGNuveOEQ=",
          "owner": "Mic92",
          "repo": "bun2nix",
          "rev": "07a5bfc8ac36c5370199343fa620b69f63186e33",
          "type": "github"
        },
        "original": {
          "owner": "Mic92",
          "ref": "llm-agents",
          "repo": "bun2nix",
          "type": "github"
        }
      },
      "codex-web": {
        "flake": false,
        "locked": {
          "lastModified": 1793209504,
          "narHash": "sha256-ikMRc8MsH73b0liht5AOEwk8HWBeRpA5rJgFQiHXi8U=",
          "owner": "aither64",
          "repo": "codex-web",
          "rev": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
          "type": "github"
        },
        "original": {
          "owner": "aither64",
          "repo": "codex-web",
          "rev": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
          "type": "github"
        }
      },
      "flake-parts": {
        "inputs": {
          "nixpkgs-lib": [
            "llm-agents",
            "nixpkgs"
          ]
        },
        "locked": {
          "lastModified": 1790898470,
          "narHash": "sha256-zTwuwezD0w3hpga6a6P8emidzAZFyWqlNeRBlpWOOl8=",
          "owner": "hercules-ci",
          "repo": "flake-parts",
          "rev": "024633cd702b10285db5cb19b40ad48d2399ba60",
          "type": "github"
        },
        "original": {
          "owner": "hercules-ci",
          "repo": "flake-parts",
          "type": "github"
        }
      },
      "llm-agents": {
        "inputs": {
          "bun2nix": "bun2nix",
          "flake-parts": "flake-parts",
          "nixpkgs": "nixpkgs",
          "systems": "systems",
          "treefmt-nix": "treefmt-nix"
        },
        "locked": {
          "lastModified": 1792920017,
          "narHash": "sha256-a4mZGtaldWR0DIsFbLgj9DI/5lVGbKDgQ6tbb2vWPfo=",
          "owner": "numtide",
          "repo": "llm-agents.nix",
          "rev": "ea188d2f072e0ec8d5b71245e228803672801a22",
          "type": "github"
        },
        "original": {
          "owner": "numtide",
          "repo": "llm-agents.nix",
          "rev": "ea188d2f072e0ec8d5b71245e228803672801a22",
          "type": "github"
        }
      },
      "nixpkgs": {
        "locked": {
          "lastModified": 1792116957,
          "narHash": "sha256-EjZqHKObBfIOeHZnMRVV87HB3pPq/WBkmRJWyFxmZu8=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "f20cd90e28fe0403873f473b29e42662cd86e8c4",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixpkgs-unstable",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "nixpkgs_2": {
        "locked": {
          "lastModified": 1788405554,
          "narHash": "sha256-r2f1oUwixlgq9zOdYLqJLfS/lWBT60/IITjhTKI59JU=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixos-26.05",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "root": {
        "inputs": {
          "codex-web": "codex-web",
          "llm-agents": "llm-agents",
          "nixpkgs": "nixpkgs_2"
        }
      },
      "systems": {
        "locked": {
          "lastModified": 1791244623,
          "narHash": "sha256-uuanbkFk8a313Zfrxdcz8Us/yQtaxNnKJtX8v0ZPpd8=",
          "owner": "nix-systems",
          "repo": "default",
          "rev": "d36eeed142f88b5a636f2e3856a53c61654cf29b",
          "type": "github"
        },
        "original": {
          "owner": "nix-systems",
          "repo": "default",
          "type": "github"
        }
      },
      "treefmt-nix": {
        "inputs": {
          "nixpkgs": [
            "llm-agents",
            "nixpkgs"
          ]
        },
        "locked": {
          "lastModified": 1791885023,
          "narHash": "sha256-C3alQ2MEt0zVrUSho5NUDo3jmhbff72++bfwoqT9Omo=",
          "owner": "numtide",
          "repo": "treefmt-nix",
          "rev": "0d6d739a833ba9a9c93034862e4a7b061a062a1c",
          "type": "github"
        },
        "original": {
          "owner": "numtide",
          "repo": "treefmt-nix",
          "type": "github"
        }
      }
    },
    "root": "root",
    "version": 7
  },
  "sha256": {
    "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json": "049042aaadcf2f19722fa1e893f926d2bdbd4d0ff092d80704ff4256e2a45fb1",
    "flake.lock": "7c8d439b3bd233518440dd95e0c66682e47963e670ceb89f327b73219911ed45",
    "flake.nix": "525282d8c056c496876084daa1a0ca4a64d39547a4af42c8c9aeef6d5439d17f",
    "nix/workspace-portal.nix": "d90c64bb5dc644a5004b0b7779ce31559ffb82568f115e70dd69a71cb43519da",
    "portal/go.mod": "e67aacf3b71f9463765a7e3515bbccc9336802eac6c189e467cbb04f5a76d32f",
    "portal/go.sum": "c4832cadff2537aa657d909280674fb9ac80864f98d2e5ced49c953cf8a2992a"
  }
}
```

The previously supported six commits through 2caa remain ancestors; the additional upstream archive utility callback changes no persisted format. Client two-API history and final pin remain unchanged. Schema 1 is the corrected initial maintenance definition; no SQL/native/submission migration or supported externally consumed intermediate maintenance state exists. New source will be assessed in the affected review, not certified by this mechanical receipt.

Initial ordinary baseline rebase exit status: `0`.

### Refreshed baseline before corrective fold

- Unconsolidated new-base head `656a462c6576c14d27daf99183f44a8c69cf5189`, tree `4d31ca8a03ee73470b9d2ef35b6f779f0f49421e`, clean.
- Preserved ref `2026-10-28-workspace-deploy-speed-refreshed-before-fold`.
- New-base feature binary diff is byte-identical to original `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6..3f29d53c209c0f964a68eb49581694c892a07744`; all twelve patches in the ordinary rebase range-diff are equal.
- Complete diff `3f29d53c209c0f964a68eb49581694c892a07744..656a462c6576c14d27daf99183f44a8c69cf5189` is byte-identical to upstream `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6..76c9ad4fbd877992464d2a7f2a1a2fe60db043b1`. The four disjoint upstream files are the only full-tree difference; no conflict/source intervention occurred. Old 3f29 tree is deliberately not claimed equal to this tree.
- Full baseline range-diff: [history-baseline-refresh.range-diff](history-baseline-refresh.range-diff), SHA-256 `3b569d27e9b110a34a2cc8211cc315443e7fa391367b64e84d2f75dc2a88d101`.

```text
06246d3593c0fa7c9a9ccc2239ce3e2133335f29 portal: cancel ordinary requests during shutdown
ff1a6143a6b624bf6f360623c917a0ee087ff5be deps: select structured Codex RPC error data
eb84c55bf8f51590c14ac6c05a2059f880b0af6c host: add package switch decision and timing diagnostics
21701fa369011dc160bd1b47c082a315353c1f39 maintenance: drain active work for workspace package switches
fb037eb38177d51688a0ea58a1f33126d41fb932 portal: show workspace update progress and cancellation
e877683cef2c3c6578a46581699def48dfd66b51 test: cover native maintenance wait and drain
c7ac3686a68f6884b3e3f14e8fc6a91c39031f1a test: add production workspace maintenance VM acceptance
3a9876d9633595e4575025f1693b69d88f47d1a9 maintenance: repair initial publication through worker recovery
2c49ab01b9bd50ecf7e07d7fc4de23b6ff7ac099 diagnostics: document emitted switch observations precisely
36293478668fa0834519b355daecf1f490b5d112 test: cover consumed startup recovery in maintenance VM
5aed618e8c8043d95064073b29a990996f5b4fd6 test: check maintenance terminal eligibility receipts
656a462c6576c14d27daf99183f44a8c69cf5189 maintenance: reconcile startup and finish owned restoration
```

### Refreshed pre-fold evaluated identities

Fresh new-baseline evaluation only; exact identities will be compared again after fold.

```json
{
  "assembledNativeDrv": "/nix/store/cjzwaczgsvfi41749cxvvl8cbfjfwjbb-codex-package-0.164.0.drv",
  "assembledNativeOutput": "/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0",
  "catalog": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json",
  "codexWebRevision": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
  "codexWebSource": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source",
  "codexWebVersion": "v0.0.0-20261028174504-2ee1e8cf3df1",
  "goModulesDrv": "/nix/store/i9w6lwb3aa1xhlk74ysrzfq32a9k2zbv-dev-workspace-0.2.0-go-modules.drv",
  "goModulesOutput": "/nix/store/0k4kbb2amx8fl4vxfv9wqjl88dw5r27v-dev-workspace-0.2.0-go-modules",
  "nativeDrv": "/nix/store/w0byl70npn8n740k0cqv0nca24kakn6i-codex-0.164.0.drv",
  "nativeOutput": "/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0",
  "packageDrv": "/nix/store/jzyfpnyl2wqq2040pyk3b2iv4m371h2k-dev-workspace-0.2.0.drv",
  "packageOutput": "/nix/store/7fnm6a7ri7q850g6ms5l0mdvxsin0b2d-dev-workspace-0.2.0",
  "source": "/nix/store/78yxc5pjx6akwzdq4brxdpa4z14z3q29-source"
}
```

Corrective ordinary interactive fold exit status: `0`.

### Corrective fold result on exact refreshed baseline

- Final head `9372184a45b5c88ad9d12d602362e3d0674d2615`; tree `4d31ca8a03ee73470b9d2ef35b6f779f0f49421e`.
- Own final review range `76c9ad4fbd877992464d2a7f2a1a2fe60db043b1..9372184a45b5c88ad9d12d602362e3d0674d2615`, seven commits.
- Exact pre-fold tree `656a462c6576c14d27daf99183f44a8c69cf5189^{tree}` equals final tree; ordinary old/new diff is empty.
- Final full tree differs from corrected old-baseline `3f29d53c209c0f964a68eb49581694c892a07744` only by the exact four upstream-file delta; binary diff equality proves no hidden feature/source change.
- Full old-base feature diff remains byte-identical to final new-base feature diff; inherited six predecessor commits and new default are exact unchanged ancestors.
- No conflicts, manual source intervention, reset/clean/stash/plumbing or hook bypass. Runtime Git mutex is released before checks.

```text
06246d3593c0fa7c9a9ccc2239ce3e2133335f29 portal: cancel ordinary requests during shutdown
ff1a6143a6b624bf6f360623c917a0ee087ff5be deps: select structured Codex RPC error data
d1093e1f5217863971e3eaa9dbad2e0391b067a0 host: add package switch decision and timing diagnostics
c82c279adfd9b0bd98069641254c119ae967d7e9 maintenance: drain active work for workspace package switches
4b7fefeb085aa230ffb1d4f381acbfb83a5a1f21 portal: show workspace update progress and cancellation
cf4e199e6ed37edd76fb19b9880260b458bd4e6f test: cover native maintenance wait and drain
9372184a45b5c88ad9d12d602362e3d0674d2615 test: add production workspace maintenance VM acceptance
```

Fold mapping: original `096055d4` into diagnostics; `2152fb5f` and `3f29d53c` into end-to-end maintenance; `60948a87` and `11c84732` into VM acceptance. Remaining four logical groups retain their exact patches. The final schema-1 definition includes all corrective field/proof changes directly.

### New-baseline final evaluated identities

Fresh post-fold evaluation matches every pre-fold new-baseline field exactly. Source/package/goModules identities may differ from the old-baseline receipts; old full-tree/evaluation evidence is not claimed as new-head verification. Full lock/input graph and content/vendor/catalog hashes remain exactly as preserved above.

```json
{
  "assembledNativeDrv": "/nix/store/cjzwaczgsvfi41749cxvvl8cbfjfwjbb-codex-package-0.164.0.drv",
  "assembledNativeOutput": "/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0",
  "catalog": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json",
  "codexWebRevision": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
  "codexWebSource": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source",
  "codexWebVersion": "v0.0.0-20261028174504-2ee1e8cf3df1",
  "goModulesDrv": "/nix/store/i9w6lwb3aa1xhlk74ysrzfq32a9k2zbv-dev-workspace-0.2.0-go-modules.drv",
  "goModulesOutput": "/nix/store/0k4kbb2amx8fl4vxfv9wqjl88dw5r27v-dev-workspace-0.2.0-go-modules",
  "nativeDrv": "/nix/store/w0byl70npn8n740k0cqv0nca24kakn6i-codex-0.164.0.drv",
  "nativeOutput": "/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0",
  "packageDrv": "/nix/store/jzyfpnyl2wqq2040pyk3b2iv4m371h2k-dev-workspace-0.2.0.drv",
  "packageOutput": "/nix/store/7fnm6a7ri7q850g6ms5l0mdvxsin0b2d-dev-workspace-0.2.0",
  "source": "/nix/store/78yxc5pjx6akwzdq4brxdpa4z14z3q29-source"
}
```

### Separate complete range receipts

- [history-corrective-fold.range-diff](history-corrective-fold.range-diff): `76c9ad4fbd877992464d2a7f2a1a2fe60db043b1..656a462c6576c14d27daf99183f44a8c69cf5189` to `76c9ad4fbd877992464d2a7f2a1a2fe60db043b1..9372184a45b5c88ad9d12d602362e3d0674d2615`; SHA-256 `35c84cdc8645ff89cb43c44825e9cfa2779b542300132a3e3001d393241aeac9`.
- [history-corrective-final.range-diff](history-corrective-final.range-diff): `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6..3f29d53c209c0f964a68eb49581694c892a07744` to `76c9ad4fbd877992464d2a7f2a1a2fe60db043b1..9372184a45b5c88ad9d12d602362e3d0674d2615`; SHA-256 `69410860a2e5e9ed5829fa9f663915202849cabd61e5a8f544f2d50d311125cb`.
- [history-reviewed-to-corrected.range-diff](history-reviewed-to-corrected.range-diff): `2caa94192dcd058d7ba030d9ef7830a18c0ea0d6..d25b346de208a88e7113b4196b24a3f8a751f594` to `76c9ad4fbd877992464d2a7f2a1a2fe60db043b1..9372184a45b5c88ad9d12d602362e3d0674d2615`; SHA-256 `fc260a128cc6c19a214c83c82e2aef1e73646bc5afe09654ea1d80f9d38117b7`.

### Corrective final feature diffstat against new default

```text
.github/workflows/check.yml                        |  25 +-
 README.md                                          |   6 +-
 docs/maintenance-mcp.md                            |  82 ++
 docs/workspace-portal.md                           |  77 +-
 docs/workspace-updates.md                          |  72 ++
 flake.lock                                         |   8 +-
 flake.nix                                          |   5 +-
 libexec/dev-session                                |  29 +-
 libexec/workspace-coordination-host.rb             |  12 +-
 libexec/workspace-host                             | 154 +++-
 libexec/workspace-maintenance.rb                   | 451 ++++++++++
 libexec/workspace-switch-diagnostics.rb            | 150 ++++
 nix/systemd/workspace-maintenance@.service         |  12 +
 nix/tests/workspace-maintenance.nix                | 794 ++++++++++++++++++
 nix/workspace-portal.nix                           |   7 +-
 portal/cmd/workspace-portal/http_shutdown_test.go  | 148 ++++
 portal/cmd/workspace-portal/main.go                |  74 +-
 portal/cmd/workspace-portal/maintenance_control.go | 928 +++++++++++++++++++++
 .../workspace-portal/maintenance_control_test.go   | 262 ++++++
 portal/cmd/workspace-portal/maintenance_cutover.go | 529 ++++++++++++
 portal/cmd/workspace-portal/maintenance_mcp.go     | 314 +++++++
 .../cmd/workspace-portal/maintenance_mcp_test.go   | 347 ++++++++
 .../maintenance_native_integration_test.go         | 698 ++++++++++++++++
 .../workspace-portal/maintenance_notice_cleanup.go | 130 +++
 .../maintenance_notice_cleanup_test.go             | 153 ++++
 portal/cmd/workspace-portal/maintenance_startup.go | 326 ++++++++
 .../workspace-portal/maintenance_startup_test.go   |  86 ++
 .../cmd/workspace-portal/maintenance_terminal.go   | 181 ++++
 portal/go.mod                                      |   2 +-
 portal/go.sum                                      |   4 +-
 .../agentteams/maintenance_registration.go         |  52 ++
 .../agentteams/maintenance_registration_test.go    |  57 ++
 portal/internal/maintenance/admission.go           |  62 ++
 portal/internal/maintenance/controller.go          | 362 ++++++++
 portal/internal/maintenance/controller_test.go     | 337 ++++++++
 portal/internal/maintenance/native.go              | 317 +++++++
 portal/internal/maintenance/native_effects.go      | 314 +++++++
 portal/internal/maintenance/native_test.go         | 287 +++++++
 portal/internal/maintenance/restoration.go         | 133 +++
 portal/internal/maintenance/restoration_test.go    | 135 +++
 portal/internal/maintenance/startup.go             | 283 +++++++
 portal/internal/maintenance/startup_test.go        | 188 +++++
 portal/internal/maintenance/store.go               | 409 +++++++++
 portal/internal/maintenance/terminal.go            |  63 ++
 portal/internal/maintenance/terminal_test.go       |  37 +
 portal/internal/maintenance/types.go               | 147 ++++
 portal/internal/session/runtime-contract.json      |   3 +
 portal/internal/web/maintenance.go                 | 200 +++++
 portal/internal/web/maintenance_browser_test.cjs   | 115 +++
 portal/internal/web/maintenance_stop.go            |  56 ++
 portal/internal/web/maintenance_test.go            | 230 +++++
 portal/internal/web/server.go                      |  40 +-
 portal/internal/web/shutdown_diagnostics_test.go   |  32 +
 portal/internal/web/static/maintenance.js          | 101 +++
 portal/internal/web/templates/operations.html      |   8 +
 portal/internal/workspacecodex/client.go           |   4 +
 portal/internal/workspacecodex/recovery.go         |  17 +
 portal/internal/workspacecodex/turn_retry.go       |  19 +-
 test/dev_session/tmux_runtime_test.rb              |  27 +
 test/maintenance_model.py                          | 132 +++
 test/maintenance_transport.py                      |  31 +
 test/workspace_host/archive_recovery_test.rb       |  17 +-
 test/workspace_host/maintenance_test.rb            | 221 +++++
 test/workspace_host/switch_diagnostics_test.rb     | 205 +++++
 test/workspace_host_test.rb                        |   2 +
 65 files changed, 10642 insertions(+), 67 deletions(-)
```

### Complete review delta against original d25b

`34 files changed, 2906 insertions(+), 208 deletions(-)`. This includes the separately identified upstream four-file `+312/-37` delta in addition to the corrective 30-file `+2594/-171` behavior change. It is a new affected-review scope, not a blanket narrow-fix acceptance or an original-review equivalence claim.

```text
docs/session-archive-recovery.md                   |   4 +
 docs/workspace-portal.md                           |  30 +-
 docs/workspace-updates.md                          |  15 +-
 libexec/dev-session                                |  14 +-
 libexec/workspace-host                             |  11 +-
 libexec/workspace-maintenance.rb                   |  77 +++--
 libexec/workspace-switch-diagnostics.rb            |   7 -
 nix/tests/workspace-maintenance.nix                | 228 +++++++++++++-
 .../cmd/workspace-portal/archive_explicit_test.go  | 231 +++++++++++++++
 portal/cmd/workspace-portal/maintenance_control.go |  64 +++-
 .../workspace-portal/maintenance_control_test.go   |  60 ++++
 portal/cmd/workspace-portal/maintenance_cutover.go |  13 +-
 .../workspace-portal/maintenance_notice_cleanup.go | 130 ++++++++
 .../maintenance_notice_cleanup_test.go             | 153 ++++++++++
 portal/cmd/workspace-portal/maintenance_startup.go | 326 +++++++++++++++++++++
 .../workspace-portal/maintenance_startup_test.go   |  86 ++++++
 .../cmd/workspace-portal/maintenance_terminal.go   | 181 ++++++++++++
 portal/internal/maintenance/controller.go          |   9 +-
 portal/internal/maintenance/native.go              |  38 ++-
 portal/internal/maintenance/native_effects.go      | 314 ++++++++++++++++++++
 portal/internal/maintenance/native_test.go         | 103 +++++++
 portal/internal/maintenance/restoration.go         | 133 +++++++++
 portal/internal/maintenance/restoration_test.go    | 135 +++++++++
 portal/internal/maintenance/startup.go             | 125 +++++++-
 portal/internal/maintenance/startup_test.go        | 118 +++++++-
 portal/internal/maintenance/store.go               |  74 +++++
 portal/internal/maintenance/terminal.go            |  63 ++++
 portal/internal/maintenance/terminal_test.go       |  37 +++
 portal/internal/maintenance/types.go               |  85 +++---
 portal/internal/workspacecodex/archive_explicit.go |  89 ++++--
 .../workspacecodex/archive_explicit_test.go        |  25 +-
 test/dev_session/tmux_runtime_test.rb              |  27 ++
 test/workspace_host/maintenance_test.rb            |  94 +++++-
 test/workspace_host/switch_diagnostics_test.rb     |  15 +-
 34 files changed, 2906 insertions(+), 208 deletions(-)
```

### New-baseline bounded verification assignment

Exact command: `nix develop --command bash /tmp/workspace-maintenance-baseline-refresh-quick.sh`. The script selects the new archive interruption matrix, parent/child resampling, queue/SQLite recovery and team explicit-archive consumers; current maintenance Stop/continuation/descendant proof; Ruby host archive-recovery compatibility and held/quiesce; all-package and tagged compile-only; pins and whitespace. It scrubs `DEV_SESSION_*` only within the test child, sets short TMPDIR and absent fixture provider catalog. No native/VM/CI/build or broad unaffected Go suite.

Fresh watcher policy: retained catalog digest `495ef6620926420612ee4988e69d03a4e975e41734a1a5e3208db65fcd731db7`, utility `verification_watcher`, `gpt-6-luna`/low, full access/never approval, native utility `dw_af6ea530112c2a5e816254d08d217be90f4f5c713a51db96`; installed catalog `/nix/store/kdqm98kwk1mly4i1rfx58lnz6cscn6z6-dev-workspace-0.2.0/share/dev-workspace/agent-teams.json`. Operation `/root/baseline_refresh_checks` receives only this batch and owns logs/status. Results pending, no mutex held.

### Initial new-baseline quick batch: retained harness failure

Fresh Luna/low completed in 28 seconds, exit 1. The selected Go batches passed, then my direct `ruby test/workspace_host/archive_recovery_test.rb` invocation failed with 17 NameError errors (`WorkspaceHostTest::TransitionHost` unavailable) in 18 runs/3 assertions. This shard needs the ordinary aggregate runner imports; no production defect is established. The batch stopped before held/quiesce, all/tagged compile and pin checks. No retry or source change has occurred; the failure and bounded runner correction were reported to lead.

```text
ok  	github.com/aither64/dev-workspace/portal/cmd/workspace-portal	1.153s
ok  	github.com/aither64/dev-workspace/portal/internal/workspacecodex	0.252s
ok  	github.com/aither64/dev-workspace/portal/internal/teamruntime	0.053s
ok  	github.com/aither64/dev-workspace/portal/internal/maintenance	0.459s
18 runs, 3 assertions, 0 failures, 17 errors, 0 skips
```

```json
{
  "/tmp/workspace-maintenance-baseline-refresh-quick.elapsed": {
    "bytes": 3,
    "content": "28",
    "sha256": "9961d158a7e0e2f990765971a9e490af826c0743b7d603020f34cc8944319fcb"
  },
  "/tmp/workspace-maintenance-baseline-refresh-quick.log": {
    "bytes": 22176,
    "sha256": "c6649f41485fea974bd1acd7ea5ced3acd40574afc1d1f11815907f3adec768d"
  },
  "/tmp/workspace-maintenance-baseline-refresh-quick.sh": {
    "bytes": 2017,
    "sha256": "f2dc95da0413b6a102bcdc7d1feffa2fe9e6878d6e856c0809259fe1b5ed1952"
  },
  "/tmp/workspace-maintenance-baseline-refresh-quick.status": {
    "bytes": 2,
    "content": "1",
    "sha256": "4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865"
  }
}
```

Final history remains clean at `9372184a45b5c88ad9d12d602362e3d0674d2615`, tree `4d31ca8a03ee73470b9d2ef35b6f779f0f49421e`; post-refresh verification is incomplete.

### Authorized bounded Ruby harness correction

Lead demonstrated that the ordinary runner loads `suspension_test.rb` before `archive_recovery_test.rb`; `suspension_test.rb:377` defines `WorkspaceHostTest::TransitionHost`. The direct shard omitted this shared helper. This is a demonstrated selector harness error, not a production change or a waiver of assertions. The first failed script/log/status/elapsed remain unchanged.

One retry is authorized through ordinary `ruby test/workspace_host_test.rb --verbose --name` with an anchored union of all 18 exact test methods parsed from `archive_recovery_test.rb`. No completed Go tests are repeated. Only that Ruby selection and remaining held/quiesce, compile, tagged compile-only, pins and whitespace run at the unchanged exact head/tree. Fresh `gpt-6-luna`/low full-access watcher `/root/baseline_remaining_checks` owns execution outside Git mutex.

Exact corrected script `/tmp/workspace-maintenance-baseline-refresh-remaining.sh`, SHA-256 `0e27e34eeef879594b363814c3a09150acb72cb7c223cb3596f203858c6cc262`:

```sh
set -euo pipefail
for task_runtime_name in ${!DEV_SESSION_@}; do unset "$task_runtime_name"; done
export TMPDIR=/tmp
export DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/workspace-maintenance-baseline-absent-provider-catalog.json
test ! -e "$DEV_WORKSPACES_CODEX_PROVIDERS"
test "$(git rev-parse HEAD)" = 9372184a45b5c88ad9d12d602362e3d0674d2615
test -z "$(git status --porcelain=v1)"
ruby test/workspace_host_test.rb --verbose --name '^(test_workspace_host_loads_dev_session_only_for_archive_recovery|test_recover_archive_uses_selected_executor_and_only_substitutes_protocol_helper|test_recover_archive_accepts_absent_legacy_creation_record|test_recover_removed_modern_archive_uses_candidate_executor_with_selected_generation|test_recover_modern_archive_accepts_only_completed_sidecar_after_journal_removal|test_recover_archive_checks_the_selected_version_contract_without_a_profile_upgrade|test_recover_archive_refuses_an_incompatible_generated_selected_contract_before_mutation|test_recover_archive_accepts_supported_ready_creation_variants|test_recover_archive_refuses_unfinished_or_invalid_creation_before_proof|test_recover_archive_refuses_competing_operations_with_ready_creation|test_recover_archive_refuses_a_cleanup_sidecar_before_selected_executor_proof|test_recover_archive_refuses_wrong_source_phase_identity_and_missing_journal|test_recover_archive_keeps_journal_on_failed_proof_or_executor_and_retries|test_recover_archive_keeps_journal_when_verifier_or_team_fails|test_recover_archive_final_team_proof_blocks_executor|test_recover_archive_preserves_existing_abandoned_mode_without_force|test_normal_switch_still_refuses_journal_then_succeeds_after_recovery|test_archive_recovery_rejects_wrong_additive_or_original_predecessor_contract)$'
ruby test/dev_session_test.rb --name '/maintenance_held_terminal|quiesce|package_transition/'
go -C portal test -mod=readonly ./... -run '^$'
go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run '^$'
bash nix/check-codex-web-pin.sh portal/go.mod v0.0.0-20261028174504-2ee1e8cf3df1 "$(command -v jq)"
bash test/codex_web_pin_test.sh nix/check-codex-web-pin.sh "$(command -v jq)" v0.0.0-20261028174504-2ee1e8cf3df1
git diff --check 76c9ad4fbd877992464d2a7f2a1a2fe60db043b1..HEAD
test -z "$(git status --porcelain=v1)"
```

Result pending; any further failure stops without a unilateral retry or source edit.

### Authorized remaining-stage retry: retained selector failure

Fresh Luna/low completed in 12 seconds, exit 1. The ordinary Ruby runner selected zero tests and emitted `Nothing ran for filter`: my anchored union was passed as a bare string, missing Minitest regex `/.../` delimiters. No assertions or production behavior were evaluated in this retry. All later stages remain unrun. The failure was reported to lead; no further diagnosis, retry or source edit was made.

```json
{
  "/tmp/workspace-maintenance-baseline-refresh-remaining.elapsed": {
    "bytes": 3,
    "content": "12",
    "sha256": "a1fb50e6c86fae1679ef3351296fd6713411a08cf8dd1790a4fd05fae8688164"
  },
  "/tmp/workspace-maintenance-baseline-refresh-remaining.log": {
    "bytes": 2919,
    "sha256": "1c9b7d708b9d619f6374d43c13db66cf1c8f5a8eb6050dd00f7007206d2f3c80"
  },
  "/tmp/workspace-maintenance-baseline-refresh-remaining.sh": {
    "bytes": 2297,
    "sha256": "0e27e34eeef879594b363814c3a09150acb72cb7c223cb3596f203858c6cc262"
  },
  "/tmp/workspace-maintenance-baseline-refresh-remaining.status": {
    "bytes": 2,
    "content": "1",
    "sha256": "4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865"
  }
}
```

Post-refresh verification remains incomplete; mechanical consolidation and input equivalence remain valid at the unchanged exact head/tree.

### Established full host finish package

Lead replaced the failed custom selector with the exact established `ruby test/workspace_host_test.rb` command, no `--name`. Full affected host coverage is the shortest known valid path after repeated harness failures. Fresh pinned Luna/low watcher `/root/baseline_fullhost_finish` owns the one related batch at unchanged clean `9372184a` / `4d31ca8a`. Expected host baseline 258 runs/3496 assertions (~81 seconds), followed only by held/quiesce and remaining compile/tagged-compile/pin/whitespace checks. Completed Go tests are not repeated. Both earlier failed receipt sets stay unchanged.

Command `nix develop --command bash /tmp/workspace-maintenance-baseline-refresh-fullhost.sh`; script SHA-256 `a5a2d2bad909c1a4dcfdbdabe50f9058b3c11f0e3b5f8722fc2c06a0ea93cb80`. No Git mutex is held during tests. Result pending.

### Final new-baseline verification result and clean release

Fresh pinned Luna/low fullhost watcher passed, exit 0, elapsed 104 seconds. Actual ordinary host coverage is 258 runs/3496 assertions (count delta zero from the prior affected suite); held/quiesce is 6 runs/28 assertions (count delta zero). Both have zero failures/errors/skips. All portal packages and tagged native fixture compile-only, client pin checker/contract and whitespace stages passed. No native/VM execution or broad unaffected Go suite occurred. Earlier passing selected Go tests remain bound to the same exact head/tree and were not repeated.

```text
Finished in 80.702853s, 3.1969 runs/s, 43.3194 assertions/s.
258 runs, 3496 assertions, 0 failures, 0 errors, 0 skips
Finished in 1.386537s, 4.3273 runs/s, 20.1942 assertions/s.
6 runs, 28 assertions, 0 failures, 0 errors, 0 skips
ok  	github.com/aither64/dev-workspace/portal/cmd/workspace-portal	0.050s [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/agentteams	(cached) [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/cluster	(cached) [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/codexproviders	(cached) [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/communication	0.020s [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/creationprogress	(cached) [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/maintenance	0.011s [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/processgroup	(cached) [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/progressobserver	(cached) [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/repository	(cached) [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/session	(cached) [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/teamruntime	0.019s [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/turnretry	(cached) [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/uploads	(cached) [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/web	0.055s [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/internal/workspacecodex	0.019s [no tests to run]
ok  	github.com/aither64/dev-workspace/portal/cmd/workspace-portal	0.048s [no tests to run]
codex-web pin contracts passed
```

```json
{
  "/tmp/workspace-maintenance-baseline-refresh-fullhost.elapsed": {
    "bytes": 4,
    "content": "104",
    "sha256": "77a60c200656e08ac5403f38b58657ecec155293323bd5313290399b75cf1c3d"
  },
  "/tmp/workspace-maintenance-baseline-refresh-fullhost.log": {
    "bytes": 2333,
    "sha256": "5b1cd9663e1e3fca71c450df3328bc457fa47d975f8ab6f4109f36eea11cb23b"
  },
  "/tmp/workspace-maintenance-baseline-refresh-fullhost.sh": {
    "bytes": 961,
    "sha256": "a5a2d2bad909c1a4dcfdbdabe50f9058b3c11f0e3b5f8722fc2c06a0ea93cb80"
  },
  "/tmp/workspace-maintenance-baseline-refresh-fullhost.status": {
    "bytes": 2,
    "content": "0",
    "sha256": "9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa"
  }
}
```

The first NameError and second zero-test runs are failed harness attempts, never accepted coverage. Their scripts/logs/status/elapsed hashes were rechecked against the saved receipts and remain unchanged. The full ordinary runner fixes both harness mistakes without source changes, assertion filtering or a new check surface.

Final runtime head `9372184a45b5c88ad9d12d602362e3d0674d2615`, tree `4d31ca8a03ee73470b9d2ef35b6f779f0f49421e`, clean index/worktree. Final fresh SSH proof remains master `76c9ad4fbd877992464d2a7f2a1a2fe60db043b1` with no runtime feature branch. Seven complete groups and full source/input/native/catalog equivalence remain as recorded above; client source remains clean at unchanged published `2ee1e8c` with both original API commits.

The original reviewed d25b report and first-consolidation equivalence evidence remain intact. The corrective 30-file +2594/-171 behavior change and disjoint upstream 4-file +312/-37 change (complete review delta 34 files +2906/-208) require the lead's independent affected general/architecture/scope/risk review on this exact committed head. No new behavior acceptance follows from mechanical equivalence. Initial final schema-1 and no externally supported intermediate-state/migration provenance remain unchanged.

No tests or Git operation remain running. No Git mutex is held. No app/source/design edits, tracking commit, runtime publication, review assignment, default integration, deployment, machine/repository claim or session lifecycle action occurred. The bounded history and verification package is complete; lead owns review and subsequent native/VM acceptance.

## Final narrow R3 fold and exact-native acceptance

Separate receipt; previous reviewed937/d25b reports and baseline/correction evidence remain intact. Lead inspected the complete three-file R3 fix and stock provenance, independently passed the two regressions (0.481 seconds), and accepted author maintenance/race (1.556/4.283 seconds). The direct requested R3a/R3b correction closes the remaining source findings under narrow-fix policy; this is not yet native runtime proof.

- Exact fresh SSH target/base `76c9ad4fbd877992464d2a7f2a1a2fe60db043b1`, runtime feature unpublished.
- Reviewed937 `9372184a45b5c88ad9d12d602362e3d0674d2615`, tree `4d31ca8a03ee73470b9d2ef35b6f779f0f49421e`.
- Pre-fold R3 head `e306978b9c43b359dbcdd478938e6fb99e5867fa`, tree `2ca66d1929c03c340052f28143922b37b6b3fd83`, clean.
- Preservation refs `{'2026-10-28-workspace-deploy-speed-reviewed-9372184a': '9372184a45b5c88ad9d12d602362e3d0674d2615', '2026-10-28-workspace-deploy-speed-r3-before-fold-e306978b': 'e306978b9c43b359dbcdd478938e6fb99e5867fa'}`.
- Full narrow source delta: [history-r3-source.patch](history-r3-source.patch), SHA-256 `e01cbc63dca58787a6bfc7c0ea1dbe1be0fba5e08a992cee8cf0fe2cf4ea8739`; only three native source/test files, +211/-10.

```text
06246d3593c0fa7c9a9ccc2239ce3e2133335f29 portal: cancel ordinary requests during shutdown
ff1a6143a6b624bf6f360623c917a0ee087ff5be deps: select structured Codex RPC error data
d1093e1f5217863971e3eaa9dbad2e0391b067a0 host: add package switch decision and timing diagnostics
c82c279adfd9b0bd98069641254c119ae967d7e9 maintenance: drain active work for workspace package switches
4b7fefeb085aa230ffb1d4f381acbfb83a5a1f21 portal: show workspace update progress and cancellation
cf4e199e6ed37edd76fb19b9880260b458bd4e6f test: cover native maintenance wait and drain
9372184a45b5c88ad9d12d602362e3d0674d2615 test: add production workspace maintenance VM acceptance
e306978b9c43b359dbcdd478938e6fb99e5867fa maintenance: match stock child and historical item semantics
```

### R3 stock provenance in committed source/tests

```text
portal/internal/maintenance/native_effects_test.go:8: // Shapes and lifecycle evidence are pinned to rust-v0.164.0:
portal/internal/maintenance/native_effects_test.go:19: item["query"] = "stock protocol"
portal/internal/maintenance/native_effects_test.go:20: item["action"] = map[string]any{"type": "search", "query": "stock protocol", "queries": nil}
```

### Preserved R3 review/check record hashes

No rewrite of the prior reports. Exact accepted check evidence and stock references remain in those records.

```json
{
  "/home/aither/workspace/ai/vpsfree.cz/work/2026-10-28-workspace-deploy-speed/final-review-remediation.md": "b818816556b69f94b50b987a6ee68fbfad6d46112632e656da56c9d3e83af2a9",
  "/home/aither/workspace/ai/vpsfree.cz/work/2026-10-28-workspace-deploy-speed/implementation-evidence.md": "b10b95fae0154b5f02b39eff2fc86551061d79ca8c161a8e533f459838f08367",
  "/home/aither/workspace/ai/vpsfree.cz/work/2026-10-28-workspace-deploy-speed/state.md": "f5b61e5585d48afb526b9dded11409b5694ad7143f46d2482bb2a6828b87fcbd"
}
```

### R3 pre-fold evaluated identities and unchanged inputs

Evaluation only; compare exact identities after fold before any native run.

```json
{
  "evaluated": {
    "assembledNativeDrv": "/nix/store/cjzwaczgsvfi41749cxvvl8cbfjfwjbb-codex-package-0.164.0.drv",
    "assembledNativeOutput": "/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0",
    "catalog": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json",
    "codexWebRevision": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
    "codexWebSource": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source",
    "codexWebVersion": "v0.0.0-20261028174504-2ee1e8cf3df1",
    "goModulesDrv": "/nix/store/z4rpzakhxd46anla8xnc2r72ywxvbx37-dev-workspace-0.2.0-go-modules.drv",
    "goModulesOutput": "/nix/store/0k4kbb2amx8fl4vxfv9wqjl88dw5r27v-dev-workspace-0.2.0-go-modules",
    "nativeDrv": "/nix/store/w0byl70npn8n740k0cqv0nca24kakn6i-codex-0.164.0.drv",
    "nativeOutput": "/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0",
    "packageDrv": "/nix/store/54mhsv80vnfygx911cmj8k2spw6abw85-dev-workspace-0.2.0.drv",
    "packageOutput": "/nix/store/50cv184cinl4gh881ahnyvkd4v7ib51q-dev-workspace-0.2.0",
    "source": "/nix/store/s19xmbkjn0ndw4jmbdpxxck39cfw2ci0-source"
  },
  "lock": {
    "nodes": {
      "bun2nix": {
        "inputs": {
          "flake-parts": [
            "llm-agents",
            "flake-parts"
          ],
          "nixpkgs": [
            "llm-agents",
            "nixpkgs"
          ],
          "systems": [
            "llm-agents",
            "systems"
          ],
          "treefmt-nix": [
            "llm-agents",
            "treefmt-nix"
          ]
        },
        "locked": {
          "lastModified": 1790001035,
          "narHash": "sha256-1/SLBjSYBzDdDhvLQ83wrzBakyS/xNGgtxHGNuveOEQ=",
          "owner": "Mic92",
          "repo": "bun2nix",
          "rev": "07a5bfc8ac36c5370199343fa620b69f63186e33",
          "type": "github"
        },
        "original": {
          "owner": "Mic92",
          "ref": "llm-agents",
          "repo": "bun2nix",
          "type": "github"
        }
      },
      "codex-web": {
        "flake": false,
        "locked": {
          "lastModified": 1793209504,
          "narHash": "sha256-ikMRc8MsH73b0liht5AOEwk8HWBeRpA5rJgFQiHXi8U=",
          "owner": "aither64",
          "repo": "codex-web",
          "rev": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
          "type": "github"
        },
        "original": {
          "owner": "aither64",
          "repo": "codex-web",
          "rev": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
          "type": "github"
        }
      },
      "flake-parts": {
        "inputs": {
          "nixpkgs-lib": [
            "llm-agents",
            "nixpkgs"
          ]
        },
        "locked": {
          "lastModified": 1790898470,
          "narHash": "sha256-zTwuwezD0w3hpga6a6P8emidzAZFyWqlNeRBlpWOOl8=",
          "owner": "hercules-ci",
          "repo": "flake-parts",
          "rev": "024633cd702b10285db5cb19b40ad48d2399ba60",
          "type": "github"
        },
        "original": {
          "owner": "hercules-ci",
          "repo": "flake-parts",
          "type": "github"
        }
      },
      "llm-agents": {
        "inputs": {
          "bun2nix": "bun2nix",
          "flake-parts": "flake-parts",
          "nixpkgs": "nixpkgs",
          "systems": "systems",
          "treefmt-nix": "treefmt-nix"
        },
        "locked": {
          "lastModified": 1792920017,
          "narHash": "sha256-a4mZGtaldWR0DIsFbLgj9DI/5lVGbKDgQ6tbb2vWPfo=",
          "owner": "numtide",
          "repo": "llm-agents.nix",
          "rev": "ea188d2f072e0ec8d5b71245e228803672801a22",
          "type": "github"
        },
        "original": {
          "owner": "numtide",
          "repo": "llm-agents.nix",
          "rev": "ea188d2f072e0ec8d5b71245e228803672801a22",
          "type": "github"
        }
      },
      "nixpkgs": {
        "locked": {
          "lastModified": 1792116957,
          "narHash": "sha256-EjZqHKObBfIOeHZnMRVV87HB3pPq/WBkmRJWyFxmZu8=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "f20cd90e28fe0403873f473b29e42662cd86e8c4",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixpkgs-unstable",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "nixpkgs_2": {
        "locked": {
          "lastModified": 1788405554,
          "narHash": "sha256-r2f1oUwixlgq9zOdYLqJLfS/lWBT60/IITjhTKI59JU=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixos-26.05",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "root": {
        "inputs": {
          "codex-web": "codex-web",
          "llm-agents": "llm-agents",
          "nixpkgs": "nixpkgs_2"
        }
      },
      "systems": {
        "locked": {
          "lastModified": 1791244623,
          "narHash": "sha256-uuanbkFk8a313Zfrxdcz8Us/yQtaxNnKJtX8v0ZPpd8=",
          "owner": "nix-systems",
          "repo": "default",
          "rev": "d36eeed142f88b5a636f2e3856a53c61654cf29b",
          "type": "github"
        },
        "original": {
          "owner": "nix-systems",
          "repo": "default",
          "type": "github"
        }
      },
      "treefmt-nix": {
        "inputs": {
          "nixpkgs": [
            "llm-agents",
            "nixpkgs"
          ]
        },
        "locked": {
          "lastModified": 1791885023,
          "narHash": "sha256-C3alQ2MEt0zVrUSho5NUDo3jmhbff72++bfwoqT9Omo=",
          "owner": "numtide",
          "repo": "treefmt-nix",
          "rev": "0d6d739a833ba9a9c93034862e4a7b061a062a1c",
          "type": "github"
        },
        "original": {
          "owner": "numtide",
          "repo": "treefmt-nix",
          "type": "github"
        }
      }
    },
    "root": "root",
    "version": 7
  },
  "sha256": {
    "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json": "049042aaadcf2f19722fa1e893f926d2bdbd4d0ff092d80704ff4256e2a45fb1",
    "flake.lock": "7c8d439b3bd233518440dd95e0c66682e47963e670ceb89f327b73219911ed45",
    "flake.nix": "525282d8c056c496876084daa1a0ca4a64d39547a4af42c8c9aeef6d5439d17f",
    "nix/workspace-portal.nix": "d90c64bb5dc644a5004b0b7779ce31559ffb82568f115e70dd69a71cb43519da",
    "portal/go.mod": "e67aacf3b71f9463765a7e3515bbccc9336802eac6c189e467cbb04f5a76d32f",
    "portal/go.sum": "c4832cadff2537aa657d909280674fb9ac80864f98d2e5ced49c953cf8a2992a",
    "portal/internal/session/runtime-contract.json": "cd6074df83dd08b843966468e6282046c19b4832972c83a640acbf53c918484b"
  }
}
```

R3 ordinary rebase/fixup exit status: `0`.

### Final R3 fold identity and native test binding

- Final head `74d324930b52f2dce0e0d0a2b3f57704822fa778`; exact tree `2ca66d1929c03c340052f28143922b37b6b3fd83` equals pre-fold e306 tree; ordinary old/new diff empty.
- Seven complete groups, unchanged inherited/current-default lineage, no conflicts/source edit.
- Complete lock, source/vendor/catalog/runtime-contract hashes and every pre/post-fold evaluated identity match. No client/pin/schema/native upgrade or build.
- Range-diff [history-r3-final.range-diff](history-r3-final.range-diff), SHA-256 `9cdda8cf07578551c082664a4af4b8806b549dc6867595689bf5f81b7effea26`; only R3 is folded into maintenance.

```text
06246d3593c0fa7c9a9ccc2239ce3e2133335f29 portal: cancel ordinary requests during shutdown
ff1a6143a6b624bf6f360623c917a0ee087ff5be deps: select structured Codex RPC error data
d1093e1f5217863971e3eaa9dbad2e0391b067a0 host: add package switch decision and timing diagnostics
21f156098489998ed1127c17afb87593876e5127 maintenance: drain active work for workspace package switches
9fc73cb8292ecb9fa0b976cad0a10a1e36bfffed portal: show workspace update progress and cancellation
d798a277505300da5e68d079dc224433bd530b40 test: cover native maintenance wait and drain
74d324930b52f2dce0e0d0a2b3f57704822fa778 test: add production workspace maintenance VM acceptance
```

Fresh final evaluated input identities (evaluation only):

```json
{
  "assembledNativeDrv": "/nix/store/cjzwaczgsvfi41749cxvvl8cbfjfwjbb-codex-package-0.164.0.drv",
  "assembledNativeOutput": "/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0",
  "catalog": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json",
  "codexWebRevision": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
  "codexWebSource": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source",
  "codexWebVersion": "v0.0.0-20261028174504-2ee1e8cf3df1",
  "goModulesDrv": "/nix/store/z4rpzakhxd46anla8xnc2r72ywxvbx37-dev-workspace-0.2.0-go-modules.drv",
  "goModulesOutput": "/nix/store/0k4kbb2amx8fl4vxfv9wqjl88dw5r27v-dev-workspace-0.2.0-go-modules",
  "nativeDrv": "/nix/store/w0byl70npn8n740k0cqv0nca24kakn6i-codex-0.164.0.drv",
  "nativeOutput": "/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0",
  "packageDrv": "/nix/store/54mhsv80vnfygx911cmj8k2spw6abw85-dev-workspace-0.2.0.drv",
  "packageOutput": "/nix/store/50cv184cinl4gh881ahnyvkd4v7ib51q-dev-workspace-0.2.0",
  "source": "/nix/store/s19xmbkjn0ndw4jmbdpxxck39cfw2ci0-source"
}
```

Existing exact raw executable, read-only provenance check:

```json
{
  "assembledPackage": "/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0",
  "realpath": "/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/libexec/codex/bin/codex",
  "selectedRawPath": "/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/bin/codex",
  "sha256": "d2af1cd0ea4187d413c237e80204e94ffcd5c7d8142840a662156b89750f54ae",
  "version": "codex-cli 0.164.0"
}
```

The assembled package is separately identified. This raw standalone native proof is not a comparison to the full composed 5rm launcher and is not composed deployment verification. No production socket/config/profile/control or notices are part of the test. Native acceptance is gated on bounded all/tagged compile and clean identity proof, then one disposable fixture execution.

### R3 gates passed; exact-native run authorized

All portal packages compile; command 0.052 seconds. Tagged native fixture compile-only 0.051 seconds and whitespace pass. Source remains clean and exactly pre-fold tree. No broad suite repeated.

One run through fresh retained-catalog `gpt-6-luna`/low full-access/never utility, exact command `nix develop --command bash /tmp/workspace-maintenance-exact-native-74d32493.sh`, script SHA-256 `0149e94e3445c85d4cf49413e2a61f2b1d79f6de305a15f196a6fa6e55d9eea0`:

```sh
set -euo pipefail
for task_runtime_name in ${!DEV_SESSION_@}; do unset "$task_runtime_name"; done
export TMPDIR=/tmp
export DEV_WORKSPACES_CODEX_PROVIDERS=/tmp/workspace-maintenance-native-absent-provider-catalog.json
test ! -e "$DEV_WORKSPACES_CODEX_PROVIDERS"
test "$(git rev-parse HEAD)" = 74d324930b52f2dce0e0d0a2b3f57704822fa778
test "$(git rev-parse 'HEAD^{tree}')" = 2ca66d1929c03c340052f28143922b37b6b3fd83
test -z "$(git status --porcelain=v1)"
export LIVE_SWITCH_CODEX=/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0/bin/codex
test -x "$LIVE_SWITCH_CODEX"
go -C portal test -mod=readonly -tags=live_switch_integration ./cmd/workspace-portal -run '^TestNativeWorkspaceMaintenanceDirectWait$' -count=1 -v
```

Watcher owns execution/log/status/elapsed and escalation, with no diagnosis/edits/retry. Four fixture cases each have 90-second contexts; expected minutes. Over six minutes requires status/escalation while retaining ownership, not a timeout-kill. Failure stops for lead/owner diagnosis. Only test-owned disposable App Server/MCP/provider state is used; no live socket/profile/HUP or VM run. Result pending.

Exact-native operation launched once as fresh watcher `/root/exact_native_maintenance`; native tool/executor explicitly uses full-access/never policy from the matched retained catalog. Log/status/elapsed prefix `/tmp/workspace-maintenance-exact-native-74d32493`. Parent does not duplicate polling or execution.

### Exact-native run: concrete fixture startup failure, command still owned

Watcher reported the first two cases reached their 90-second private-socket wait deadline. Native startup rejected the synthetic `maintenance-fixture` model because it lacks both `base_instructions` and `model_messages.instructions_template`. Third case was entered; no final status yet. This is an author-owned fixture catalog defect and establishes no maintenance runtime result.

At the bounded watcher observation, owned ancestry was nix-shell 2616888 -> assigned bash 2616895 -> go test 2617763 -> workspace-portal.test 2617969; no native daemon appeared in that owned tree. Watcher retains execution handle 63547. Complete log prefix `/tmp/workspace-maintenance-exact-native-74d32493`; no parent duplicate polling, source edit, retry or cancellation. The failure and continued process ownership were escalated to lead. Final status remains pending; existing source/fold/input proofs are unchanged.

### First native attempt complete and reconciled before repair

The run completed naturally with exit 1 after 370 seconds before an authorized interrupt was necessary. All four cases timed out waiting for native startup; native rejected the incomplete synthetic model catalog. No cancellation occurred. Watcher reported the owned process tree exited; parent confirmed all four previously reported owned PIDs absent before repair. No active native test remains. Preserved failed-head ref `2026-10-28-workspace-deploy-speed-native-failed-74d32493`; original reviewed/folded source, native hash and complete inputs remain above.

```json
{
  "previousOwnedPidStillExists": {
    "2616888": false,
    "2616895": false,
    "2617763": false,
    "2617969": false
  },
  "receipts": {
    "/tmp/workspace-maintenance-exact-native-74d32493.elapsed": {
      "bytes": 4,
      "content": "370",
      "sha256": "1128e21c6f4fbe8d60954f40b65239c00c2c58f1dc17c7995f108623001892e1"
    },
    "/tmp/workspace-maintenance-exact-native-74d32493.log": {
      "bytes": 3931,
      "sha256": "3f8cf37dd38cc2c1ea988a07bf3f09068a4f80ac4e208f856c82079be2d3ff92"
    },
    "/tmp/workspace-maintenance-exact-native-74d32493.sh": {
      "bytes": 723,
      "sha256": "0149e94e3445c85d4cf49413e2a61f2b1d79f6de305a15f196a6fa6e55d9eea0"
    },
    "/tmp/workspace-maintenance-exact-native-74d32493.status": {
      "bytes": 2,
      "content": "1",
      "sha256": "4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865"
    }
  }
}
```

Exact upstream `rust-v0.164.0/codex-rs/protocol/src/openai_models.rs:914-955` promotes legacy base_instructions or requires canonical model_messages.instructions_template; :941-951 emits the observed validation error. The full upstream catalog and shipped naming/reporting fixture conventions provide canonical model_messages. The one synthetic fixture omitted both. Authorized repair adds only the canonical instructions_template to that model, with no behavior-assertion relaxation or production/model-policy changes.

### Committed fixture metadata repair and one retry binding

Head `219e6901a86fdc4e9c77e88b9ac9373947272cf7`, tree `24de3ec472044bdbb4011df825a5600b8abc8c4f`, clean; one file/two added lines, canonical model instruction template plus rationale comment. Normal mutex/tempbody commit; gofmt/tagged compile-only 0.053 seconds/whitespace pass. All failure receipts and old reviewed head preserved. No production/assertion/native/schema/pin changes.

Fresh final retry evaluation (not build):

```json
{
  "assembledNativeDrv": "/nix/store/cjzwaczgsvfi41749cxvvl8cbfjfwjbb-codex-package-0.164.0.drv",
  "assembledNativeOutput": "/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0",
  "catalog": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json",
  "codexWebRevision": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
  "codexWebSource": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source",
  "codexWebVersion": "v0.0.0-20261028174504-2ee1e8cf3df1",
  "goModulesDrv": "/nix/store/w8mmcy7jzv3xphaxqmgkfspb4sqn95gq-dev-workspace-0.2.0-go-modules.drv",
  "goModulesOutput": "/nix/store/0k4kbb2amx8fl4vxfv9wqjl88dw5r27v-dev-workspace-0.2.0-go-modules",
  "nativeDrv": "/nix/store/w0byl70npn8n740k0cqv0nca24kakn6i-codex-0.164.0.drv",
  "nativeOutput": "/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0",
  "packageDrv": "/nix/store/nsr9j144flv16pvnyflbli7n2g413jm5-dev-workspace-0.2.0.drv",
  "packageOutput": "/nix/store/drkdhx9j8ypad80c3w357wa2dp6r56ys-dev-workspace-0.2.0",
  "source": "/nix/store/l5sziaw5ai8d4xfvk2vwf0h9mmkx2kkl-source"
}
```

The complete lock graph and prior vendor/runtime-contract/catalog hashes remain unchanged. Raw native, assembled package, client and catalog identities match the first attempt, including raw SHA-256 `d2af1cd0ea4187d413c237e80204e94ffcd5c7d8142840a662156b89750f54ae`. Source/package derivations are freshly bound to the repaired fixture head, not reused from prior source.

One retry exact command `nix develop --command bash /tmp/workspace-maintenance-exact-native-219e6901.sh`, script SHA-256 `1d161260c63f06f9b6cafe5beea0eb5ff01fd44732a1e02e95f7cae099bcab4c`. Same selector/private native fixture boundaries, fresh pinned Luna/low full-access/never utility. Distinct prefix `/tmp/workspace-maintenance-exact-native-219e6901` preserves first attempt. Same startup failure must stop immediately via owned tool interrupt; any new failure stops/escalates with bounded output/ownership, no source change or further retry.

Second exact-native operation launched once as fresh watcher `/root/exact_native_retry`, exact repaired head219e6901. Watcher is instructed to use an interruptible owned PTY, stop only its own run on the already-known missing-instructions startup error, and escalate any new failure without edits/retry. Separate receipts prefix `/tmp/workspace-maintenance-exact-native-219e6901`.

### Second exact-native attempt: failed configuration-policy observation

Fresh Luna/low watcher executed the one authorized retry at `219e6901a86fdc4e9c77e88b9ac9373947272cf7`, tree `24de3ec472044bdbb4011df825a5600b8abc8c4f`. Exit 1, total 20 seconds (Go package 4.957 seconds). Raw native version/realpath/SHA matches the bound 0.164 executable. Startup passed the repaired model catalog; no repeat missing-instructions failure.

All four cases then failed: three `owned-server exposure unsupported config-unavailable`; strict=true `wrong strict refusal: config-unavailable`. This is a new config/native policy-observation failure, not evidence of supported direct exposure or maintenance safety. No tool-blocking, drain, successful source exit or queue/goal retention acceptance can be claimed.

The run completed; watcher reported no owned process remains active. Runtime is clean at the exact tested head/tree. No further fixture/product/source change, retry or history rewrite was made. Lead received failure report `ed2a989e-8338-45e4-b899-32f77d735353`; diagnosis/source ownership is routed through lead (owner2 native policy/application; implementer0 fixture). No VM/deployment/publication/integration/session lifecycle action occurred.

```json
{
  "/tmp/workspace-maintenance-exact-native-219e6901.elapsed": {
    "bytes": 3,
    "content": "20",
    "sha256": "5378796307535df3ec8d8b15a2e2dc5641419c3d3060cfe32238c0fa973f7aa3"
  },
  "/tmp/workspace-maintenance-exact-native-219e6901.log": {
    "bytes": 1655,
    "sha256": "19964c5ccf9c8dd9c0f1591347adda871fa0b220bf3434aab8c26a51a43290f4"
  },
  "/tmp/workspace-maintenance-exact-native-219e6901.sh": {
    "bytes": 723,
    "sha256": "1d161260c63f06f9b6cafe5beea0eb5ff01fd44732a1e02e95f7cae099bcab4c"
  },
  "/tmp/workspace-maintenance-exact-native-219e6901.status": {
    "bytes": 2,
    "content": "1",
    "sha256": "4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865"
  }
}
```

The first 370-second failed-run receipt hashes were rechecked and remain unchanged. Full final source/input evaluation above binds this retry, while assembled-j4 and future composed-launcher/deployment proof remain separate gates. The authorized package ends with a real failed native acceptance result; implementation is not claimed complete or deployment-ready.

### Accepted fixture transport correction

Lead accepted the local root cause: pinned2ee Client.requestWithAdmission rejects config/read and thread/loaded/list in ObserverOnly mode before native I/O. The fixture used that restricted mode, unlike production maintenanceControl.client. This did not establish unsupported native configuration. Preserve second failed-head ref `2026-10-28-workspace-deploy-speed-native-config-failed-219e6901`; both prior failed executions are complete with no owned processes active.

Authorized exact fixture correction removes only ObserverOnly from both dedicated-passive constructors; implicitresume=false and zero Subscribe calls remain. No generic client allowlist/API/native policy or assertions change. One compile/commit and one fresh exact-native run are authorized, with separate evidence and no automatic further retry.

### Committed transport correction and fresh exact-native binding

Head `fb77a6099102fcee192b469b184fc66185c10bae`, tree `9ee0c3d2f8540b18fea6642e24a4ee518d8c1c93`, clean. Exact onefile/two ObserverOnly flag removals, implicitresume=false and zero watches retained. Gofmt/tagged compile-only 0.058 seconds/whitespace pass; ordinary mutex/tempbody commit. No history rewrite or production/assertion/API change. Both prior failures remain intact and reconciled.

Fresh final source/input evaluation (no build):

```json
{
  "assembledNativeDrv": "/nix/store/cjzwaczgsvfi41749cxvvl8cbfjfwjbb-codex-package-0.164.0.drv",
  "assembledNativeOutput": "/nix/store/j4nyp5h6xbd9vcllyhyj853qrj688dd1-codex-package-0.164.0",
  "catalog": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source/codex/ephemeral_luna_models.json",
  "codexWebRevision": "2ee1e8cf3df10b74ab753ed5f99b23585d71667a",
  "codexWebSource": "/nix/store/pliw2lqigfh1ldshxikmh6m3861mf065-source",
  "codexWebVersion": "v0.0.0-20261028174504-2ee1e8cf3df1",
  "goModulesDrv": "/nix/store/l752jqjx7b4090saghi8nygdlz37ky29-dev-workspace-0.2.0-go-modules.drv",
  "goModulesOutput": "/nix/store/0k4kbb2amx8fl4vxfv9wqjl88dw5r27v-dev-workspace-0.2.0-go-modules",
  "nativeDrv": "/nix/store/w0byl70npn8n740k0cqv0nca24kakn6i-codex-0.164.0.drv",
  "nativeOutput": "/nix/store/16f481b2zzvyvr2ycw51sm51b3f0508f-codex-0.164.0",
  "packageDrv": "/nix/store/120p8fgbpwn5v0in5a8q9rqjf1ny6d31-dev-workspace-0.2.0.drv",
  "packageOutput": "/nix/store/b1v1j03sbpa8j88iwxlvrl53mcv771wq-dev-workspace-0.2.0",
  "source": "/nix/store/4f6d7zy699hcqwg1b4wm986rix9bb0li-source"
}
```

Complete lock/vendor/schema/catalog hashes remain unchanged, raw0.164/hash d2af1cd0ea4187d413c237e80204e94ffcd5c7d8142840a662156b89750f54ae and separately identified assembledj4 unchanged.

One authorized retry command `nix develop --command bash /tmp/workspace-maintenance-exact-native-fb77a609.sh`, script SHA-256 `80d695dc3110c02bc49433cdfabef72b905f61a57a953062ac4d98ad2a38ac60`; same exact selector/private state/child environment. Fresh retained Luna/low full-access/never watcher, separate prefix `/tmp/workspace-maintenance-exact-native-fb77a609`. Known predictable failures stop own run early; any new failure is reported without automatic edit/retry.

### Third failed run interruption reconciled without a cached-PID signal

Tool CTRL-C exited the monitor wrapper 130. Its child had a separate process group; precise live facts were escalated before another method. Lead authorized one exact revalidated group SIGINT, but all three recorded owned PIDs and PGID3351339 were absent on immediate revalidation, so no stale numeric signal was sent. Known fixture paths/sockets from the private native log are absent. The final log records failed cases; actual child exit status/elapsed remain unavailable because the wrapper writer died. Original missing status/elapsed files remain missing, never forged. A separate cancellation receipt preserves monitor130 versus child-status uncertainty.

Cancellation receipt `/tmp/workspace-maintenance-exact-native-fb77a609.cancellation.json`, SHA-256 `3c47965efb21bc83152aeef50fd9bdf7a40f1f48769f0302ca8ddd6413c65199`. Full failed log SHA-256 `d7b0f229884231501dec5ecb75f74d2456591fad2c2593e71b4f30b9989f1b6a`. No run/known native fixture socket remains owned; no production/session cleanup or broad signal occurred.

### One first-case pending-proof diagnostic source binding

Uncommitted TEST-ONLY instrumentation atop clean fb77a609, one owned fixture file +58 lines. SHA-256 `3380dfe4c8d160eecbc9bf7607f61f848219f5e91be9a939adaa8b5f80f417d2`; gofmt/tagged compile-only 0.049 seconds/whitespace pass. Env-gated wrapper captures first actual production VerifyWait proof/error before revocation, logs controller status/error and bounded synthetic native metadata/turns/items/loaded/descendant observations, then returns before queue/goal/HUP/drain/continuation. No production adapter/assertion/pin/schema change.

Exact diagnostic command `nix develop --command bash /tmp/workspace-maintenance-pending-proof-diagnostic.sh`, script SHA-256 `b2e669c19888f9bf4880af6ccf48cc5885f258159cf3892e2ce83d696a7e982c`. Selector `^TestNativeWorkspaceMaintenanceDirectWait$/^code_mode$/^strict=absent$` selects only first case; this is NOT acceptance coverage. Prior failed run fully reconciled. Fresh utility attempted if available; otherwise visible minimal-output parent monitoring retains this one operation. No automatic second diagnostic/retry permitted.

### First-case pending-proof diagnostic result

The one diagnostic completed (exit 1; Go package 2.887 seconds), with no active tool command. Its exact private fixture root/socket is absent after ordinary test cleanup. No queue/goal mutation, HUP, drain, continuation or profile work occurred. The source remains only the explicitly labeled uncommitted +58-line test diagnostic atop fb77a609.

First actual production VerifyWait result before Revoke: `pending-maintenance-tool-absent`, empty proof. Controller returned `retry-wait` with that reason and nil error. Native actor metadata was active with exact synthetic cwd; source turn `01a18481-c2d4-7ef1-9e83-66493ffc1ba1` remained inProgress, itemsView notLoaded. The later item page contained the matching MCP item `maintenance-response-4-call` as completed, with exact operation/nonce/ack and result `retry-wait: pending-maintenance-tool-absent` (100 ms duration). Loaded actors were idle+source; descendants were empty.

Timing limit: raw item observations were made after the first verifier refusal/controller response. They prove the eventual matching native item and refusal result, not the exact content of the earlier verifier RPC. Owner2 receives this limitation and owns read-only pending-item/materialization analysis before any correction. The final existing provider assertion fails because diagnostic retry-wait is not a maintenance finish; the diagnostic is deliberately not acceptance coverage. No further probe, product change or rerun was made.

Lead report `ce197f0d-ac1c-40f8-b05c-f0e3d16b65b6`; owner2 message `c3d08c56-07a5-49ec-b097-96ce79f394f5`. Complete synthetic payload and source identity are retained in the following receipts:

```json
{
  "/tmp/workspace-maintenance-pending-proof-diagnostic.elapsed": {
    "bytes": 3,
    "content": "14",
    "sha256": "9a92adbc0cee38ef658c71ce1b1bf8c65668f166bfb213644c895ccb1ad07a25"
  },
  "/tmp/workspace-maintenance-pending-proof-diagnostic.log": {
    "bytes": 5656,
    "sha256": "93b61debc09dd62bf1119fa2abf65f96d82e7a369a9df645f9eff002aa4eb279"
  },
  "/tmp/workspace-maintenance-pending-proof-diagnostic.sh": {
    "bytes": 581,
    "sha256": "b2e669c19888f9bf4880af6ccf48cc5885f258159cf3892e2ce83d696a7e982c"
  },
  "/tmp/workspace-maintenance-pending-proof-diagnostic.status": {
    "bytes": 2,
    "content": "1",
    "sha256": "4355a46b19d348dc2f57c046f8ef63d4538ebb936000f3c9ee954a27460dd865"
  }
}
```

Both prior exact-native failed runs and the reconciled third-run cancellation record remain intact. No acceptance/deployment claim follows from this diagnostic.

## Separate retained-observer material revision receipt

[observer-revision-history.md](observer-revision-history.md) preserves the new two-repository client fold/final pin and runtime d0 baseline/seven-group consolidation, exact tree/input proofs and scoped quick checks. It leaves this historical review/failure evidence intact and does not claim old reviews accept the new observer/lifetime behavior.
