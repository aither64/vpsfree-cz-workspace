# E fragment-plan digest correction

Lead, 2026-10-19, same bound session. Applies with release9a093722 and its
traversalc605a90a/freeze7e51e68b/fragment5f732b4c dispositions, unchanged.

Owner0 reports first-part metadata check terminal1/chunk2b5e02 before any part
open/write: part transmission changed before write. Only fragment-plan.json
was newly created, reported native file SHA256
`40160201acfc9c268d0a804469c6358e12d3420d6a3e041e6e93617d33ac00f9`.
Its digest values came from a metadata JS routine with erroneous SHA256
constant0x34b0bcb3. Preserve this exact plan as historical failed metadata;
all its source/part/total digest claims, including b2352703, are UNTRUSTED.
Its actual file identity is separate from those invalid internal claims.
The failed check returned no actual hash/length: leave those unavailable.

Owner0 may correct solely that literal to0x34b0bcb5 in the metadata utility,
preserve the exact before/after/delta and failure request/body/result, and
create versioned fragment-plan-v2.json without changing the original plan.
Retain the same exact133557 ASCII/UTF8 source bytes and six unattempted part
names/ranges (five24576-byte ranges and one10677-byte range). Reconfirm each
part destination absent; no renaming or alternate payload.

Corrected JS digests are expectations only. For each decoded transported part,
native Python hashlib SHA256 and actual length must match the corrected plan
BEFORE its first create-new open/write. Retain actual returned digest/length
and comparison status; expose mismatch facts and stop before publication.
Then retain actual write count and read-after native identity as required by
the fragment disposition. Preserve the actual first failed check distinctly.
After all parts, native ordered read-back concatenation must match total bytes
and corrected total digest; bind those actual results in the compact receipt.
Only successful native equality establishes fragment identity. No broad claim
about the handwritten hash routine is accepted from the constant correction.

Keep existing plan/files/O/original journal/source and all prior evidence
unchanged. This authorizes a new guarded calculation and the first unattempted
part publications, never retry of an attempted write/publication or rerunning
copy/b11389/completed captures. Preserve both erroneous and corrected metadata
roles in E's final inventory/README/receipt. Continue only the already released
guarded anchors/remaining E freeze after complete fragment proof. Any further
gap stops without repair. No operational source/helper/framework, candidate
execution, compiler/check/test/Nix/Cargo/Git, runtime launch/current authority
or lifecycle action is added. Gate3, owner1 and codec SAFE HOLD remain held.
