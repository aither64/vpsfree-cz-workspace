# Carrier netboot test fix review

The user asked the session to diagnose and fix the pre-existing CI failures.
The [design](design.md) records the first failure in each guest and the exact
baseline and prior feature evidence. The separately approved Git transport
change is already integrated and is the base of this branch.

- Repository `vpsfreecz/confctl`, branch `2026-12-15-confctl-carrier-netboot`,
  worktree `worktrees/2026-12-15-generic-forward-only/confctl-netboot`.
- Base `03c69d9437c9a1774fca9a4ae7fd54a03d82d7f4`.
- Head `487c5558075a153a19d248c9119e82e9b92b6d7e`. The branch series is
  that one commit, `Fix the test shell and kexec wait in carrier netboot tests`.
- Only `tests/suite/carrier/netboot.nix` changes. One commit contains the two
  fixture corrections because the existing suite exercises both together.
- No migration, dependency or input pin stream, generated update, or
  deployment. Existing test framework and package pins remain the test's
  authority. The extensive behavioral assertions stay in the owning test.
  The design records incident evidence and the planned check. Product
  documentation has no fixture contract to revise.

Review the explicit host/guest shell transport match. Verify that the
replacement boot can complete without waiting for a terminal framed result
from the old kernel, that the wait starts after the current boot's console
offset, and that actual failure still fails the test. Verify the pinned
test runner and both guest configurations support those assertions.

The scope is a VM fixture change with risk to CI coverage and reboot
failure detection. Planned lanes are general, architecture and repetition,
scope and proportionality, and risk and compatibility. Review should state
the exact branch inventory and any remaining proof gaps before the single
targeted integration run.

The implementation owner confirmed Nix parse and formatting, rendered the
test through the pinned framework, and checked the generated Ruby syntax.
The rendered fixture shows carrier direct/virtserialport, NixOS
firmware/virtconsole, and vpsAdminOS firmware/virtserialport. Five
disposable checks exercised the generated reboot helpers. Normal commit hooks
and branch whitespace checks passed. The closure dry run showed no full
kernel builds. One local suite attempt will test the actual QEMU sockets
and both Kexec generation transitions on each guest.

The retained reviewer evaluated all four lanes on `487c555`. Two Important
findings remain open on that revision. The reboot trigger can outrun the
old shell's framed reply despite a fixed sleep, and serial login can appear
before the replacement test shell is ready. Both problems need ordering tied
to the actual shell protocol. The reviewer confirmed the vpsAdminOS port
correction, all existing scenarios and assertions, and the lack of obsolete
history, migrations or repeated update streams.

The amended sole commit is `e7656c7f95975e6aee4c513a5bad23e954a0a949`. It
finishes the ordinary load command before sending one reply-free exec via
the connected shell, and waits for both a fresh shell frame and a fresh
serial login before one boot ID read. Eight disposable checks of the
rendered helpers covered acknowledgement ordering, both event orders, stale
or incomplete frames, EOF, and failure cases. Nix and Ruby syntax checks,
fixture evaluation, formatting, hooks and whitespace checks passed.

The rerun accepted both ordering corrections. It found one additional
Important compatibility issue: the reply-free write must preserve the
pinned osvm runner's ten-space prefix, which protects virtconsole input
against loss of leading bytes. The owner is applying and testing that
narrow correction before any VM starts.

The final head for the targeted run is
`117c335ead56d6dbfea93d27cdf7b8ac30d79664`. The single amended commit adds
the exact existing ten-space padding. The rendered command executed as
intended after stripping each prefix length from zero to ten bytes. Nix
parse, rendering, Ruby syntax, formatting and commit hooks passed. The
lead accepted the narrow correction after inspecting the exact diff.

The local suite on `117c335` passed seven of eight examples. Both initial
PXE boots and both vpsAdminOS kexec transitions passed. NixOS restarted but
timed out waiting for its replacement test shell on virtconsole.
The next candidate, `404450cc62dbdf13a6ab99de7e9d7f4ba15332ad`, changes two
configuration lines to pair the firmware VM and carried NixOS guest on
virtserialport, as already verified with the other guest. The full fix
remains one unpublished fixture-only commit. The paired settings are the
only changes since the previously tested head.

The retained reviewer completed the affected lanes on `404450c` with no
findings. The generated VM configuration and carried NixOS templates agree
on the named virtserialport. Prior kexec handshake findings remain resolved.
The branch has no obsolete commits, migrations or repeated update streams.
Only the live check of the final NixOS transport remained at review close.
