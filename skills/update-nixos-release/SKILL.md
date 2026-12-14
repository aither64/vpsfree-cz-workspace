---
name: update-nixos-release
description: Audit and update NixOS or Nixpkgs release pins and port affected vpsFree.cz workspace projects to a new release. Use the owning guides for platform and configuration ports.
---

# Update a NixOS or Nixpkgs release

## Find the workspace and owning guides

In an existing session, run `dev-session current` from the intended session
directory or owned worktree. Match the result to the complete
`DEV_SESSION_SLUG` and `DEV_SESSION_WORKSPACE` pair or the trusted thread
binding. Any present values must also agree with the binding. Resolve a
partial identity, mismatch or command failure before touching session state.
See `docs/agent-instructions/sessions.md`.

Use the registered coordination workspace root for the paths below. The
installed skill directory and individual project worktrees may be elsewhere.

Read the root `AGENTS.md` and follow its routes for project scope, session
ownership, Git, verification and deployment as applicable. Read the selected
project's own `AGENTS.md` if present and its release guide before changing inputs.

| Workspace project | Guide in that repository and its canonical default |
| --- | --- |
| `vpsadmin` | [`PORTING.md` on master](https://github.com/vpsfreecz/vpsadmin/blob/master/PORTING.md) |
| `vpsadminos` | [`PORTING.md` on staging](https://github.com/vpsfreecz/vpsadminos/blob/staging/PORTING.md) |
| `vpsfree-cz-configuration` | [`docs/operations/porting.md` on master](https://github.com/vpsfreecz/vpsfree-cz-configuration/blob/master/docs/operations/porting.md) |
| `vpsadminos-org-configuration` | [`PORTING.md` on master](https://github.com/vpsfreecz/vpsadminos-org-configuration/blob/master/PORTING.md) |

Resolve project names and aliases through the workspace project map. For each
selected guide, use the session's project worktree or read it from the exact
selected revision in `repos/<project>.git` under the workspace root. Verify the
current default with `git ls-remote --symref <canonical-ssh-remote> HEAD`.
Confirm the guide path with `git --git-dir=repos/<project>.git show <rev>:<guide-path>`
from the workspace root. Read the target release notes as directed by the guide.

## Trace the effective release

- Inventory requested projects and known prior ports. Prove what is already
  integrated against canonical refs and effective consumer locks. Start at the
  lock root and follow semantic input names through `follows`, overrides and
  nested or source-only inputs. Include tool and CI selectors when they choose
  packages independently. For a ref-less or exact pin, verify the release from
  the locked source's metadata, such as Nixpkgs `lib/.version`.
- In a Confctl configuration, map channels and roles to root inputs, then trace
  ordered machine channels and per-machine overrides. An updated provider
  lock can be shadowed by a caller's follows edge. Treat stable, staging and
  production as separate selections and verify each affected graph.
- Distinguish active release pins from moving tracks, historical or compatibility
  fixtures, state versions and immutable kernel inputs. Preserve supported
  platforms, ABI and recovery paths. Establish compatibility before retiring
  any old path.

## Update and verify

- Use the owning project's updater for each selected input. For a release-branch
  switch, follow its documented ref-change procedure. Some channel updaters
  evaluate the old lock before they can regenerate it. Scope generation to the
  mapped inputs and compare effective versions, refs, revisions, hashes and
  follows. Explain any expected transitive change.
- Qualify the exact consumer inputs with focused evaluations and relevant
  package or fixture checks. Assess mixed services, the running kernel and old
  and new userspace, persisted state and rollback separately where applicable.
  Record verification evidence, exceptions and any remaining gaps.
- Publish provider revisions before consumers pin them. Keep paired host and
  workspace runtime selections aligned where the owning procedures require it.
  Follow the workspace's separate gates for default-branch integration and
  activation.
- Restore the previous compatible source and lock together to reverse a source
  pin. For an activated system generation or running process, follow the
  owning deployment and recovery guide. For the workspace user profile, recover
  forward through the original transition under `docs/coordination.md`.
