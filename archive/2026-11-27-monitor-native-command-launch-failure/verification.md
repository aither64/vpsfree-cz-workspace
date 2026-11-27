# Verification and recovery evidence

## Installed-runtime reproduction (2026-11-27 UTC)

Package: `/nix/store/0b87p0xy0acfs2kn7m20isa196my848p-dev-workspace-0.2.0`.
Catalog: `4ae58b06cf34c345d952f2ce0288a78d739c5ee06584292062220a217e7f7922`.
Watcher: `gpt-6-luna`, low, danger-full-access, approval never.
Both probes belonged to this session and used harmless printf commands in its
own dev-workspace worktree. No other session evidence or operations were used.

- `4f4e795ae9cc410b81d056ac54d82f10`: explicit “Run ... once” brief;
  utility `01a21e41-bd48-73b2-b387-ccedec863810`, turn
  `01a21e41-c31c-7472-b57d-82047d3798f7`. It first made a malformed status call,
  then executed its source once with exit 0 and reported passed. Ordinary worker
  delivery reached this active lead.
- `c00e759a11de4d1aa8d7cd20495bf942`: “Monitor the exact local verification
  operation” brief; utility `01a21e42-b412-7f03-88a7-4a593ae299e8`, turn
  `01a21e42-b991-75e1-b589-8dd691d81e8a`. At 18:27:04 it used operationId on
  status and was rejected; at 18:27:07 and 18:27:14 it polled valid status.
  At 18:27:25 and 18:27:30 it tried terminal incomplete reports with id and
  operationId, both rejected. Its report text cited the bootstrap marker as the
  reason not to launch the command. No command tool was invoked.
- Cancellation at 18:27:32 revoked unsent delivery. Native completion at
  18:27:35.846097152 produced the worker's terminal incomplete event, delivery
  canceled. Status still displayed launch.state running with terminatedAt.
- All six code-mode calls had completed outputs; none yielded a running cell
  or tool session. Resolution `89d28ddbe4cd43eab1198f1e7c588b99` succeeded at
  18:31:36 after runtime native-quiescence and receipt checks. It preserved the
  original incomplete event and launch receipt. No source process/build/output
  existed; no utility or session was archived, stopped or removed.

These are live model observations, not a synthetic provider's inference.
The two different briefs demonstrate prompt sensitivity; they do not establish
a statistical failure rate or explain every possible launch stall.

## Quick checks

Repository environment: `nix develop --command`.

- `go -C portal test -mod=readonly ./internal/monitoroperation ./cmd/workspace-portal -run 'Test(LocalLaunch|AcceptedUnlaunched|Operation|Monitor)' -count=1`: passed (7.4 s / 1.7 s after shell preparation).
- `go -C portal test -mod=readonly -tags live_switch_integration -run '^$' ./cmd/workspace-portal`: passed compile-only.
- `git diff --check`: passed.
- Initial regression setup tried to rewrite an immutable envelope through the
  transactional store and correctly failed. Corrected the test to seed a
  historical on-disk fixture, then reran successfully. Production guards stayed
  unchanged.

## Remaining verification

Independent final review, candidate build, native fixture cases and feature CI.
No installed package switch or deployment has occurred.

## Reviewed candidate and publication

Final head: `e5b83540e8de9f9f787308675fb212e497afc233` (one-sentence review
advisory folded into the original commit). Focused MCP selector test passed.
Branch published at `aither64/dev-workspace`,
`2026-11-27-monitor-native-command-launch-failure`.
Saved comparison base is `066691a37851742bbc47179c32b0077b0b0a016f`.

Native build/test operation `21d5a10608bc4e98a19f85b79803e40a`:
thread `01a21e4e-26b4-71a2-bce4-d5ee480fcc3a`,
turn `01a21e4e-2dcc-77b0-b0c3-8a3def86b87a`.
The execution script is `artifacts/verify-native.sh`; build and native logs stay
in artifacts. Managed input uses committed workspace policy at
`3a95fe8284de1e5e5c2e63b5b102d15399d2fb8f`, extension
`39470c642bace7a09d25194aea30100575c5efe2`, with only the direct nested runtime
overridden to the final source. No lockfile write or package selection.

