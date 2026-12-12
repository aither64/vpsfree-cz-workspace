# Passive runtime metadata, frozen after topology decline

The lead declined the proposed bubblewrap/strace collector topology after the
architect's source findings. This packet preserves the passive metadata gathered
before that disposition. No further closure, tool-source or topology work was
performed to rescue that construction. No tool behavior or containment was run.

The same seven retained entry artifacts still reference 27 distinct base ELF
files. Each root has an individual graph of interpreter, DT_NEEDED and literal
RPATH/RUNPATH fields, with byte offsets, file hashes, modes and installed link
text. The original 27 file hashes and modes remain equal to the accepted lower
bound. A candidate provider is an existing file named by those metadata paths;
it is not evidence that a dynamic loader actually selected or loaded it.

All 12 formerly unmapped DT_NEEDED records now have bound provider candidates in
their root contexts. Where no literal search path supplies a provider, the
graph records the matching file beside that root's interpreter. That mapping
does not qualify an inherited search rule, already-loaded-object rule, symbol
compatibility or loader precedence. Two actual empty DT_RUNPATH components in
the distinct libgcc outputs remain unqualified. No cwd, host loader cache,
default directory or LD_LIBRARY_PATH fallback was applied.

The four tools use the glibc2.42-100 interpreter; the three retained products
use glibc2.42-67. Their exact paths and root graphs remain separate. The combined
inventory does not authorize loading both libc builds into one process or
rewriting any interpreter or search path.

Python's installed library contains 3267 file/directory/link entries, including
77 native extension candidates. They are inventoried without importing them.
Each extension has a separate conditional ELF graph. Including those graphs and
the two versions of installed NSS provider candidates yields 122 ELF files and
27 individual store-path candidates. These counts describe available metadata,
not a selected Python import set, minimal runtime closure or mount allowlist.
The inventory includes installed bytecode and test/support files; their presence
does not establish a runtime requirement.

The source/data ledger preserves already inspected locators for Nix's
sitecustomize, Python's declared TZPATH and MIME path, socket/time/SSL call sites,
and the locked Rust proxy/CA path declarations. The acquisition packet's existing
CA bundle binding is credited to that earlier purpose. Time, locale/MIME,
OpenSSL data and owned NSS inputs remain incomplete or unselected. No host
hosts, nsswitch, resolver, localtime, trust or proxy configuration was imported
as a fixture. Build placeholders in Python sysconfigdata are not provider paths.
The architect owns source-behavior conclusions; these locators do not compete
with that work or qualify startup, resolver, time, trust or proxy behavior.

Files of interest:

- `base-root-graphs.json` and `ELF-file-metadata.json`: exact metadata and paths.
- `prior14-reconciliation.json`: each original gap and its current candidates.
- `per-store-path-candidates.json`: individual paths, roles and conditions.
- `python-installed-inventory.json` and `python-extension-graphs.json`:
  available Python files and conditional extension graphs.
- `NSS-provider-candidates.json` and `source-data-candidate-ledger.json`:
  unqualified dynamic provider/data candidates and remaining gaps.
- `runtime-file-bindings.json`: 3332 installed/product metadata records.
- `prior-input-bindings.json` and `final-passive-readback.json`: preservation.

All 714 live source hashes and modes are equal before, after and at final
readback. Previous source-acquisition and preparation packets remain unchanged;
owner1's correction directory was untouched. No Nix query/evaluation/build,
download, ldd, loader, target import, version command, probe, test/check, native
helper, collector code, Git or lifecycle action occurred. The metadata author
uses ordinary filesystem reads and ELF byte fields only.

Remaining gates are recorded in `remaining-gaps.json`. This packet provides no
execution authority. The declined topology requires a new lead disposition;
these metadata do not propose a workaround. Original six-case native gaps and
all broader qualification gates remain open. No target/tool runtime process was launched; no operation remains running.
