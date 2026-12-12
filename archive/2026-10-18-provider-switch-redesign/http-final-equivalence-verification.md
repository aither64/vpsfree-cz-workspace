# Final deployment and equivalence acceptance

The corrected session-creation request parser is deployed and verified. Runtime
`5c799c1783db2904300d2596de23deda96e5d7ef` admits the browser's provider field
through its strict allowlist. The ordinary shipped-JavaScript/real-HTTP regression
reproduced the reported error before the fix and passes for all six provider/team
combinations, including durable acceptance, replay and conflict validation.
Unmocked Playwright form submissions passed with HTTP 202, navigation and durable
snapshots. Exact runtime CI `39165419057` and shared-client CI `39142745669`
succeeded. Independent final application, complete-history and deployed-state
compatibility reviews accepted the deliverable without findings.

Original deployment acceptance is retained in `http-deployment-acceptance.md`.
Original system job `50494179-bc25-4192-8cc8-a7172857e527` and profile job
`af8f7f7d-36af-4dc2-80d7-9a0f37cf3b8a` succeeded. The installed application is
`/nix/store/a5dcgj4hxcf6q87agjnpp20ls9jn004d-dev-workspace-0.2.0`, from reviewed
workspace `905c2fcca7d539074d576b4c00ff6df1e682c0b2`. Running/system profile is
`/nix/store/lg6pjp0kp9lj1l2pg33zw73rmrdnkw9d-nixos-system-aitherdev-26.05.20261015.26f4107`,
from configuration `95a8b88d383c177fc65bf67d51c901a69c0b2847`. Live continuity
checks passed 44/44. Invalid-ID live POST probes prove the provider allowlist is
passed without creating state; successful admission is proven by the real HTTP
and browser regressions. The subscription default and Daybreak remain available.

Workspace master advanced only through another initiative's coordination records.
The installed certification reconstructed the exact reviewed pin patch over that
tracking baseline, yielding final workspace
`bfdb72d78e188a8659bee7fd4f55b5256d2243a2`. The proof and binding certificate are
`http-workspace-tracking-proof.json` and
`http-workspace-tracking-certificate.json`; original independent review and ranges
remain retained. Application pins and code are unchanged. Review reuse is limited
to this certified transformation.

Check reuse was assessed separately. The exact refreshed workspace candidate was
prepared successfully (exit 0), including packaged checks and native protocol /
semantic compatibility verification. Candidate:
`/nix/store/kq91slynglsq95c0ca5rg0pmbahfr4py-dev-workspace-0.2.0`, derivation:
`/nix/store/injavbimcbp03d3rvh10vcnm5sl9wb69-dev-workspace-0.2.0.drv`.
The snapshot `http-equivalent-profile-prepared.json` binds that artifact to final
workspace `bfdb72d7`, runtime `5c799c1`, codex-web `c064ce0` and unchanged extension
`767dfd58`. Logs, exit receipt and utility report are retained under
`http-equivalent-profile-prepare.*` and `http-merge-monitor-result.md`.
This was preparation only; the verified live application remains selected.

Integration run `d3da9ea5-cf87-49f3-82cc-a3d69d60c867` completed. All four exact
merge jobs succeeded: codex-web `c064ce09cfcea8d8af6bf676635a53cd823f772c`, runtime
`5c799c1783db2904300d2596de23deda96e5d7ef`, workspace
`bfdb72d78e188a8659bee7fd4f55b5256d2243a2` and configuration
`95a8b88d383c177fc65bf67d51c901a69c0b2847`. The final inventory remains
`http-current-inventory.json`. The original driver's interrupted return did not
replay any job: supported resumption finalized the same run after its workers
settled. All feature and deployed refs remain retained.

No database migration, native patch/rebuild, provider-state conversion or live
provider retry was performed by this correction. Stock Codex 0.163.0 and its
running daemon remain unchanged. The pre-existing explicit confctl-session
codex-lb override is preserved. Deployment and review work is finished; ordinary
coordinator finish must still independently validate exact integration, lineage
receipts, settled operations and unchanged live identities before release.
