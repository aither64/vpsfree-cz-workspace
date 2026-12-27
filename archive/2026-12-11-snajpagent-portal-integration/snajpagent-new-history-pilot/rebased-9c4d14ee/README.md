# Refreshed installed New and history pilot

The selected portal input is published `9c4d14eefc2dc109c975f116bf4247c90bd67c0c` on `978489a13a98f7d506e5288627c6f59f786283f9`. The original `c855d799` source, run instructions, lock and hashes remain one directory above. This copy has its own lock, source manifest, preflight artifacts and future GC root names. The guest driver is unchanged. The review corrections apply to this copy's host assertions and same-package Web overlay. [Original coverage matrix](../README.md#verification-matrix) · [Independent review packet](../../snajpagent-new-history-review.md)

| Selected input | Exact resolution |
| --- | --- |
| Portal | `9c4d14eefc2dc109c975f116bf4247c90bd67c0c`, NAR `sha256-YU5B5X7QbmOOdqGcvq+Jr7fH2NUs7/qh+pxU89RnwSc=` |
| codex-web | `31c0fd9aeff8781bb3b5c9c2abd5ee65f14a0ad5`, NAR `sha256-/n00TSuRzs8AwONFSL5fwL1+BByVDPdMKU/UPyMR93U=` |
| Native override | `9a88bb9babba15f2af9715e324c8f60e9f860a41`, NAR `sha256-9v4whNvGk5ilpclaycIRFGINGnYpdurSh1Bad4ol2I0=` |
| Portal and test VM nixpkgs | `a5cc6f2c37bf518436dc8d1c288ccd0c43c2f4c4` |
| Native nixpkgs | `dd3cfcafd3168dacca0c76edcb40f60247041ade` |

Only the portal and codex-web lock nodes differ from the original baseline. The native follow, both nixpkgs nodes, and all other resolved inputs match. The application candidate and vendored Web test are separate derivatives of the same portal source. The root-owned host module and copied host proof use a disposable marked guest with a private runtime root and loopback provider. [Exact lock](src/flake.lock) · [Resolved metadata](preflight/input-graph.json) · [Fixture source hashes](source.sha256)

## Preflight result

Source metadata resolved the exact published input graph. Bash and Nix syntax parsing passed and source hashes matched. KVM is readable and writable. Nix resolved the VM kernel to the retained `/nix/store/q0l4jdiipfm38m9xd5gra3yv3b6mzm03-linux-6.18.49`, and its `bzImage` is locally present. [Kernel observation](preflight/kernel.json)

Application evaluation imports the patched Pi SDK source. Its exact output `/nix/store/xs767f5if7a48a5sclmsrasi2bz3x4qz-pi-sdk-context-source` is already registered locally. With that input available and local/remote builders disabled, the full derivation query reached its 30-second budget and a narrower candidate/Web test query reached its 18-second budget. Neither returned derivation/output paths. The dry-run plan remains pending along with package compilation and the VM result. [Full evaluation stderr](preflight/evaluation.stderr) · [Package-only evaluation stderr](preflight/package-evaluation.stderr)

## Prepared command

After the exact review and lead authorization, one registered watcher runs this argv from the session tracking directory. Each attempt uses separate candidate, Web test and VM roots under the session's `gcroots/` directory.

```text
["bash", "/home/aither/workspace/ai/vpsfree.cz/work/2026-12-11-snajpagent-portal-integration/snajpagent-new-history-pilot/rebased-9c4d14ee/run.sh", "attempt1"]
```

Allow approximately five to ten minutes with a warm cache, excluding a newly required substitution or compilation. The runner checks source hashes, KVM access, exact input graph and the cached Linux kernel before accepting a dry-run plan. Any proposed local kernel build fails the preflight. It retains source, derivations, roots and the test log in attempt-specific paths.

The pilot tests private tracked New and real history GET in two Web processes, one original synthetic model request, and the same owner across cold replay and classical exact-ID CLI attachment. It uses no production credential or redaction input. Managed FD admission, browser presentation, and production rollout remain separate.

## Review corrections

- The helper's stopped reply may omit `main_pid`. The probe accepts an absent field or the exact integer `0`. It independently requires systemd `MainPID=0`, an empty or absent cgroup, the exact invocation, and preserved journal and scratch evidence. Synthetic checks covered both valid replies, ten invalid field values and four nonstopped outcomes. [Host assertion](src/host_probe.py)
- The fresh fixture wraps the real controller's `Start` to account for `systemctl --no-block`. After one call it permits only typed startup lag. It passively inspects the exact request, pins the boot and first known invocation and PID, and waits at most ten seconds for authentication. An absent socket and an exact-owner Unix socket still in the unit's bind-time `0700` mode are the two publication states that allow another passive check. Once the socket reaches `0600`, the real controller authenticates it. Wrong owner, wrong type, other modes and authentication or observation errors terminate the attempt. The continuation, worker and input paths still run once, and the cold process uses the shipped controller. [Web overlay and deterministic checks](src/snajpagent_new_installed_test.go)

Both focused Go checks passed on a disposable archive of the exact selected portal source with only the refreshed Web overlay added. Go 1.26.6 ran with `CGO_ENABLED=0`, cached modules and the selector `^TestInstalledPilot(StartupWait|SocketPublication)$`. It exercised 17 deterministic cases with synthetic observations and socket records. No host start or stop, installed package build, or VM occurred. [Focused Go output](preflight/review-readiness.log)
