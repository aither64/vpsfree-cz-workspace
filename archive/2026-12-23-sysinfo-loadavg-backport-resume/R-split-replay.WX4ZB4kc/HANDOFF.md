# Private nine-commit candidate — 2026-12-25

Lead assignment :916. Input packages: accepted split `../R-split.62vqiAbf` (:915/:916); immutable replay `327f986f44779e00b7a7fcbbb808fb753f59768f` (:721/:914); accepted uncapped scheduling `c915295e782d981ef5f829236e628abdd7e38deb` (:804/:808). Separate detached checkout `os`, clean at the final new candidate. No active checkout, registered ref, remote change or new content.

## Identities and order

Base `6c87b23e626f628fcd80152fd2efc2657c633879`. The first six commits are unchanged exact objects, verified by comparison of both ordered rev-lists:

1. `e33c6c5b593fbd3a80dc27c5971db08554d63400`
2. `28583fbcf0885d315d0d42b56a5c39b008001117`
3. `9ba97637c53945f296fc798ce208b5d0065174d8`
4. `2b84a67f3f44a280b7ff86df4f6632391bc77fab`
5. `3b537d4c3c470b3712750adf866fe48c0d97fe41`
6. `1a8b51728fa0a89c0f507db865bbc1adffa3c9a9` (tree `e5c00cc8c2c108c34506d8c2dc572d4a8ec635a8`)

| Order | Source | New commit | New tree |
|---|---|---|---|
| 7, generic test-runner | `fca86bd6d9929b9925d93eea8165133a1a0c8b4f` | `9ae97ce960a71d865c429b57c1a88404159d00fb` | `24e57c2eaac779a2c5c3266cd1265a25868bf7a8` |
| 8, loadavg adoption | `8bf7d5a6723a9b76bdbba24ba4e142099a44762f` | `abaaf267ce8fa27d168960531d2b76b797d43b98` | `ed2a663f47a711c145f109785b8119ed2e07b7f4` |
| 9, uncapped scheduling | `c915295e782d981ef5f829236e628abdd7e38deb` | `2ffd0ee3fcf0b6b2487c2f012315cef19cbe7422` | `c30a9e189e506722d77231f572526d341b8849f4` |

## Equality and handoff

`git apply --index` of each accepted exact binary/full-index patch, stage patch compared byte-for-byte before normal commit; committed patch compared again. Original commit messages and author identities/dates retained. Per-patch SHA256 values:

- A: `478be127a437aa17d84c0b3df3c7bbab03a47f96e7e6d15c2a29155e8feaf643` (4 paths).
- B: `30908dfd250a909242ae019943c2aa3de35c849a1ed049baa7a19b71419a1765` (7 paths).
- S: `4e3874b8b380fbd167532a9020638c52653beb15f338204d5ab68640bafae1f4` (7 paths), exactly the accepted `/tmp/2026-12-25-ordinary-ci-uncapped.DIBPIXBA/final.patch`.

Both required checkpoint trees match exactly; zero diff between B and `327f986f`, zero diff between S and `c915295e`. A+B full binary patch relative to `1a8b5172` SHA256 `eccee0f9da61de65c81a8afb6212e4420000c93fbfade1ac969d36399e061f06`, byte-identical to prior combined patch. Full nine-commit diff relative to `6c87b23e` SHA256 `3eeecbada56a3f14fbdd5e6516c0e08663fb7d451b2314cae84b212bbe87c789`, byte-identical to previous eight-commit uncapped candidate. 51 paths, +1672/-246. Complete ordered series, subjects, bodies, parents, trees and path lists retained in `history-and-paths.txt`, `history-full.txt`, `paths.txt`, `diffstat.txt`, `final-full.diff`; zero migrations (`migrations.txt` empty), no obsolete combined/scheduling predecessor in replacement range, no merge/fixup commits. `replayed-final-three.mbox` is the transfer on exact unchanged six-commit parent, SHA256 `48008456e48ea7f1896316013f6ce02884dffebc0673882513dedb890a429a4b`. Private checkout is available for exact-commit transfer; applying mbox independently would choose new committer metadata.

## Checks and boundaries

Pre-existing hook runtime only; Overcommit installed and signed in the private clone. `A.commit.log`: Nixfmt, RuboCop, mandatory KernelEntryCorrectness and all message hooks passed; `B.commit.log`: Nixfmt, mandatory KernelEntryCorrectness and all message hooks passed; `S.commit.log`: mandatory KernelEntryCorrectness and all message hooks passed. All without warnings. `git diff --check` passed for each stage and complete range. Exact nine linear commits, correct root, earlier six identical, clean `status.txt`, byte-identical before/after shared-ref snapshots. No new content, Nix/build/VM or security-specific checks, network mutation, or host-check slot participation. Prior runtime evidence stays bound to its recorded revisions. Lead owns acceptance, refreshed whole-history review and final verification, integration or publication; maintainer hold unchanged.
