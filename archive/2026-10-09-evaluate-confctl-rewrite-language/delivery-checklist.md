# Go delivery checklist

This is the current delivery checklist. Older completion matrices are historical.
Acceptance is CLI and operational compatibility under the user-approved delivery
reset. Human presentation may differ; machine-consumed data and state remain
compatible. No byte-for-byte helper environment or Bash provenance gate applies.

Routed source is assembled through MAIN `81f853ff`; all29 builtin adapters and
prompt cancellation have completed unit review. Native x86/ARM hosted run
`38748079475` passed packages, helper builds, installed hooks and closures.
The expanded disposable VM remains pending: v2's image built but its binding
guard detected helper-only defaults before launch; corrected v3 actual script
bindings now include the selected CLI/oracle/old719 site inputs. Full race is
watched separately. These checks do not replace final whole-branch review.

| CLI leaf | Routed in MAIN | Current implementation action |
| --- | --- | --- |
| init | yes | Installed regression |
| add | yes | Installed regression and site hooks |
| rename | yes | Installed regression |
| rediscover | yes | Installed regression and site hooks |
| inputs ls | yes | Installed regression |
| inputs channel ls | yes | Installed regression |
| inputs update | yes | Real disposable Git/editor/hooks acceptance |
| inputs channel update | yes | Same functional acceptance |
| inputs machine update | yes | Same functional acceptance |
| inputs set | yes | Disposable optional-commit acceptance |
| inputs channel set | yes | Same functional acceptance |
| inputs machine set | yes | Same functional acceptance |
| ls | yes | Installed regression |
| test-connection | yes | Functional connection/status acceptance; classify old presentation mismatch |
| ssh | yes | Installed serial/parallel/interactive acceptance |
| cssh | yes | Fixture launch/confirmation acceptance |
| generation ls | yes | Installed local/remote/read-state acceptance |
| diff | yes, e71b916 | Unit review complete; narrow fixture fixes directly verified; installed pending |
| changelog | yes, e71b916 | Same |
| build | yes, 5bf31e93 | Public unit accepted at5bf31e93 after direct advisory fix; installed pending |
| status | all modes, 5bf31e93 | Same; default build, none and explicit generations |
| generation rm | yes, 9a5bb49 | Public review accepted; RPGC-A1 corrected; installed pending |
| generation rotate | yes, 9a5bb49 | Same |
| collect-garbage | yes, 9a5bb49 | Same |
| health-check | yes, 46ece455 | Adapter and public unit reviews accepted; installed pending |
| deploy | yes, c300dc23 | All29 source adapters; public review accepted; installed pending |
| gen-data vpsadmin containers | yes, cf4e054 | Public unit reviewed; unsafe EOF fixture deleted/verified; installed pending |
| gen-data vpsadmin network | yes, cf4e054 | Same |
| gen-data vpsadmin all | yes, cf4e054 | Same |

## Shared delivery requirements

| Component | Current evidence | Remaining delivery work |
| --- | --- | --- |
| netboot site extension | Implemented with prior scoped review | Current CLI/SDK/configuration adoption and installed checks |
| runtime-kernels site extension | Implemented with prior scoped review | prepare-hook integration and installed checks |
| carrier-env | Assembly4a01fc2 reviewed NO FINDINGS; x86 package built | Interoperability/alternate-platform/final import |
| auto-rollback | Same; installed help and flat executable verified | Same |
| netboot builder | Both native CI helper builds pass; never invoked against host | Installed interoperability; no physical PXE claim |
| kexec-netboot | Same; loopback tests/help/compressed man pass | Same; no production kexec during tests |
| Go package/shell/docs/hooks/CI | Final composition assembled/reviewed; native x86/ARM package/installed-hook/closure CI passes at81f | Expanded operational VM and final SDK/configuration adoption |
| Platforms/state | Prior partial checks retained | Supported-platform packages, old/new state/helper compatibility |
| Final review/publication | Prior unit reviews retained | Coherent final branch/history review and published feature heads |

## Current phase

- [x] User approved compatibility contract and delivery reset.
- [x] Current registry reconciled: all 29 leaves have public source adapters.
- [x] Architect-owned concise implementation brief updated (delivery-reset-design.md).
- [x] Milestone 1 comparison implemented, checked, committed and independently reviewed; findings fixed.
- [ ] Milestone 2 source/quicks/public review accepted at 5bf31e93; installed checks pending.
- [ ] Milestone 3 all remaining public operations committed; deploy public review accepted, installed acceptance pending.
- [ ] Milestone 4 normal package/docs/tools and four helper builds pass native
  x86/ARM CI; final configuration adoption and operational acceptance remain.
- [ ] Final installed/platform/state checks and whole-branch review.

No default-branch integration or production cutover is authorized. Session remains open.
