# Independent integration lineage review

**Accepted: patch-equivalent lineage for both exact replacements below.** No
blocking findings. This is a narrow general/risk follow-up to the accepted
`review-followup-report.md`, performed by the same independent reviewer,
`/root/final_review` (`gpt-6-astra`, `xhigh`). Original reports remain intact.
No application source, refs, operations or deployment were changed.

| Repository | Reviewed/deployed range | Accepted replacement range |
| --- | --- | --- |
| workspace | `a243ff2bfbabdb8bf23cc010adf2b692e77ba644..2b60e845de29aef76f3b31690f00e74bc0b2f614` | `e19341c96930be18938c2eff53ad5bad8aca7c0a..1f0c5cfae3e299bacb7a0fcfd98b26df08556c05` |
| vpsfree-cz-configuration | `a4847bd6bbf2a62c107cff30b47452a60548a33e..cf1271132140ca69776c6b24efce7891a531c736` | `b30f805e71b83bc88fd6a03382cbaa52211f55b2..b66948a067ebcb585f6b25be300aad151e4fcbcc` |

Runtime remains the exact reviewed/deployed range
`9e66eb84c204cd83fcd2a891a0d052c1e32a77de..c1c620f91a04a70d599d208953b412a466981999`.
Its feature worktree is clean at that unchanged head.

## Independent evidence

Both old and replacement series contain exactly one logical commit. Their
ordered stable patch-ID lists are identical:

- Workspace: `[24159d357d353140fd187a5f041a70aa9215adeb]`.
- Configuration: `[cf7f5ee95332894203179283db300adddecc5c78]`.

`git range-diff` reports exact equality for configuration. Workspace differs
only in the generated commit message; its patch is identical. Each replacement
commit's sole parent is its stated new base. Both candidate worktrees are clean;
both complete final diffs pass `git diff --check`.

Workspace changes only `flake.nix` and `flake.lock`; both final files equal
their reviewed/deployed versions. All incoming old-head-to-new-head differences
are coordination paths under `work/` or `notes/`. Configuration changes only
the `devWorkspace` lock node. Independently reconstructing each new lock as its
new base lock with the original reviewed runtime node produces the complete
candidate lock exactly, including root metadata and all other nodes.

Both candidates select runtime
`c1c620f91a04a70d599d208953b412a466981999`, NAR hash
`sha256-AG9C/vCmBRdkr5PB5WhctfjFofq5i4DKTB51UPX8L3U=`.

Configuration preserves the unrelated changes already present in its new base:

- `e8f70896bb88644088dc2665379d88097219f7c3` updates the
  `nixpkgsUnstable_2` node to `fe13242281a67641c0102cdb1087f0ebe586c7df`.
- `b30f805e71b83bc88fd6a03382cbaa52211f55b2` updates both
  `vpsadminosStaging` and `vpsadminosOsStaging` to
  `d531fc90888e3eabf17889b0dff94c648866cea4`.

Those three nodes equal the new base and account for every difference between
the old and new configuration lock graphs. They are not part of this feature's
replacement patch. This explains why comparison against the whole historical
lock graph can reject the refresh despite exact feature-patch equivalence.
This review does not alter or bypass that verifier or the coordinator.

## History, migration and deployment conclusion

No obsolete feature history, redundant follow-up or repeated feature-pin stream
remains. Each consumer has one final update selecting the same runtime. The
independent upstream updates remain in supported master history and are not
superseded feature-pin commits. **No migrations** in the original feature ranges
or either replacement range; see `lineage-migration-review.md`.

The accepted replacement leaves the deployed runtime's file-access behavior,
contracts and persisted-state compatibility unchanged. It introduces no new
rollback requirement or coordinated fleet update. Historical deployed revisions
must remain bound to their original execution evidence; acceptance of this
lineage does not claim a deployment of the refreshed heads.

## Verification limits

I read `verification-result.json`, `live-acceptance-result.json` and both linked
acceptance results, and verified all four recorded local build/check log hashes
and both acceptance-result hashes. The evidence records successful runtime
package/flake checks and CI at unchanged `c1c620f9`, workspace checks/package at
`2b60e845`, and successful live original-design-link, visible-file, ignored-file,
browser/line-anchor and authenticated TLS checks. These remain valid evidence
for their exact tested inputs and deployed identities.

Patch equivalence is not derivation equivalence. The refreshed configuration's
Git revision and upstream inputs can change machine derivations. This review
does not certify the unrelated upstream inputs, assert that the refreshed
machine was built/deployed, or transfer old build results to new derivations.
Workspace source identity also changed through coordination records even though
its runtime selection and package inputs are preserved. Any verification reuse
requiring exact derivation/input identity must use the coordinator's supported
proofs; this report certifies replacement patch lineage only. No new full tests
were run for this mechanical review.

The configuration acceptance binds the exact scratch candidate
`b66948a067ebcb585f6b25be300aad151e4fcbcc`; the parent must adopt that exact commit
and retain ordinary coordinator checks. This report performs no merge or
reservation release and does not establish their completion.
