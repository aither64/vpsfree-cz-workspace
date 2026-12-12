# Final affected review: trusted manifest receipt referent

Committed clean head `f11172130d246f47b88d2cdc013e729a8547a10d`, base `cc40679d267165aecfa569128438bb55fe910268`; prior reviewed head `1d088845df8276514d5d2e37c8262dc68090e30a`.
All161 frozen v20 source hashes match after active Overcommit hooks. Index/worktree
are clean. The intended bounded correction is complete and quick checks pass.

Review general, architecture/repetition, scope/proportionality and risk/compatibility
lanes directly under mandatory-change-review. Overall risk is high: this untimed
host fixture gate controls provenance and permission to accept measurements.
Retain independent reviewer0 Sol/xhigh/read_only, without overrides/nested agents.
Read applicable guidance, all four lane references and accepted design.md section
“Manifest receipt symlink correction”.

The first corrected-image run failed only at final receipt hashing. The fixed
/etc/confctl-fixture-packages.json is intentionally image-owned symlink to a
regular store file; earlier JSON reads succeeded. All four runtime/source identities
match expected, and both traced status outputs and nine external argv agree, but
no receipt/samples/result were produced. [Failure receipt](evidence/real-n1-receipt-failure-v19b.json).

The sole application call-site change resolves this trusted argument with
File.realpath before the unchanged strict file_hash helper. Generic input lstat,
source/working topology, ownerExecutable, projection/flags, image assembly,
canonical source/config bytes, clients/seed/launcher/protocol/normalizers/41 refs
remain unchanged. README explains the referent versus original input paths.
Three actual extracted shell-segment tests model readonly manifest symlink success
with exact byte digest before sentinel; immutable-input symlink refusal before
setup effects; late working-input symlink refusal before receipt/sentinel.
All19 original test-method bodies remain byte-identical. The compat-real stub
checks a fresh receipt with exact manifest digest before sentinel.

Full22-method owning unit/stub suite passed:139.124s unittest,139.347s captured
operation. No real Nix/SSH/container executes in it. Bash syntax, exact extracted
Ruby comparator syntax and whitespace checks passed; all161 post-test/post-hook
hashes pass. [Implementation and quick evidence](evidence/manifest-receipt-implementation-v20.json)
links full raw streams/status, freeze/diff/provenance and retained identity proofs.
InventorySHA e5f0ea749a4de7c1fcf9439dc4b8fca69d100b334e1595e11c72d180b1adf0e7.
A default Nix shell attempt failed closed on missing cache prerequisites; the
exact declared cached Ruby3.4.9/nixfmt/git and existing ABI/lock-compatible gems
ran the actual active hooks without bootstrap or bypass. This is not shell
activation or complete closure proof; separate shell timing remains blocked.

Complete chronological branch series:

```text
a57a9bd37827842e21c3e34693449d6eb57b8557 docs: catalogue confctl compatibility contracts
c2cc543a153fb524c2961a0df9f14acee0c5e2e1 tests: characterize installed confctl executables
25ddde9bbd238f2cbcf355b677dfe7725664a160 experiments: add a bounded Go confctl prototype
f11172130d246f47b88d2cdc013e729a8547a10d Add isolated real-tool measurement fixtures
```

[Complete final diff](evidence/manifest-receipt-full-final-v20.patch).
[Three-file affected delta](evidence/manifest-receipt-affected-v20.patch).
First three logical commits are exact unchanged reviewed commits. The new fix
is folded into the fourth owning fixture/launcher commit. No obsolete iterations,
transitional dual paths or repeated dependency-pin stream remain. No migrations;
no release/production deployment/adopted external schema or SDK predecessor.
User authorized unused temporary build storage cleanup; all three obsolete store
bulk directories removed with diagnostics preserved, no source/Nix/other-session
or lifecycle deletion. [Cleanup receipt](evidence/temporary-storage-cleanup-2026-10-10.json).
No new image is built or imported yet.

Owning component is tests/compat/real-local; image entry is the only application
consumer of its fixed manifest, compat-real receives gated work copies; focused
unit tests invoke its actual comparator/setup segment. No new public consumer,
configuration pin or production Ruby/default/dependency change. Unreleased
schema1 fields remain identical. The previous fetched-input review and F-I1
owner-executable closure remain applicable to unchanged code; review this new
trusted manifest boundary rather than gratuitously rerunning those lanes.
Explicitly inspect whole-branch history/final diff/migration lineage for final
readiness; earlier reports are retained, not a substitute for this conclusion.

Non-goals: arbitrary manifest/input symlink support, assembly topology change,
context stripping/custom serializer, source or seed overrides, extra framework,
cleanup/privilege/network/capacity change, all29 runtime/deploy/full generation
parity, default adoption, Rust comparison, shell activation or fleet/WAN claims.
New entry bytes require new rootfs/image/archive IDs. Existing producer bytes
must remain db989eea1a9e84c4783c81afeb07c9740a418017c3838c552118462925de6453.

After review: exact bounded derivation plan/build and archive/client/entry checks,
fresh capacity-approved tuple/import, actual isolation/cache/SSH and automatic
all-four final receipt before any sample acceptance. Earlier image/source or
partial runtime passes do not certify the new image. Session remains active.

No runtime/tests/builds/cleanup/source/tracking/commit edits by reviewer. Return
full independent findings with severity/lines and explicit history/migration
conclusions; lead records report and owns disposition.
