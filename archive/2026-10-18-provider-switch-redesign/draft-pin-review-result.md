# Final draft-correction pin review

No Blocking, Important or Advisory findings in the two final mechanical histories and composed locks. No material deployment compatibility issue was found in this pin refresh.

Continuing independent reviewer assignment `01a14fa1-fc33-7fb2-97bd-93f01a2946bc` under the retained Astra/xhigh/read-only instructions. Applied mandatory-change-review and its general lane. Inspected complete committed ranges, final diffs, actual JSON lock graphs, repository guidance, prior review and retained refs. Application lanes were not repeated. No tests, builds, agents, operations or source/session mutations were performed; this report is the only write.

| Repository | Base | Final head | Complete range |
| --- | --- | --- | --- |
| workspace | `4dd9bb9de0bc8baba6e552db7ce82d0e11ec597e` | `eb32c04604f95b25ad60928b0461e236f56464c7` | One commit; nested runtime URL in `flake.nix` and generated `flake.lock` |
| vpsfree-cz-configuration | `e6685e6076bf2262e3faf5308d11845d0d746c69` | `58465d2e68e46709e7223468b7f96a6326e06a34` | One generated commit; `flake.lock` only |

Both worktrees are clean at the specified heads. Each head's sole parent is its stated base; these are also the bases of previously reviewed `1d63ff5d`/`8f19162f`. Available local feature and origin-tracking refs agree. The configuration message retains the complete ten-commit `70530122..f500440a` runtime changelog, matching the actual runtime history. No substantive site configuration is bundled into either commit.

Independent lock inspection confirms:

- Against their bases, the workspace's 35-node lock changes only `dev-workspace` and `codex-web`; configuration's 64-node lock changes only `devWorkspace` and `codex-web`.
- Against the previously reviewed pins `1d63ff5d`/`8f19162f`, only the respective runtime node changes. The workspace's nested runtime URL advances with it. The shared-client source is identical to the prior composition.
- Both locks select runtime `f500440a4ad79dc360ddc4f5840908ce3cf9bb18`, with identical locked metadata and NAR hash `sha256-7185WsoktWBDzTueE6Kcao0EZLc4hp+Kzki/PqteYlE=`.
- Both select codex-web `c064ce09cfcea8d8af6bf676635a53cd823f772c`, NAR hash `sha256-I2R6IcEmc9sjdPNJq+qUNvksQVyfx5QuNaLvmGgs0nU=`. The runtime's complete `codex-web`, `llm-agents` and `nixpkgs` dependency subgraphs match its own committed lock in both compositions, resolving follows and accounting for node-name differences.
- Node sets, lock versions, root mappings and every input/follows edge are unchanged. The workspace extension remains `767dfd587e346168e1443e65ccdb67ce748f3fe3`. Sibling sources and previously retained unrelated upstream configuration inputs remain unchanged.

**History and consolidation:** each deployment stream contains one final update. No superseded intermediate pin commits or obsolete approaches remain in either range. The runtime retains its one codex-web dependency update, `6261dc0`; the draft correction is one amended owner commit, `f500440`, directly following 8054. The superseded `cac455d` draft implementation is not an extra commit in the final series.

Exact deployed revisions remain at matching local and available origin-tracking refs under the common prefix `2026-10-18-provider-switch-redesign`: `-deployed-fork` retains workspace `1d63ff5d` and configuration `8f19162f`; `-deployed-followup` retains `93bf6ddf`/`8bfd809a`; `-deployed-initial` retains `0d16eba3`/`7f8d4ec2`. This preserves rollout provenance without redundant pin history. No further consolidation is required for these streams.

**Migration conclusion:** no database, native or provider-state migrations are added. Browser draft schema 3 is the recorded direct remediation of the prior Important finding: the parent reports preservation of schema-2 request IDs/body bytes and safe rejection by the actual predecessor, including editable drafts. That step-9 remediation remains with its owner and was not independently rerun here. Existing explicit-fork schema 2, inherited schema 1 and package capability admission remain unchanged. This is supported predecessor compatibility, not a migration through an abandoned branch format. Migration lineage remains sound within the retained substantive assessment and recorded remediation.

The independent content-review exemption applies to these purely mechanical dependency/generated changes; their complete histories and composition were nevertheless independently assessed. Existing application/deployment documentation and the prior substantive reviews remain applicable. No new documentation mechanism or application review is needed for the pin refresh itself.

Verification limits: inspected committed identities and dependency graphs without fetching or recomputing NAR contents or evaluating Nix. The supplied `draft-pin-proof.json` agrees with this inspection. `draft-browser-result.md` records the required real Playwright success on exact runtime f500440 in 13 seconds. The changed-file inventory matches `draft-native-scope.json`, preserving prior native evidence for unchanged native behavior; no native patch or rebuild is introduced. Exact-runtime CI `39162505259` and system/profile preparations remain activation gates, with no outcome claimed here. Preserve the established system-before-profile procedure and held reservation. This review supplies no merge, closure, release or live-provider retry authorization.