CI: https://github.com/aither64/dev-workspace/actions/runs/46051140343,
workflow 354263807, attempt 1, final reviewed head. Runtime-CI observer
`1a3cf9a839a14c50b19a580ceca4a390` acknowledged durable direct-ci registration.

## Candidate/native results

Build and all 13 native fixture cases passed. Native fixture elapsed 91.51 s.
Includes normal success/failure, escalation, busy lead, steer race, portal/native
restart, lost reply, cancellation/unknown receipt, missing report, unlaunched
and canceled-unlaunched source commands. No source markers existed in the two
unlaunched cases; active native resolution refused, later immutable resolution
succeeded. Raw test evidence: artifacts/native-fixture.log.

Candidate derivation: `/nix/store/1vshazby1sr2yj06r39vvsqnxlkwab3z-dev-workspace-0.2.0.drv`.

Candidate output: `/nix/store/rn0g37zbyf8bkihdz11qgmz7zl0j61rp-dev-workspace-0.2.0`.

Pinned native ELF: `/nix/store/2rqwqchjlv6l2nw5l491pkhvrsijn50c-codex-package-0.165.0/libexec/codex/bin/codex`.

The candidate was never selected as the workspace profile. Its public monitor
CLI started only this session's live-model smoke using the ordinary identity,
authority and operation store. The serving helper/worker remained installed.

Live smoke `c3a320b8323e4740bc8bb50246223bae`, utility
`01a21e51-e4e8-7080-a568-e25554616b04`, turn
`01a21e51-eaab-7183-8c0c-5991226aed44`, used the exact formerly failing neutral
brief. After tool discovery, it executed the source once at 18:43:41 UTC, then
reported terminal passed/exit 0 at 18:43:44. No self-status polling. Exact output
file contained one `candidate-native-launch` line. This is a live-model smoke,
not a statistical reliability guarantee.

### Complete candidate input graph

