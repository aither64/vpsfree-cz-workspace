# Installer and verification

The build machine validates each pair with its own tools before transfer.
Use the authenticated installation's sshd -T output to limit post-install
connections, keeping every generated pair in the copy set. Avoid depending
on a remote parser for unused keys. Accept matching stored bytes on retry
and guard any change of persistent identity with --replace. A changed
configured key still requires reload and a fresh pinned connection. A new
unused key alone needs no reload. Keep active-path guards for --prune.

Exercise these choices in the existing Nix sandbox with real keys and
sshd config, mocked SSH transport and service control. Check for unused
notices, a successful repeat and active verification after upgrading.
Existing rotation, untrusted host, interrupted copy, pruning and boot tests
remain required. No fleet operations. No longer test needed for shell-only
changes. Rollback restores the old preflight refusal, leaving files intact.
