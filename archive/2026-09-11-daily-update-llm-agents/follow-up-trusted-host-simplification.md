# Follow-up: simplify the trusted-host workspace substrate

## Context

`dev-session` is an internal development tool on a trusted aitherdev host. Its
application, Codex, session processes, repositories, and deployment credentials
belong to the `aither` account. That account can deploy NixOS configurations to
aitherdev. Compromise of `aither` therefore already implies complete control of
the host through the supported deployment path.

The current generic `dev-workspace` host module assumes a materially stronger
boundary: it treats the workspace owner as potentially hostile to the root
reconciliation service. The implementation and its 704-line NixOS VM test
defend against symlinks, hardlinks, bind mounts, physical inode aliases,
ancestor re-entry, hostile lock files, and related local filesystem attacks.
Those checks do not provide meaningful containment under the actual trust
model, but they make the implementation difficult to reason about and make a
fresh GitHub Actions run take roughly 75–80 minutes.

The live ownership split is otherwise sensible:

- Codex, router, portal, tmux, session authority, profile generations, and
  application state run as and belong to `aither`.
- System nginx terminates TLS and basic authentication on port 443.
- `/var/lib/dev-workspaces` contains only the host-side nginx/auth/TLS
  substrate: the CA and leaf keys, certificates, generated htpasswd, shared
  password, public CA, generation links, and reconciliation markers.

Root ownership of nginx-consumed keys and system activation state can remain
for operational clarity. It must not be justified as containment from
`aither`, because that boundary does not exist.

## Goal

Align the implementation and CI with the trusted single-operator development
host threat model. Preserve reliable activation, migration, certificate
renewal, nginx integration, and rollback while removing defenses and tests for
an untrusted local workspace owner.

## Proposed direction

1. Document the trust model explicitly in generic `dev-workspace` and the
   vpsFree.cz deployment:
   - `aither` is trusted with the whole aitherdev host;
   - remote clients are untrusted but cannot directly mutate host paths;
   - the root/user split is an operational ownership split, not a security
     sandbox.
2. Keep the application in the `aither` user profile. Keep only the system
   responsibilities that naturally belong to NixOS activation or nginx:
   privileged listening, firewall rules, nginx configuration, TLS material,
   and nginx-readable authentication data.
3. Simplify reconciliation around ordinary correctness guarantees:
   - declarative absolute path validation;
   - atomic file and generation replacement;
   - expected owners and modes;
   - valid CA/leaf relationships and requested certificate names;
   - serialization of activation and renewal;
   - idempotent reruns, interrupted-transition recovery, and rollback.
4. Remove code and tests whose only purpose is resistance to a hostile local
   owner: bind-mount substitution, physical-directory alias graphs, ancestor
   re-entry, hardlink attacks, and exhaustive hostile metadata permutations.
   Retain a simple refusal for obviously malformed or symlinked final state
   where it makes failures safer and clearer.
5. Inventory legacy `/var/lib/dev-workspaces/pki/leaves` state and old
   generation markers. Define a forward-compatible cleanup only after proving
   that retained NixOS and workspace rollback generations no longer need them.
6. Reshape checks:
   - fast package, evaluation, unit, path-policy, and certificate tests on every
     push;
   - one focused NixOS VM smoke test for initial activation, an idempotent
     second activation, renewal, and rollback;
   - the organization namespace-migration VM only when its migration or
     compatibility contract changes, or replace it with a cheaper isolated
     test if a VM is not required;
   - no exhaustive local-attacker matrix in the default dependency-update
     path.

## Compatibility and deployment

This follow-up changes host reconciliation and persistent state handling, so it
requires a separate initiative and mandatory high-risk review. The design must
support the exact live aitherdev state and mixed rollback generations. Do not
delete root-owned PKI, TLS pairs, passwords, htpasswd files, or migration
markers merely because they appear redundant.

Deploy provider changes before their configuration consumer, use the package's
normal workspace transition for user-profile changes, and use a dry activation
before the aitherdev NixOS switch. Verify nginx TLS/authentication, the portal,
Codex App Server connections, certificate renewal, and both NixOS and workspace
rollback paths.

## Acceptance criteria

- The trusted-host model and absence of an `aither`-to-root security boundary
  are explicit.
- Every remaining root-owned path has a concrete nginx, privileged-port,
  activation, migration, or integrity reason.
- Application and session state remains owned and operated by `aither`.
- Host reconciliation is substantially smaller and has no defenses justified
  solely by a hostile `aither` account.
- A cold default-branch dependency update has a short, observable CI path;
  target completion is under 20 minutes.
- Initial deployment, repeated reconciliation, certificate renewal, migration,
  and rollback are covered and pass on aitherdev-compatible state.
- No credentials or persistent state are lost, exposed more broadly than the
  documented model permits, or made unreadable to nginx.

## Open design choices

- Whether the shared plaintext basic-auth password should remain
  `root:workspace-portal-owner` or become `aither`-owned. This has little
  security effect under the trust model, so choose the simplest reliable
  lifecycle.
- Whether the CA key should remain root-only. This is conventional for a
  system nginx endpoint and may still reduce accidental mutation even though
  it does not contain a compromised deploy-capable user.
- Whether certificate renewal should stay in a root system service or be
  reduced to deployment-time generation for this internal host.
- Which retained legacy PKI and migration artifacts are still required by the
  oldest supported rollback generation.
