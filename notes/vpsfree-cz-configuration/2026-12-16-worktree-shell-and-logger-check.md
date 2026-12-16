# Configuration worktree and unattended logger checks

In work/2026-12-16-prasiatko-postfix-logging the post-checkout hook
reported missing gems during dev-session worktree add. The branch, worktree
and portal registration already existed. Verify all three before retrying.
Enter nix develop in that worktree, check bundle check, then rerun the
post-checkout hook with git hook run post-checkout and the checkout refs.
The declared hooks passed there. Keep the Nix shell for pushes and merges.

For a noninteractive confctl build, verify the exact machine name first
and pass -y to the build subcommand. Otherwise the confirmation prompt
can end at EOF before any machine build runs. The confirmed logger build
succeeded on the same revision. This applies only to building.
