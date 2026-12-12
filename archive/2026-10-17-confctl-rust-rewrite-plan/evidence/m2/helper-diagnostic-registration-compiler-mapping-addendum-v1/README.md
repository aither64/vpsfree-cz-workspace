# Registration/compiler preservation mapping addendum

This metadata-only addendum repairs RC-META-01 for frozen v2 c5b63458/db5e6521.
V1 d4bd2bb7/1aee2aae and every v2 byte remain unchanged. Lead has accepted the
bounded RC01–03 operational source construction; this addendum awaits narrow
semantic readback before preservation mapping/source-proposal package acceptance.

corrected-file-inventory.json and corrected-file-delta.json map all49 originals.
Every old_location is an absolute immutable v1 path with its identity, using
the already-correct v2 inventory.files mapping as preservation authority.
successor_location is an absolute active v2 counterpart, or explicit null where
none exists. Optional history_copy names only a verified byte-equal old copy.
Root-level byte-equal active successors are not relabelled as history.

There are 46 active successors: 19 changed and 27 byte-equal.
The three old authoring utilities have no active same-artifact successor; their
old bodies remain history. Seven true history copies are distinct: old packet,
manifest, three authoring utilities, metadata-readback and source-text-anchors.
Packet/manifest/readback/anchors also have separate active v2 replacements.
No history file is blindly treated as active and no15 raw duplicates are made.

Fifteen prior fields labelled changed successors as preserved old copies.
Their successor hashes differ because they are replacements; old data remains
at the absolute v1 identities. The other four changed active successors have
separate true history copies (packet/manifest/readback/anchors). This role
correction does not invalidate actual file hashes or the accepted source inverse,
and supplies no data-loss claim. The original49 and v2's63 file identities match
their frozen manifests before and after this narrowly scoped metadata authoring.

supersession.json binds the exact two mapping fields and the preservation/copy
interpretation of v2 README lines10–12. The accurate history-copy statement and
the original inventory.files authority remain. All other v2 source/plan/authority
claims remain bound to c5b63458/db5e6521; no operational source or PREP is rebased.
bindings.json identifies the four packets/manifests and affected mapping sources.

Full v1 and focused v2 audits are reused. There is no broad1078/1145/714/4234/cache
audit, live/log read or compiler/helper operation. Only reference/text/JSON/hash
metadata is authored in this NEW sibling directory; no functional source is
authored, parsed or imported, no schema validated, and no version/check/build/
Nix/Cargo/test/materialization/native/driver/server/stub/inert/probe/framework/
launcher/capture/handshake/Git/application/cleanup/lifecycle action occurs.

Compiler-runner/readback/PREP,32 argv/dependencies, environment/tools, fixed
operation root, root2 diffs, overlay16 and all ten prelaunch gaps remain frozen.
Source-proposal acceptance, exact application and compiler execution are separate
gates. No runtime qualification, new outer proof or automatic follow-up follows.
Codec wrapper terminal UNKNOWN/monitoring UNMET SAFE HOLD remains; no polling,
recovery, new waiter or livehandle claim. Owner1 remains unassigned. Main state
and portal are lead-owned. Hold this addendum immutable for root/architect readback.