```json
{
  "root": {
    "__final": true,
    "lastModified": 1795804554,
    "narHash": "sha256-G4cKrxHa+wMqaasaLWbrMPmeMX/FhT55eFEV2vXSjE0=",
    "path": "/home/aither/workspace/ai/vpsfree.cz/work/2026-11-27-monitor-native-command-launch-failure/artifacts/build-input",
    "type": "path"
  },
  "locks": {
    "nodes": {
      "bun2nix": {
        "inputs": {
          "flake-parts": [
            "vpsfree-dev-workspace",
            "dev-workspace",
            "llm-agents",
            "flake-parts"
          ],
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "dev-workspace",
            "llm-agents",
            "nixpkgs"
          ],
          "systems": [
            "vpsfree-dev-workspace",
            "dev-workspace",
            "llm-agents",
            "systems"
          ],
          "treefmt-nix": [
            "vpsfree-dev-workspace",
            "dev-workspace",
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
          "lastModified": 1795594427,
          "narHash": "sha256-rLBeHQVPUfmqPw0tMjkenkp+BA0Xi2VX/iMz+4wiT9c=",
          "owner": "aither64",
          "repo": "codex-web",
          "rev": "2547d535eefd4154afef4125ea0fb76e5894a8b6",
          "type": "github"
        },
        "original": {
          "owner": "aither64",
          "repo": "codex-web",
          "rev": "2547d535eefd4154afef4125ea0fb76e5894a8b6",
          "type": "github"
        }
      },
      "dev-workspace": {
        "inputs": {
          "codex-web": "codex-web",
          "llm-agents": "llm-agents",
          "nixpkgs": "nixpkgs_2",
          "pi": "pi"
        },
        "locked": {
          "lastModified": 1795804739,
          "narHash": "sha256-5Nwf9iJznX2u4WC4Ky8OkJQNgJNcg17bTn1pdP4djjI=",
          "ref": "refs/heads/2026-11-27-monitor-native-command-launch-failure",
          "rev": "e5b83540e8de9f9f787308675fb212e497afc233",
          "revCount": 907,
          "type": "git",
          "url": "file:///home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-27-monitor-native-command-launch-failure/dev-workspace"
        },
        "original": {
          "owner": "aither64",
          "repo": "dev-workspace",
          "rev": "066691a37851742bbc47179c32b0077b0b0a016f",
          "type": "github"
        }
      },
      "devcluster-vpsadmin": {
        "inputs": {
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "devcluster-vpsadmin",
            "vpsadminos",
            "nixpkgs"
          ],
          "vpsadminos": [
            "vpsfree-dev-workspace",
            "devcluster-vpsadminos"
          ]
        },
        "locked": {
          "lastModified": 1790686487,
          "narHash": "sha256-R8Fi7PyyMGsdx8804NLNng/RWkJ1Io9si43N9ClUm18=",
          "owner": "vpsfreecz",
          "repo": "vpsadmin",
          "rev": "5c76e3290481b297dcd0baa76d246133f0353d8f",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "repo": "vpsadmin",
          "rev": "5c76e3290481b297dcd0baa76d246133f0353d8f",
          "type": "github"
        }
      },
      "devcluster-vpsadminWebui": {
        "inputs": {
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "devcluster-vpsadminos",
            "nixpkgs"
          ],
          "vpsadmin": [
            "vpsfree-dev-workspace",
            "devcluster-vpsadmin"
          ]
        },
        "locked": {
          "lastModified": 1790685797,
          "narHash": "sha256-/lP+kojPzRPQiiBbuHZB6zNG86+1TySxWmHOBS7hWgo=",
          "owner": "vpsfreecz",
          "repo": "vpsadmin-webui",
          "rev": "534caa83a5f97d2b40b4a126886649b14dc9e8d3",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "repo": "vpsadmin-webui",
          "rev": "534caa83a5f97d2b40b4a126886649b14dc9e8d3",
          "type": "github"
        }
      },
      "devcluster-vpsadminos": {
        "inputs": {
          "impermanence": "impermanence",
          "netlinkrb": "netlinkrb",
          "nixpkgs": "nixpkgs_5",
          "nixpkgsUnstable": "nixpkgsUnstable",
          "ruby-lxc": "ruby-lxc"
        },
        "locked": {
          "lastModified": 1789205372,
          "narHash": "sha256-fbKoi1+fQOAduD7cE1gnYtPQfoqK6VnbThnoDIOmlrw=",
          "owner": "vpsfreecz",
          "repo": "vpsadminos",
          "rev": "15802517e2d92dda4ddc07ebac3d1d7ea087b430",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "repo": "vpsadminos",
          "rev": "15802517e2d92dda4ddc07ebac3d1d7ea087b430",
          "type": "github"
        }
      },
      "devcluster-vpsf-status": {
        "inputs": {
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "devcluster-vpsadminos",
            "nixpkgs"
          ],
          "vpsadmin": [
            "vpsfree-dev-workspace",
            "devcluster-vpsadmin"
          ],
          "vpsadminos": [
            "vpsfree-dev-workspace",
            "devcluster-vpsadminos"
          ]
        },
        "locked": {
          "lastModified": 1788260265,
          "narHash": "sha256-4iun0P87K5kKG2vYi6Beio/1iWlHmNYFjD8Hlg2qGgk=",
          "owner": "vpsfreecz",
          "repo": "vpsf-status",
          "rev": "587cd65bb02e6dddea7f6b6409e42a15f36ab4fb",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "ref": "master",
          "repo": "vpsf-status",
          "type": "github"
        }
      },
      "flake-parts": {
        "inputs": {
          "nixpkgs-lib": [
            "vpsfree-dev-workspace",
            "dev-workspace",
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
      "home-manager": {
        "inputs": {
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "devcluster-vpsadminos",
            "impermanence",
            "nixpkgs"
          ]
        },
        "locked": {
          "lastModified": 1768598210,
          "narHash": "sha256-kkgA32s/f4jaa4UG+2f8C225Qvclxnqs76mf8zvTVPg=",
          "owner": "nix-community",
          "repo": "home-manager",
          "rev": "c47b2cc64a629f8e075de52e4742de688f930dc6",
          "type": "github"
        },
        "original": {
          "owner": "nix-community",
          "repo": "home-manager",
          "type": "github"
        }
      },
      "home-manager_2": {
        "inputs": {
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "kb-runtime",
            "vpsadmin",
            "vpsadminos",
            "impermanence",
            "nixpkgs"
          ]
        },
        "locked": {
          "lastModified": 1768598210,
          "narHash": "sha256-kkgA32s/f4jaa4UG+2f8C225Qvclxnqs76mf8zvTVPg=",
          "owner": "nix-community",
          "repo": "home-manager",
          "rev": "c47b2cc64a629f8e075de52e4742de688f930dc6",
          "type": "github"
        },
        "original": {
          "owner": "nix-community",
          "repo": "home-manager",
          "type": "github"
        }
      },
      "impermanence": {
        "inputs": {
          "home-manager": "home-manager",
          "nixpkgs": "nixpkgs_4"
        },
        "locked": {
          "lastModified": 1769548169,
          "narHash": "sha256-03+JxvzmfwRu+5JafM0DLbxgHttOQZkUtDWBmeUkN8Y=",
          "owner": "nix-community",
          "repo": "impermanence",
          "rev": "7b1d382faf603b6d264f58627330f9faa5cba149",
          "type": "github"
        },
        "original": {
          "owner": "nix-community",
          "repo": "impermanence",
          "type": "github"
        }
      },
      "impermanence_2": {
        "inputs": {
          "home-manager": "home-manager_2",
          "nixpkgs": "nixpkgs_6"
        },
        "locked": {
          "lastModified": 1769548169,
          "narHash": "sha256-03+JxvzmfwRu+5JafM0DLbxgHttOQZkUtDWBmeUkN8Y=",
          "owner": "nix-community",
          "repo": "impermanence",
          "rev": "7b1d382faf603b6d264f58627330f9faa5cba149",
          "type": "github"
        },
        "original": {
          "owner": "nix-community",
          "repo": "impermanence",
          "type": "github"
        }
      },
      "kb-runtime": {
        "inputs": {
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "kb-runtime",
            "vpsadminos",
            "nixpkgs"
          ],
          "toolsNixpkgs": "toolsNixpkgs",
          "vpsadmin": "vpsadmin",
          "vpsadminos": [
            "vpsfree-dev-workspace",
            "kb-runtime",
            "vpsadmin",
            "vpsadminos"
          ],
          "vpsfStatus": "vpsfStatus"
        },
        "locked": {
          "lastModified": 1791888937,
          "narHash": "sha256-qofeqqWiqmPgY54qW7objZAq8iwDmLzLbzBTSYs0xLs=",
          "owner": "vpsfreecz",
          "repo": "vpsfree-kb-contracts",
          "rev": "ce2c8cd9358c3636e5d39343e595df813a0b197f",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "repo": "vpsfree-kb-contracts",
          "rev": "ce2c8cd9358c3636e5d39343e595df813a0b197f",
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
          "lastModified": 1793167323,
          "narHash": "sha256-JxeqQKUhBn5kj6xfE4nIrxw/q3jFJyT+TKc8mLsnuhc=",
          "owner": "numtide",
          "repo": "llm-agents.nix",
          "rev": "91ff550fe42d4dd51dcf8b6bad87a0134fe7f314",
          "type": "github"
        },
        "original": {
          "owner": "numtide",
          "repo": "llm-agents.nix",
          "rev": "91ff550fe42d4dd51dcf8b6bad87a0134fe7f314",
          "type": "github"
        }
      },
      "netlinkrb": {
        "flake": false,
        "locked": {
          "lastModified": 1562850306,
          "narHash": "sha256-0bXTWUdUDr2XP+bEIfIbxXap8Niva/IoPXTxFeXXImg=",
          "owner": "vpsfreecz",
          "repo": "netlinkrb",
          "rev": "d9de53d843d2586ffa5b7b404887fa801c697ddf",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "repo": "netlinkrb",
          "type": "github"
        }
      },
      "netlinkrb_2": {
        "flake": false,
        "locked": {
          "lastModified": 1562850306,
          "narHash": "sha256-0bXTWUdUDr2XP+bEIfIbxXap8Niva/IoPXTxFeXXImg=",
          "owner": "vpsfreecz",
          "repo": "netlinkrb",
          "rev": "d9de53d843d2586ffa5b7b404887fa801c697ddf",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "repo": "netlinkrb",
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
      "nixpkgs-darwin-x64": {
        "locked": {
          "lastModified": 1788334797,
          "narHash": "sha256-nskSa8kDimM7F0VFSP8IdoSNo4G0vKzOtxwvOFpoGDI=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "c19db427a1fdfc7591c0b0baeb4665dcef2c61da",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixpkgs-26.05-darwin",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "nixpkgsUnstable": {
        "locked": {
          "lastModified": 1789006805,
          "narHash": "sha256-xB8mKMOx1IA9vTDNLmJZ6n4wCMq/cuWBBOzGCRnqxrU=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "8ce4ef6cb6f871616146b9fe26d2a5ae594e94fe",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixos-unstable",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "nixpkgsUnstable_2": {
        "locked": {
          "lastModified": 1788179007,
          "narHash": "sha256-hn1oU2rue2SYK8dAr8+WNZWtbsz1S2W5mnHlSEuh3bo=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "34ab99075ac4f7e40cf037eef32cb1c360bb85e9",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixos-unstable",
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
      "nixpkgs_3": {
        "locked": {
          "lastModified": 1788316716,
          "narHash": "sha256-bc7rSpXIdn9QWGNqfWcPZWOhEVF8NoeAZkWq0XWnf/k=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "3ed67ec0a4d3c7ab4ae1f04f8ee8df07bfa506a2",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixos-unstable",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "nixpkgs_4": {
        "locked": {
          "lastModified": 1768564909,
          "narHash": "sha256-Kell/SpJYVkHWMvnhqJz/8DqQg2b6PguxVWOuadbHCc=",
          "owner": "nixos",
          "repo": "nixpkgs",
          "rev": "e4bae1bd10c9c57b2cf517953ab70060a828ee6f",
          "type": "github"
        },
        "original": {
          "owner": "nixos",
          "ref": "nixos-unstable",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "nixpkgs_5": {
        "locked": {
          "lastModified": 1789114715,
          "narHash": "sha256-ugpsyk3NM2s87vXfUiIIiibbJ4Pp0JPS5p/3mfs+q+c=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "21a67dc470149f337cecafbe965d8d252a390518",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixos-26.05",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "nixpkgs_6": {
        "locked": {
          "lastModified": 1768564909,
          "narHash": "sha256-Kell/SpJYVkHWMvnhqJz/8DqQg2b6PguxVWOuadbHCc=",
          "owner": "nixos",
          "repo": "nixpkgs",
          "rev": "e4bae1bd10c9c57b2cf517953ab70060a828ee6f",
          "type": "github"
        },
        "original": {
          "owner": "nixos",
          "ref": "nixos-unstable",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "nixpkgs_7": {
        "locked": {
          "lastModified": 1788187754,
          "narHash": "sha256-bu1QxmXKmPuvBLN7bHP355OV9Qo13x9WCiRDH62CqRM=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "5dfba6236110080a54247d6460bc2ff5dda939cc",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixos-26.05",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "nixpkgs_8": {
        "locked": {
          "lastModified": 1789009968,
          "narHash": "sha256-GB16oaxpsrnGNnGIE+0uYBqMRzB9X6FYDUvjvnJAYew=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "d58a46e3bc02d91ebe04667f8397752a749c0024",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixos-26.05",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "pi": {
        "inputs": {
          "nixpkgs": "nixpkgs_3",
          "nixpkgs-darwin-x64": "nixpkgs-darwin-x64"
        },
        "locked": {
          "lastModified": 1794433466,
          "narHash": "sha256-sFr1lLsswQcmC8h19U+1WbxuzGFqV4t2jPA0ZJy9lG4=",
          "owner": "earendil-works",
          "repo": "pi",
          "rev": "a22b888a58fe55b668cc45b80749ec88d4eb4ddc",
          "type": "github"
        },
        "original": {
          "owner": "earendil-works",
          "repo": "pi",
          "rev": "a22b888a58fe55b668cc45b80749ec88d4eb4ddc",
          "type": "github"
        }
      },
      "root": {
        "inputs": {
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "nixpkgs"
          ],
          "vpsfree-dev-workspace": "vpsfree-dev-workspace"
        }
      },
      "ruby-lxc": {
        "flake": false,
        "locked": {
          "lastModified": 1780499941,
          "narHash": "sha256-guAdOSP9MyCL3BQ1LGXAhcCoXgEU1fUE69d2ATMqUGE=",
          "owner": "vpsfreecz",
          "repo": "ruby-lxc",
          "rev": "004bf35eb90d41ba60b347b5b1e73d868a4f95d9",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "ref": "2026-06-03-nixos-26-05-port",
          "repo": "ruby-lxc",
          "type": "github"
        }
      },
      "ruby-lxc_2": {
        "flake": false,
        "locked": {
          "lastModified": 1780499941,
          "narHash": "sha256-guAdOSP9MyCL3BQ1LGXAhcCoXgEU1fUE69d2ATMqUGE=",
          "owner": "vpsfreecz",
          "repo": "ruby-lxc",
          "rev": "004bf35eb90d41ba60b347b5b1e73d868a4f95d9",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "ref": "2026-06-03-nixos-26-05-port",
          "repo": "ruby-lxc",
          "type": "github"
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
      "toolsNixpkgs": {
        "locked": {
          "lastModified": 1783522502,
          "narHash": "sha256-iffAls3iaNTyJC2faYcUXSI+Gp02cDjYl+MygxKl2GI=",
          "owner": "NixOS",
          "repo": "nixpkgs",
          "rev": "0bb7ec54c8483066ec9d7720e780a5caa71f8612",
          "type": "github"
        },
        "original": {
          "owner": "NixOS",
          "ref": "nixos-unstable",
          "repo": "nixpkgs",
          "type": "github"
        }
      },
      "treefmt-nix": {
        "inputs": {
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "dev-workspace",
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
      },
      "vpsadmin": {
        "inputs": {
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "kb-runtime",
            "vpsadmin",
            "vpsadminos",
            "nixpkgs"
          ],
          "vpsadminos": "vpsadminos"
        },
        "locked": {
          "lastModified": 1791728853,
          "narHash": "sha256-3YDInHVVj5ke4aL8fjCYsNOK6S/r5W3LidG96V2/81g=",
          "owner": "vpsfreecz",
          "repo": "vpsadmin",
          "rev": "939159f27b5d627930281d5fac0c0aa9ba53bfc7",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "repo": "vpsadmin",
          "rev": "939159f27b5d627930281d5fac0c0aa9ba53bfc7",
          "type": "github"
        }
      },
      "vpsadminos": {
        "inputs": {
          "impermanence": "impermanence_2",
          "netlinkrb": "netlinkrb_2",
          "nixpkgs": "nixpkgs_7",
          "nixpkgsUnstable": "nixpkgsUnstable_2",
          "ruby-lxc": "ruby-lxc_2"
        },
        "locked": {
          "lastModified": 1788379445,
          "narHash": "sha256-mDLxNpbfUmo2FRXW5MJWJ8WqKLINUru6nVHB7zN4bVo=",
          "owner": "vpsfreecz",
          "repo": "vpsadminos",
          "rev": "6bdf458fd9105379860234ff33d352e55844f08f",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "repo": "vpsadminos",
          "rev": "6bdf458fd9105379860234ff33d352e55844f08f",
          "type": "github"
        }
      },
      "vpsfStatus": {
        "inputs": {
          "nixpkgs": [
            "vpsfree-dev-workspace",
            "kb-runtime",
            "nixpkgs"
          ],
          "vpsadmin": [
            "vpsfree-dev-workspace",
            "kb-runtime",
            "vpsadmin"
          ],
          "vpsadminos": [
            "vpsfree-dev-workspace",
            "kb-runtime",
            "vpsadminos"
          ]
        },
        "locked": {
          "lastModified": 1783669700,
          "narHash": "sha256-fiaFXRCldKuaiEFNO+TSvzrgYOCW8xOsEjDRND97Pss=",
          "owner": "vpsfreecz",
          "repo": "vpsf-status",
          "rev": "29853c364e2fa072152d2de4f17e57f1e802b9f3",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "ref": "master",
          "repo": "vpsf-status",
          "type": "github"
        }
      },
      "vpsfree-dev-workspace": {
        "inputs": {
          "dev-workspace": "dev-workspace",
          "devcluster-vpsadmin": "devcluster-vpsadmin",
          "devcluster-vpsadminWebui": "devcluster-vpsadminWebui",
          "devcluster-vpsadminos": "devcluster-vpsadminos",
          "devcluster-vpsf-status": "devcluster-vpsf-status",
          "kb-runtime": "kb-runtime",
          "nixpkgs": "nixpkgs_8"
        },
        "locked": {
          "lastModified": 1795727092,
          "narHash": "sha256-UIx+27RBpsrPky38nNG0GKTGvppCGqvkks8kauD9i5E=",
          "owner": "vpsfreecz",
          "repo": "dev-workspace",
          "rev": "39470c642bace7a09d25194aea30100575c5efe2",
          "type": "github"
        },
        "original": {
          "owner": "vpsfreecz",
          "repo": "dev-workspace",
          "rev": "39470c642bace7a09d25194aea30100575c5efe2",
          "type": "github"
        }
      }
    },
    "root": "root",
    "version": 7
  }
}
```

