# Collector source qualification: exact-source gap

This is a passive source/ELF finding packet, **not a completed collector source
package or a runnable operation**. The release requires tool contracts before
collector/parser/input-writer/stub/schema/command authoring. The exact source
inputs named by all four selected tool derivations are absent. That gate is
not closed by a binary hash, package version, manpage or runtime trial.
No collector code, trace parser, executable stub or runnable argv is authored.

The actual binary pins and derivation declarations are in tool-pins.json.
They identify bubblewrap0.12.0, strace7.2, Python3.13.15 and noninteractive
bash5.3p9. Versions are derivation metadata, not executed version results.
All four files have mode0555, no setuid/setgid bits, and capability-xattr reads
returned ENODATA. These are file facts, not proof of rootless runtime behavior.
The shell is the exact noninteractive interpreter named by the installed
Python subprocess source substitution; no default interpreter is changed.

Missing exact source inputs are:

- bubblewrap: `/nix/store/b0x99wa552lsf97jz7zwcv4f89xz14bp-source`
- strace: `/nix/store/ch4f1rff6i6wqmd5ds9nz66fg9dvx914-strace-7.2.tar.xz`
- Python: `/nix/store/6cbszalzl5nhzgwv170yp2k9hx0mqs5i-Python-3.13.15.tar.xz`
- shell: `/nix/store/kwm524zjlnnq4yfhhmb5r14f2wxf8a2j-bash-5.3.tar.gz`
  and its nine exact GNU patch inputs. The local Nix patches are present and
  separately hashed; they do not supply the missing upstream source.

source-retrieval-inputs.json binds the existing fixed-output derivation records,
URLs and exact expected hashes. source-retrieval-proposal.md describes a bounded
source-only request; no network request/download, Nix command or verifier runs
here. Its bubblewrap hash is recursive source-tree/NAR integrity, **not** a
tarball-byte hash. Do not verify it using the wrong algorithm.

passive-elf-lower-bound.json records27 ELF files and16 individual store paths,
plus the three separate retained product files. It uses file bytes and embedded
ELF interpreter/DT_NEEDED/RPATH/RUNPATH fields. It is not a complete/minimal
runtime closure:14 records leave loader inheritance/search issues explicit;
Python imports/extensions and NSS/time/proxy/trust data are not fixed. No host
/lib fallback, storewide mount or development-shell bind is inferred. Nothing
was loaded using ldd or an executable loader.

The installed Python source is available as partial evidence. Its
subprocess.py:2028-2034 assigns returncode0 after ECHILD; _try_wait at2040-2051
substitutes `(self.pid, 0)` after ChildProcessError. Thus returncode alone is
insufficient under lost wait ownership. actual-wait-and-custody-gaps.md records
this finding and the unclosed tool roles. No synthetic status is promoted to
native proof, and no replacement wait/ownership mechanism is implemented.

The copied installed bubblewrap manual describes PID1 zombie reaping and exit
when no sandbox processes remain, and warns that --die-with-parent SIGKILLs a
cascade. Documentation does not establish its exact abnormal-exit behavior.
No death-cascade option, --as-pid-1 bypass, tool/PID1 signal, procfs or extra
guardian/subreaper is proposed as a workaround.

The finite inert matrix is a held design outline, not frozen commands or an
execution release. Tool-source, closure, native wait and OWNERHOLD contracts
must close before any collector implementation or inert fault. All six product
frames remain unobserved. Live714, previous evidence, owner1 preparation and
registered roots/README/dependencies/expectations remain untouched.
