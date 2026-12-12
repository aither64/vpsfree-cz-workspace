# Temporary storage cleanup

User-requested cleanup removed 2,866 top-level rewrite-owned /tmp entries,
representing 47.6 GiB of allocated temporary data. All entries with the exact
session prefix are gone. Filesystem available space increased from45.0GB to
94.1GB during cleanup. Canonical repositories, registered worktrees and refs
were untouched. No verification run remains active.

Three settled8GiB VM disks, obsolete measurements, duplicate source/scratch
copies and caches were removed. Small receipts and the113-file future history
recipe are retained in four verified compressed archives totaling13,709,065B.
Readonly fixture/module directories were made owner-writable solely inside the
selected temporary roots and then removed; no removal error remains.

Old /tmp references in historical reports are now historical locations.
`archive-manifest.json` maps retained small files to
`retained-temporary-evidence.tar.gz`; `history-recipe-relocation.json` plus
`delivery-history-reconstruction-minimal-retention-implementer3-v1.json` map
exact recipe members in `history-reconstruction-recipe.tar.gz`.
`latest-installed-result.tar.gz` keeps full latest runner/guest logs and command
receipts. `remaining-current-receipts.tar.gz` retains the final small root records.
Read tar members directly or extract only needed small files into an owned work
location. Regenerable derivation graphs, binaries, caches and source copies were
discarded. The earlier recursive archive attempts were cancelled before deletion;
their incomplete files were discarded and replaced by compact verified receipts.

The reusable root helper and message drafts moved to retained-tools/ here.
Further work uses one temporary operation root, collects compact results, and
removes settled VM images and caches promptly. Do not recreate thousands of
individual command/evidence temporary entries.
