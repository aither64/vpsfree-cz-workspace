# Review snapshots in one logical list

Requirement: REQ-048. The administrator removal preview now shows one logical
snapshot table across the selected datasets. Each row shows the full dataset name,
formatted snapshot creation time and label. Mouseover tooltips show dataset and
snapshot IDs. Raw snapshot names
and a duplicate creation-time column are omitted. The same table
remains available on mobile through ordinary horizontal overflow. A short scope
summary retains empty selected dataset names and reports snapshots to remove
and backup-plan assignment effects, without a dataset deletion total.
This replaces the previous public storage-topology inventory without reducing
the backend's deletion scope or safeguards.

## Boundary and interaction

The API's Custom payload is now version 2. The React boundary accepts only the
specified public fields and validates primitive types, unique identities,
dataset references, stable order, complete counts and requested root/options.
It neither deduplicates returned rows nor reconstructs private deletion authority.
The server's opaque digest binds both the public list and private inventory;
hidden-only drift must still invalidate review. Version 1 fails closed and needs
a page refresh and fresh preview after the coordinated API/UI update.

The existing administrator and full-capability gates, recursion-off and
plan-removal-on defaults, initially unchecked acknowledgement, Continue and
separate final ConfirmDialog remain. Final submission sends the same reviewed
options/digest once through the generated client. Option/context/stale resets,
normal task tracking, durable locks and uncertainty handling remain unchanged.
Change options clears the preview and both stages while preserving options.
Back to review, Escape and backdrop dismissal preserve the preview and clear
acknowledgement. Review actions share one group; the final footer groups Change
options, Back to review and removal. Pending submission blocks all exits.
Navigation does not submit. Live datasets and files are preserved. Removing selected
dataset plan assignments does not delete shared plan definitions; retaining
assignments may recreate snapshots/backups and make the next backup take longer.

The English and Czech catalogs remove obsolete topology labels and use concise
list/confirmation wording. Locked terminology source:
`a65a4dfeb92a59df4a80a737a20bcbf8558793ff`. The lead completed the English and
Czech writing pass, preserving the snapshot list, plan effects and failure warnings.

## Verification and release limits

The repository quick gate and 126 focused parser/component/generated-client and
plans-page tests pass for v2. Generated inventory has no diff. The API owner
supplied an actual passing Rack endpoint serialization for the fixture; its final
clean-source association is pending. Synthetic fixtures prove presentation and
validation, not storage deletion.
Earlier v1 browser, package and real review receipts retain their original scope.
New browser/package/runtime verification awaits completed-source independent
review and execution release. No new runtime or source package is selected here.

Generated methods and scalar/Custom declarations are unchanged by this public
projection. The existing genuine development SDK archive remains selected
pending C's exact declaration-impact conclusion. A compatible published registry
SDK remains required before merge. No registry release, default integration or
production deployment is authorized. No database or persisted-format migration
is introduced; old preview digests cannot be reused with v2.
