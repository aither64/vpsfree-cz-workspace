# Deployment build watcher result

Result: both exact rollout candidate builds completed; profile build passed, system configuration build failed.

| Candidate | Revision | Command | Exit | Elapsed | Log |
| --- | --- | --- | ---: | ---: | --- |
| Workspace profile | `0d16eba3513bb84b35b3dfb1cc5172da4b00b9a0` | `nix build .#default --out-link /home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/deploy-profile-result --print-build-logs` | 0 | 392 s | `deploy-profile-build.log` |
| System configuration | `7f8d4ec297606b408ad5e1ad51aeff79109ac67a` | `bash -c 'source /home/aither/workspace/ai/vpsfree.cz/work/2026-10-18-provider-switch-redesign/deploy-config-env.sh && confctl build cz.vpsfree/machines/aitherdev'` | 1 | 13 s | `deploy-system-build.log` |

Exact exit statuses are also in `deploy-profile-build.exit` and `deploy-system-build.exit`. No operation remains running. No activation or retry was performed.
