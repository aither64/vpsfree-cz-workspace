# Review of the workspace NixOS release skill

The user requests a reusable skill for future NixOS and nixpkgs ports based
on the existing project guides. Package Y in [design.md](design.md) defines
the work. The workspace feature worktree is
`worktrees/2026-12-14-nixpkgs-26-11-upgrade/workspace`. Target is master.
Exact base 34ac80c1a0d515b1cdd233ba084b94042f0085a2, tested head
8690e3acb2cb3bf6425897f974f8ae9478fbc92e. This one-commit series contains
“skills: add the workspace NixOS release upgrade guide”. Use the exact
base-to-head diff and log. It adds the skill, its AGENTS route, source
packaging and a routing and installation check. No repeated streams,
superseded history, migrations, deployment or releases.

The skill owns durable procedures for cross-project audits and links the
four independently maintained repository port guides, verified at current
canonical revisions. Future agents find it from the workspace route or the
packaged catalog. Existing owner guides retain platform-specific port and
rollout contracts. A source revert removes the skill, mapping and tests.
No runtime install, source pin, state, switch/recovery behavior or API change.

Quick verification passed: skill-creator validator, Ruby instructions tests
(11 runs, 243 assertions), AGENTS size 16,355 bytes, tracked route, Nix parse,
locked metadata, exact catalog/source skill bytes and candidate composition
and instructions derivations. Walkthrough covered ref-less status pins, an
actual Confctl release switch and unrelated Cargo update non-trigger.
Check the full instructions diff preserves scope and procedure meaning.
After review, materialize the candidate composition and instructions checks
to prove the installed catalog and skill contents. Candidate derivations
are zb8zxdj2qs4ky0vn5c9zjzd575n33l0x-workspace-pi-runtime-composition-tests.drv
and hp8kj00snq27vjzbg2y0nsli76rgv973-workspace-agent-instructions-tests.drv.
Medium risk because package discovery and reusable operator guidance change.
Reviewer0 uses saved Sol/xhigh and general, architecture and scope lanes.

## Review result and focused correction

Retained reviewer0 (GPT-6.2 Sol, xhigh) found no Blocking findings, no
obsolete history and no migrations. Its Important finding reproduced the
shared-root identity-check failure in portal shells without environment
variables. Advisory findings clarified forward-only profile recovery
and explicit guidance supply for delegated work. Accepted and corrected
all three in a narrow amendment to unpublished head
103e4a8c7743f66943c7b0616a4a3b1beb20e1a3, still one commit on the same base.
The route now runs identity discovery from an owned session directory and
uses the root for workspace paths. The addressed behavior was reproduced
with both variables absent from the session directory and feature worktree.
Validator, 11 routing tests with 243 assertions, AGENTS size (16,337
bytes), Nix parse and diff checks passed again. New composition and
instructions check derivations evaluated. Lead inspected the amended
diff and accepted the narrow changes. Actual candidate output tests use
native monitor 6da21f61-c059-4614-8375-9f7fe2b50e81.
