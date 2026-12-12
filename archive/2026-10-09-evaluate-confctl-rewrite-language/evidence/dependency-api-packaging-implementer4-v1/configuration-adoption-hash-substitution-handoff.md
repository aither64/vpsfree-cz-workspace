SOURCE_READY — source frozen for root takeover

Only the two existing fake markers in `extensions/default.nix` were replaced, in order:
- ordinary: `sha256-XxW0dqrereh37pJT2xjVaJxQXaoTaY9egOrzModm2Y0=`
- proxy: `sha256-j5yBAHEx0P6rDSbRiDNSuJa02pp6thb4dQK1oMERY7Q=`

Postimage: mode 100644, 1861 bytes, blob `f64084df7acd487e052b5ead5570809a6c4559fe`, SHA256 `28afe8152eec711dcc4927e0539f67f502e96e45126097e5855fe7989f40fc38`. Reversing exactly those literals restores the frozen fake-marker preimage (not HEAD). The full-index forward/inverse substitution patches and HEAD-relative patches are retained with this prefix.

Nixfmt --check 0/0.037675s; Nix parse 0/0.076324s; working/staged scoped whitespace 0/0.013135s and 0/0.011415s. Each has paired raw stdout/stderr and argv/CWD/declared-environment/native-status/duration receipts.

Physical index remains exact (58788 bytes, SHA256 `c0eed2b009215ea334d84e56d447e21d8d7cbb8b9be01af510de8ded14fb1505`), all 482 index rows exact, staged diff empty. All other 481 tracked working paths and modes match this item's preimage, including both previously prepared manifests and current root-owned README prose. No untracked path was added. No cache cleanup.

Root next: use unchanged `configuration-adoption-dependency-selector.nix` dependency-only attrs `ordinary` and `proxy` for independent actual realization/content checks, then root-owned compilation/focused checks and license disposition before commit readiness. The prior fake mismatches remain intentional discovery evidence. Corrected realizations have not been run by implementer4.

GPL-3.0-only SDK artifact packaging remains with root/architect0's bounded investigation. No license expansion is authorized or performed. No new license claim is inferred from the hash substitution.

Exact packet: `configuration-adoption-hash-substitution-source-ready.json`, SHA256 `95de38babfa2e5545226800e2198741238c0c7ff5edc29fd4635f84da1386c93`. Existing module/adoption failure and acquisition receipts remain intact. No stage/write-tree/hooks/sign/commit/ref/rebase/Nix evaluation/build/runtime/test/network/delegation or lifecycle action. NO MIGRATIONS; no product acceptance/readiness claim. Root retains prose/state/portal ownership.

Session remains open: https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
