# React registry consumption: affected review and integration handoff

Owner: implementer3. Package accepted and integrated by lead after reviewer0's
affected four-lane review: no Blocking or Important findings. Lead directly closed
the sole advisory R-I1 after its exact sentence correction and affected checks.
Root's original31669 exited0; authoritative own-feature/main equal finalecc8,
local target clean, claim5baecdd9 released/status verified and all effects settled.
[Root feature publication](../.merge-lead/react-final-feature-publication.json)
and [root integration](../.merge-lead/react-integration.json) retain the drivers.
D records this supplied outcome without new queries/rechecks. Capacity returned;
concrete React/provenance/failure ownership retained. Root owns PR updates and CI.

## Source and complete history

Worktree: `/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-snapshot-removal-plan/vpsadmin-webui`,
branch `dev/dataset-snapshot-removal`.

- Base: `ae58f7f3119c3223d1b9eafde3e243071a67a048`.
- Final head: `ecc8a589fe18f5e47de3aa99ecd04ed5ccf9a059`.
- Final tree: `75fd239a13404fc8cb4fe8c38758471954b357a1`.
- Reviewed/build head: `1d93e9d5d399218c850d8110c1e91cd3bbd222e4`.
- Reviewed/build tree: `38f6db3faac0dfbe4a477f5c56a70645809c602b`.
- SDK commit: `7c650734dd103b9f4902237732602ab660e4e5b7`.
- Owning feature commit: `ecc8a589fe18f5e47de3aa99ecd04ed5ccf9a059`.

The complete series has two commits: one published SDK input and one feature.
There are no migrations, obsolete fixups or repeated SDK streams. The development
archive, development provenance and Nix package-source override are removed.
[Complete final file inventory](final-files-successor.txt),
[nine-path delta from deployed890](registry-delta.txt),
[reviewed source/consolidation receipt](final-source.json) and
[final narrow-successor receipt](ri1-successor.json) retain the exact scope.
`src/`, `e2e/`, `bff/` and `flake.lock` are byte-equal to reviewed/deployed890;
`packages/frontend.nix` is byte-equal to baseae58. The tested pre-consolidation
tree equals reviewed/build1d93. Finalecc8 differs only by the approved sentence
in HAVEAPI_CLIENT.md; every other tracked byte equals1d93. No new fixup commit
was added. Reviewed1d93 is preserved as
`retained/snapshot-removal-registry-reviewed-1d93e9d5`. The retained deployed890
ref and all earlier source refs, archives, fixtures, caches and roots remain.

[Canonical original review](../review-T-integration-react-registry.md) is9316
UTF-8 bytes, SHA-256
`3e0f4105da88ecbd04de923f6cd9711ccf53a8a5d81a3774cd83527464664492`,
obtained directly from reviewer0 and preserved verbatim. The
[sentence-only diff](ri1-diff.patch) preserves all surrounding historical,
optional-development, activation and API conditions.

## Published input and equivalence

The manifest selects exact `vpsadmin-typescript-client@0.8.0`; its npm-generated
lock resolves
`https://registry.npmjs.org/vpsadmin-typescript-client/-/vpsadmin-typescript-client-0.8.0.tgz`
with integrity
`sha512-XZ2z5soAwolqnPc7OHVxVe/5svXbjE8FtdKPf3Nf7Auih562mLl1BTC1FfkOQRrZhihZ5NUsOKJrcpv1hrUbhw==`.
The downloaded archive SHA-256 is
`a674189913ec78b3e638be54b2c86269bee6d3de09b3813519b304f220d6e533`,
byte-equal to the immutable artifact from tagged source957b5992/v0.8.0,
workflow48750638853/attempt1. Registry metadata omits gitHead; tagged-artifact
identity supplies source binding. The registry-before-merge prerequisite is met.

[Intake](registry-intake.json), [installed-input proof](installed-registry-input.json)
and [deployed-SDK comparison](deployed-sdk-comparison.json) establish all1396
regular members and installed bytes. All1388 dist runtime/declaration members
equal development7313; only package identity and generator-lock metadata contents
differ. API dcdc325d, schema b393e7da, generator3e16fdb/source0.32.2 and runtime
peer haveapi-client0.32.0 remain literal. No regeneration or HaveAPI release occurred.
Only the root selector and SDK lock record changed. All154 retained cache files
were unchanged after install and build.

