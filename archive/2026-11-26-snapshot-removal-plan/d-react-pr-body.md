Adds **Remove snapshots and backups** to the dataset Plans page for administrators (REQ-048). The server supplies the complete inventory of source and backup snapshot locations, historical and empty trees/branches, and plan effects. The administrator must acknowledge the inventory and choose Continue, then confirm separately in the final danger dialog. Removal submits the same reviewed options and digest once. Stale history clears both confirmations; uncertain acceptance uses the existing task locks and reconciliation.

Recursion defaults off and removing selected backup-plan memberships defaults on. The backend operation supports active datasets with one current source and one owner; recursive scope follows the logical dataset hierarchy. It preserves live source filesystems, dataset/copy shells and existing download files. Actual ZFS preservation and failure behavior remain a separate backend verification gate.

### Draft dependency blocker

This PR requires a published **`vpsadmin-typescript-client`** release containing `dataset.preview_snapshot_removal`, `dataset.remove_snapshots` and their generated input/output declarations. Under the current release policy, the next version would be `0.8.0`; publication is a separate decision. Published registry `0.7.0` lacks those operations.

Development currently selects a retained local archive, labelled `0.7.0` but different from registry `0.7.0`, with its npm lock integrity and Nix importer override. Exact client source is `18d58b97e48a87c7b9248e1efaddbf30dc1a6dbd`, API export source `10df8f0230507d63551ec727605c61dca3c7985c`, archive SHA-256 `f19547ab137b37f7ed765763644686616e3c1e2618be100493b1aa2426b83002`. Before merge, replace this input with the authorized published registry artifact, remove the temporary archive/override, and consolidate that dependency stream. Compatible backend activation and capability checks remain separate requirements.

### Review and local validation

Final head: `189ce85e5836df5ecc3d098e6202fdbb943fdd96`, based on `ed4e67a9db36758a7b3549141a0e348a4acf03be`. Independent source/history review is complete, and its narrow fixes are resolved. The desktop totals-layout correction was accepted after focused checks and visual inspection. No migrations or deployed/released branch state are introduced.

- Full `ci:quick`, 114 focused tests and production dependency audit (0 vulnerabilities) passed before the layout-only correction.
- Full unit suite: 381 files / 2,680 tests; production build passed at the reviewed feature head. The narrow correction passed 40 component tests, app/E2E typechecks and relevant style/overlay checks.
- Synthetic browser fixtures: 12/12 passed; the four affected EN/CS desktop/Pixel 5 main flows passed again at the final head with a rendered-label containment assertion and new captures.
- Final-head Nix frontend, BFF, provenance, cleaned-source and installed-content checks all passed. Both build-info records name the final full head with `dirty:false`.

[Exact evidence, input/output graph, review lineage and remaining gates](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/files/2026-11-26-snapshot-removal-plan?artifact=d-react-evidence.md). Backend real-storage, legacy PHP browser and external KB impact verification remain open gates. The current storage attempt exposed a fixture-setup gap; no deletion or preservation result is claimed. These React fixtures do not certify those gates. Nothing is integrated or deployed by this PR.

### Implemented UI screenshots

Synthetic HaveAPI fixtures, final head `189ce85e`; these are captures of the implemented UI, not production data.

| Locale / viewport | Inventory review | Separate final confirmation |
| --- | --- | --- |
| English desktop | [Review](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/files/2026-11-26-snapshot-removal-plan?artifact=d-react-screenshots-189ce85e%2Fsnapshot-removal-review-en-chromium.png) | [Confirm](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/files/2026-11-26-snapshot-removal-plan?artifact=d-react-screenshots-189ce85e%2Fsnapshot-removal-final-en-chromium.png) |
| Czech desktop | [Review](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/files/2026-11-26-snapshot-removal-plan?artifact=d-react-screenshots-189ce85e%2Fsnapshot-removal-review-cs-chromium.png) | [Confirm](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/files/2026-11-26-snapshot-removal-plan?artifact=d-react-screenshots-189ce85e%2Fsnapshot-removal-final-cs-chromium.png) |
| English Pixel 5 | [Review](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/files/2026-11-26-snapshot-removal-plan?artifact=d-react-screenshots-189ce85e%2Fsnapshot-removal-review-en-mobile-chrome.png) | [Confirm](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/files/2026-11-26-snapshot-removal-plan?artifact=d-react-screenshots-189ce85e%2Fsnapshot-removal-final-en-mobile-chrome.png) |
| Czech Pixel 5 | [Review](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/files/2026-11-26-snapshot-removal-plan?artifact=d-react-screenshots-189ce85e%2Fsnapshot-removal-review-cs-mobile-chrome.png) | [Confirm](https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/files/2026-11-26-snapshot-removal-plan?artifact=d-react-screenshots-189ce85e%2Fsnapshot-removal-final-cs-mobile-chrome.png) |
