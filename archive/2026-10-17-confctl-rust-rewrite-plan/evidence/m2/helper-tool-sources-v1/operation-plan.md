# Released source acquisition and integrity

Acquire the thirteen exact source bodies once, in source-retrieval-inputs.json
order. Curl uses only that URL and ordinary HTTPS redirects, no configuration
file, credentials, proxy injection or retry. Retain bodies, raw header blocks,
all Location lines, effective URL/transfer JSON and exact-PID raw native waits.
Stop after the first retrieval, extraction or integrity failure; no fallback.

The first four bodies are archives. Validate paths and all ancestor types before
writing; extract regular data, directories, symlink text and qualified intra-tree
hardlinks without following links. Refuse devices, special modes, duplicate
members, absolute/traversal member paths and links used as ancestors. Preserve
archive permission/link/mtime/owner metadata in a separate ledger; do not chown.
Rootless owned extraction preserves file/dir modes and symlink text. No source
code, configure, import or build is executed. GNU patches are retained, unapplied.

For bubblewrap only, the retained derivation postFetch mandates exactly one top
entry, stripRoot, chmod -R +w and final root755. With explicit umask0022,
+w adds u+w; symlink members are never followed. Do not normalize any other
mode/link or adjust after a mismatch. Move the single root to unpacked/bubblewrap,
then perform exactly the recursive-verifier.json argv once. No other Nix command.
The other twelve inputs require exact flat SHA256 from their output tuples;
bubblewrap's archive SHA is supplemental. Record complete extracted-tree manifests.

Copy and bind the four retained local patches and all source/tool derivations;
retain tool-pins build/postPatch settings separately, without applying them.
The source contract readback of installed transformations is a later boundary.
Passive acquisition runtime bindings are not the collector's minimal closure or
behavior qualification. Ten inherited-loader edges remain explicitly unclaimed;
the referenced libc/loader bytes are already among the bound installed files.

One fresh retained Luna/low utility executes the frozen acquire.py operation
from canonical tracking cwd using resolved Python -I -B, installed full access
and approval never. Source714 hashes/modes, prior48+packet/manifest, support
and acquisition tool/runtime bytes are checked before/after. No retries, builds,
checks, namespace, product/original, helper, Git or lifecycle work is released.