Original metadata404 and the initial stale installed generator-metadata refusal
are retained. The single released later metadataGET returned200; normal exact
npm installation then restored complete archive-member equality before tests.
No upload, repack or automatic retry was used.

## Verification

Commands used pinned Node24.21.0 and normal repository configuration/hooks.
All original handles are terminal and joined.

| Original native | Command | Result |
| --- | --- | --- |
| 28207 | `npm test -- --maxWorkers=2 src/lib/api/datasets.test.ts src/lib/api/datasetSnapshotRemovalManifest.test.ts src/pages/app/datasets/DatasetSnapshotRemoval.test.tsx src/pages/app/datasets/DatasetPlansPage.test.tsx` | 138/138,19.254s; [receipt](focused.json), [log](focused.log) |
| 59129 | `npm run typecheck` | exit0,64.113s; [receipt](types.json), [log](types.log) |
| 81639 | `npm run typecheck:e2e:core` | exit0;291 checked/86 deferred |
| 34139 | `npm run audit:design-docs` | exit0;434 documents/76 requirements;270 routes/80 modules |
| 3472 | `npm run lint` | exit0;Tailwind/patterns/scoped47 |
| 84258 | `npm run format:check` | exit0;84 reviewed files |
| 37012 | `npm run build` | exit0,27.943s; [receipt](build.json), [log](build.log), [metadata proof](build-proof.json) |
| 93601 | `npm run audit:design-docs` after R-I1 | exit0;434 documents/76 requirements;270 routes/80 modules; [log](ri1-docs.log) |
| 24258 | `npm run format:check` after R-I1 | exit0;84 reviewed files; [log](ri1-format.log) |

Git whitespace checks passed. The ordinary frontend production build used clean
exact1d93 and emitted schema1 build-info commit1d93/dirtyfalse/sourcegit,
SHA-256 `2d413f09f6b89fdde851551e9953462de29c05ca2145e80d8fb8330013f7eb69`.
Existing large-chunk warnings remain. This is not a Nix pair build or deployment.
The earlier focused checks ran on registry-conversion inputs whose complete tree
was preserved by consolidation. No source changes occurred during the build.
The doc-only successor received only affected docs/format verification; build
and product-test attribution remains1d93/conversion inputs. No build was repeated
solely to replace its commit metadata.

## Documentation and integration target

| Topic / reader | Owning document | Current evidence |
| --- | --- | --- |
| SDK contract / frontend contributors | `docs/design/HAVEAPI_CLIENT.md` | Published input, typed rows/global metadata and receipt preservation; lead writing pass complete; R-I1 corrected exactly |
| Package inputs / package maintainers | `docs/design/PACKAGING.md` | Normal importer restored, registry integrity/source binding; lead writing pass complete |
| Feature history / maintainers | `docs/work-log/2026-12-09-snapshot-removal-list.md` | Registry adoption and literal source/runtime limits; lead writing pass complete |

No UI or EN/CS prose changed in this conversion. Existing feature documentation,
requirements and evidence inventory are in the full file list and prior review.

[Original clean-target receipt](merge-target.json) and
[final target/argv receipt](ri1-successor.json) identify
`/home/aither/workspace/ai/vpsfree.cz/worktrees/2026-11-26-snapshot-removal-plan/vpsadmin-webui-registry-merge-target`,
branch `dev/snapshot-removal-registry-merge-target`, prepared clean atae58/can
fast-forward toecc8 before root's subsequent integration. No declared hook
framework or installed non-sample hooks; no bypass.
The final receipt provides normal merge/push argv for lead's fresh guarded claim
window. The registered comparison is updated toae58..ecc8.
No D repository claim, push, merge, PR change, CI query or runtime action occurred.

## Scope and retained limits

Unchanged UI behavior reuses accepted890 review,138 checks, finite12/12 with16
inspected originals, real-v3 native40241 with9 inspected originals and four890 CI
successes. These remain evidence for890/7313, not current-head CI or a new
deployment. The original PR-broad attempt1 APT failure and successful attempt2,
API-root canceled read with unknown method/start/cause, inherited development
audit findings, and deployed NON-RELEASE/unknown metadata remain explicit.
No real Remove/Disable, preferences/revoke or fixture writes occurred in this
package. Services, five guests, data, sessions, old roots and all caches stay open.
No active D command/browser/builder/fixture writer or uncertain effects remain.

Session: <https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-11-26-snapshot-removal-plan/>