## CI result

Run 46051140343, attempt 1, on exact final head
`e5b83540e8de9f9f787308675fb212e497afc233` completed successfully. Both Essential
application contracts and Session creation smoke passed. The runtime observer
delivered its durable terminal success to this lead. Extended workflow-dispatch
jobs were skipped; full Ruby verification is running separately locally.

## Full Ruby and final readiness

Full Ruby aggregate passed on the final head. Coverage validator confirmed all
10 groups and 14 shards, including 1,216 dev-session tests across four shards.
The final shard took 700.44 seconds; its result was 318 runs, 6,020 assertions,
zero failures/errors and six expected skips. The aggregate validates complete
unique coverage; raw logs retain individual shard results and configured skips.

Derivation: `/nix/store/ng9b2zg53wfm6b8m9vvrncw9m5hgfvbx-dev-workspace-ruby-verification.drv`.
Output: `/nix/store/3xrknvkmfrlakynprn53z7z0ka44byh7-dev-workspace-ruby-verification`.
The earlier watcher escalation reflected a quiet redirected command; it retained
that same tool session and later delivered terminal passed/exit 0. No rerun.

Final worktree is clean. Full series remains one coherent reviewed commit, with
no migrations or repeated pin/update streams. Remote feature head matches
`e5b83540e8de9f9f787308675fb212e497afc233`; remote master remains the reviewed base
`066691a37851742bbc47179c32b0077b0b0a016f`. No merge or live deployment occurred.
All planned checks are complete. Integration requires explicit approval for
`aither64/dev-workspace` target `master`. Session remains open.
