# Capability 3 terminal dependency preparation

SOURCE_READY; the seven owned working paths are frozen for root takeover at
edit-stop HEAD `57e2eaea8bec80d758f23b2ac9d80f8de9368cc2`, tree
`ce453a240c0037e4c9cb9cfed8d0c377f4e3da48`. Nothing was staged, committed,
signed or continued. The entire index retains its captured SHA256
`fcc53a208bc4eb814c31bc05e41fdfaee95032b377e746f69fea4b1c77b62baa`;
`capability003-index.diff` is empty. Imp0's independent terminal source/docs were
not edited. Original author WIP and other worktrees/refs were untouched.

This preparation follows the accepted owner map/lead decision, superseding the
older b8-plus-three composition. `core-checkpoint-tools.py` and its declared
retained environment were read. Only ENV was imported, with bytecode writes
disabled; its obsolete `__main__`, run/staging/signing helpers were never invoked.
Existing declared Go1.26.5 and existing caches were used; no new cache/source
snapshot was created.

The actual reached term import was present before ordinary offline tidy.
Get term0.47.0 (0/0.080s), download all (0/0.020s), tidy (0/0.215s) and final
module graph (0/0.021s) passed. Exact raw streams, argv/environment/native
status/duration are in `capability003-go-*`. Final manifests select only:

```text
go 1.26.0
golang.org/x/term v0.47.0            direct
golang.org/x/sys v0.49.0             indirect
```

There are exactly four sum rows, equal to the term/sys subset of immutable
donor `57363fdf330f5c36bc7ff5840cb785ac6e7bea2c`. No ANSI, generated client or
replace is present. Exact manifests:

```text
go.mod sha256 483a51448e5a1e59eff84b87bd8cb91eddb2ae50a22eb045960c1383de5a55a7
go.sum sha256 ed3c92851137407c52cd1cd342d994a2f2da7f882ab99ca980abebe301e875b5
```

The two actual donor license names are
`licenses/go/golang.org-x-term-v0.47.0.LICENSE` and
`licenses/go/golang.org-x-sys-v0.49.0.LICENSE`; both retain exact upstream bytes.
NOTICE is the exact donor intro and those two version/file entries only.
`capability003-license-binding.json` records donor blobs/bytes/hashes.

The prototype adds only the shared ordinary vendorHash lookup and donor's
`dependencies/` license-tree copy. Reversing those additions restores exact
current HEAD bytes, preserving its existing ordered-lock notice, entrypoints,
source, check phase and wrappers. There is no premature CGO/ldflags change or
future pager/process/prompt notice. The new shared hash file has only one
ordinary vendorHash member. It has one explicit fakeHash marker, pending root's
independent term-only discovery. No proxy member/producer enters before17.

Declared nixfmt/check, all three affected Nix parses and working/index whitespace
passed. The first supplementary new-file checker failed in its own validator:
it incorrectly required native0 from `git diff --no-index --check`, which reports
a new-file difference as status1. Its first empty raw streams and outer Python1
remain retained; the original nested status was not independently recorded and
is not reconstructed. The corrected five checks each returned native1 with no
whitespace diagnostic or stderr, recorded in
`capability003-newfile-whitespace-qualified.json`. The additive
`capability003-whitespace-qualification.json` preserves this distinction; no
source/index correction was made. No tests, consumer compilation,
Nix evaluation/realization or network action ran. `capability003-preimage.json`
and `capability003-source-ready.json` bind exact owned pre/post bytes/hashes,
graph/sums/prototype guards and unchanged full index. `capability003-owned.diff`
is the complete full-index owned diff, including new files without staging;
`capability003-diff-receipts.json` records its command/status/hash. Git's new-file
diff status1 means expected differences, not a verification failure.

Root's fresh watcher can discover the dependency output only:

```sh
nix build --impure --file evidence/dependency-api-packaging-implementer4-v1/capability003-dependency-selector.nix ordinaryFake --no-link --json
```

The bounded selector asserts the actual b8 locked caller/Go1.26.5 and exact
term-only manifests and selects the existing prototype's `.goModules`, never
its product. Its metadata attr is `identities`. The fakeHash mismatch is an
expected discovery failure. Root must replace the single shared marker with
the independently discovered actual ordinary hash before any commit, then use
the same command with `ordinary` for corrected dependency realization. No
earlier/final graph hash is claimed reusable. Root owns compilation, selected
checks/hooks, staging/amend/rebase continuation and later acceptance. All prior
failures and former handoffs remain historical. No product prose change was
needed; root can link this compact handoff in its normal state/artifact update.

Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
