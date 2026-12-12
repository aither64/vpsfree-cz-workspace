# Final naming startup review

**No findings** in the general, architecture/repetition, scope/proportionality
or risk/compatibility lanes. The committed refinement may proceed to the planned
package and creation-VM checks. This conclusion does not claim that those checks
or the subsequent deployment have passed.

Reviewer: `/root/optional_questions_review`, retaining independent
`gpt-6-astra` / `xhigh` settings. Risk remains High because the change affects
provider routing, native startup and ordered deployment. I followed the
mandatory-change-review skill and all four lane references, with applicable
workspace and repository guidance. The earlier reports, including
`naming-review.md`, remain unchanged.

## Exact reviewed ranges

| Repository | Feature base | Final head |
| --- | --- | --- |
| codex-web | `c064ce09cfcea8d8af6bf676635a53cd823f772c` | `f3633de3903fc85ca829fbb641b44b016ba152be` |
| dev-workspace | `ea3f9d36397e8c2c846bd456e51385d73a3a358a` | `c47e7b5fb768808637fd923125c2c822e5152f13` |
| workspace | `d727c85a0f97d2739a1dcd86321e54043f781936` | `149dbdc47acf03bcc00704ed932b2758fe49c284` |
| vpsfree-cz-configuration | `e646cf61dff7557c16ee2534ae5b809efa6a2d94` | `821e31e3271e9685239c22efdc40656f23dfce6b` |

Actual heads, clean project worktrees, complete commit series and final diffs
match `naming-final2-inventory.json` and its supplied diff files. The complete
runtime difference from the earlier reviewed `4df10520` is the six-file startup
refinement in `naming-startup-refinement.diff`; that artifact also matches Git.
The unchanged optional-question, archive and helper behavior retains the prior
substantive review. I inspected the new implementation, tests, documentation,
host export and activation callers directly.

The workspace's full remote merge base remains `f9541343`. The 12 shared-master
coordination commits preceding the feature base change only `work/`, `archive/`
and the two previously reviewed notes. They add no implementation or additional
input-update stream.

## Lane conclusions

- **General:** `startNamingRuntime` now obtains provider arguments from the
  exact package's `workspace-host provider native-args WORKSPACE` before
  starting native Codex. All catalog providers are imported, including an
  alternate absent from global native configuration. The immutable naming
  catalog override and fixed App Server arguments follow the export.
  Nonzero exit, malformed or missing `argv`, oversized output and cancellation
  prevent startup; no global-provider fallback is introduced. Existing
  per-call provider selection and response-echo validation remain intact.
- **Architecture:** `provider_argv` remains the single owner of provider
  names, URLs, wire settings and token-file authentication arguments. Go only
  invokes and decodes its existing JSON interface. The production portal
  receives its registered workspace name from `run_portal`; its inherited
  environment preserves the host registry, namespace, state and profile
  selection. The export's catalog helper invokes the portal's catalog CLI,
  not `serve`, so it does not recursively start naming children.
- **Scope:** The refinement addresses the demonstrated catalog-only-provider
  failure without adding another provider renderer or switch mechanism.
  Reusing the bounded output collector and existing owned-process runner is
  proportionate. Empty-workspace generic construction preserves native
  configuration; production `serve` still requires a validated workspace name.
  No live conversation, credential, saved request or session identity changes.
- **Risk and compatibility:** The active `native-args` dispatch verifies the
  registered workspace and selected package generation. It is a read-only
  projection and deliberately does not acquire the transition lock.
  `activate_candidate` selects the profile before `_activate` starts/restarts
  portals, so this export neither deadlocks behind activation nor needs a
  generation-check bypass. It does not replace provider admission for an
  inference request. The five-second export budget uses existing process-group
  termination and reaping, stdout is bounded at 256 KiB, and diagnostics remain
  static. The export contains token-file references, not copied token contents.
  The native child retains its private cwd, selected Codex home, immutable
  model catalog and disabled remote control.

The startup export captures provider definitions for the child lifetime.
Subsequent naming calls still resolve an inherited default independently.
Provider connection/catalog changes and failed child startup retain the
documented portal-restart requirement. This is consistent with
`docs/session-preparations.md`; the refinement adds no persisted-state or
protocol-schema change. Codex remains 0.163.0.

## Complete history and migration conclusion

The helper series remains two logical commits: question support `641907fb`,
then utility provider selection `f3633de3`. The runtime series remains question
integration `0aef1e24`, archive repair `eeff83f9`, then naming routing `c47e7b5`.
An independent range-diff confirms the first two runtime commits are unchanged
from the earlier final review. The startup correction, its tests and explanation
are folded into the naming commit. No superseded implementation, obsolete
fixup or branch-only compatibility path remains.

Repeated dependency streams are consolidated: the runtime has one final helper
input/module/vendor update, and workspace and configuration each have one final
runtime pin. Both downstream locks select `c47e7b5` with
`sha256-GEexE9lxCxLrMEfHOp1JR/7asa2YvrAcquD0uV3rNq8=`.
Their helper selection matches `f3633de3`; the workspace extension remains
`767dfd587e346168e1443e65ccdb67ce748f3fe3`. The generated configuration
changelog preserves the actual `6ab3b48f` baseline and useful runtime history.
There is no redundant retained pin-update stream.

The previously deployed runtime `1395387f`, workspace `0383f0bc` and
configuration `316a071c` remain reachable through their exact local and
origin-tracking `-deployed-` refs. Those references preserve rollout provenance
without retaining intermediate pin commits in the final series.

**No migrations.** The complete feature ranges introduce no database, native
protocol schema, preparation-record, archive-journal or cleanup-sidecar
migration. There is no merged, released, deployed or externally consumed
migration lineage requiring an intermediate branch version.

## Verification limits and next action

The packet reports passing focused command/web checks at the final runtime
head, matching deployment contracts and formatting/diff checks. I inspected
the startup failure cases and creation-VM assertions; I did not execute tests.
The fake startup exporter checks argument forwarding and refusal behavior,
while the real VM now asserts that inherited naming reaches primary once and
alternate naming reaches alternate on both the failed-output attempt and retry.
Its global native fixture deliberately still omits alternate.

The earlier creation-VM failure exposed a real missing startup projection.
The new source addresses that omission, but the final package build and
creation-VM run remain necessary to establish host-export/native integration.
Prior helper/native evidence applies to the unchanged helper revision; it does
not establish successful startup of this rebuilt runtime.

Next: run the planned final package and VM verification, then continue the
authorized ordered deployment and synthetic acceptance. No private accepted
prompt or credential was accessed. No source edit, test, nested agent,
session/worktree mutation, merge or deployment was performed; only this report
was written.
