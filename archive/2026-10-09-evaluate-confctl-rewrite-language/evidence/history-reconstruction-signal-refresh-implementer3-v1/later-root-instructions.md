# Later root use — preparation only

No canonical reconstruction is selected by this packet. Root first accepts the
review and corrected installed runtime target, then selects a registered isolated
reconstruction and ordinary checks/hooks under the existing procedure.

1. Keep the retained archive immutable. Resolve all historical /tmp references
   through history-recipe-relocation.json and the minimal-retention map.
2. Use archived v1/composition-v4 units 1–16 once, in their existing order,
   starting from cc40679d267165aecfa569128438bb55fe910268. Do not run the old
   scripts that create /tmp checkpoint forests. The archived net patches, census
   and immutable Git are sufficient. No checkpoint/source exports are retained.
3. Replace old unit17 with this packet's unit17/unit.patch, then replace every
   older unit18 candidate with this packet's unit18/unit.patch. Do not append the
   signal commit or stack old17/18 plus correction streams. Neither whole fixture
   sibling history nor private dependency imports belong in this replay.
4. The finite command shape, only after separate execution selection, remains:

       git -C "$RECONSTRUCTION" apply --index --check "$SIGNAL_REFRESH/unit17/unit.patch"
       git -C "$RECONSTRUCTION" apply --index "$SIGNAL_REFRESH/unit17/unit.patch"
       # Selected owning checkpoint checks and ordinary active hooks.
       git -C "$RECONSTRUCTION" commit -F "$UNIT17_MESSAGE"
       git -C "$RECONSTRUCTION" apply --index --check "$SIGNAL_REFRESH/unit18/unit.patch"
       git -C "$RECONSTRUCTION" apply --index "$SIGNAL_REFRESH/unit18/unit.patch"
       # Selected owning checkpoint checks and ordinary active hooks.
       git -C "$RECONSTRUCTION" commit -F "$UNIT18_MESSAGE"

   These commands were NOT executed by implementer3. Use the existing quick
   matrix (archive v2/checkpoint-quick-matrix.json) as proposed checkpoint
   selections, with source metadata overridden by target-binding.json. This
   preparation ran no suggested Go/Nix/check/build/runtime command.
5. checkpoint-census.json is a compact complete census recipe. For each
   checkpoint, load its named archived files.json, require that member hash,
   apply exactly its before/after replacement rows, then sort by
   pathlib.Path(path).parts. Serialize with the retained canonical JSON digest
   algorithm. It yields all905 unit16 and all909 unit17/unit18 rows without
   duplicating full censuses. unit17/unit.json and unit18/unit.json also bind
   exact whole-checkpoint digests, in-memory tree OIDs and net path changes.
6. Final constructed target is MAIN1ee plus ONLY fixture421's installed driver.
   It has909 rows, tree OID 120640d7280b1509345d55f80b65255fe3ee9456 and census digest
   fc344a82a99ece04848a456b1b3cc18576c19c5e397a4521c537d5a3b37ec7a9. The tree OID is calculated in memory; no new
   Git tree object/ref was written. It is not the fixture421 branch tree.
7. Strict in-memory unified-hunk replay checks complete old/new blob IDs, hunk
   offsets/counts/context, all file bytes/modes and reversal to checkpoint16. It
   also reproduces the old archived17/18 patches against their original censuses.
   This is plain-data composition proof, not Git apply/index acceptance,
   intermediate compilation, hooks, independent review or installed acceptance.

Minimal additions for later reconstruction: unit17/ and unit18/ patch/inverse
plus unit.json, checkpoint-census.json, series-override.json, fold-map.json and
target-binding.json. The existing archive supplies unchanged1–16, full census
bases and checkpoint matrix. Existing root messages remain the source; the
optional unit17 text adds signal compatibility rationale. Unit18's root draft
stays byte-exact. replay-proof.json and both launch attempts document actual
data verification; keep the small failed attempt and correction diff honestly.

No /tmp root, source forest, cache, canonical worktree/index/ref change, Go/Nix
execution, source runtime or history rewrite was created by this preparation.
MINI stays with15 once; checked-error F and after-J prompt12 stay unchanged.
Original public26c1a48a and SDK719 ancestry/refs remain outside this packet.
