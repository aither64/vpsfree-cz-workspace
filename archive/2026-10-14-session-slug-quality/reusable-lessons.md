# Lessons for session naming changes

- A preparation attempt and its initialization receipt have different counters.
  Verify handoff and terminal compaction with actual status projections, including
  lost-response replay. Mocking every response with the preparation count missed
  a browser hang in this initiative.
- Source import changes can change the fixed Go vendor output even without a
  module-version update. CI38641615096 reported the exact new vendor hash;
  inspect the generated mismatch and verify the package rather than rerunning
  unchanged CI.
- vpsfree-cz-configuration checkout hooks need its declared Nix shell. Worktree
  creation succeeded but post-checkout Overcommit failed in the ambient shell.
  Enter nix develop before re-running dev-session worktree add to register the
  existing owned branch without bypassing hooks.
- Tracking-only dev-session start --no-codex creates tmux but no retained
  conversation for coordination. The normal stop reported an empty recovery
  identity after closing the owned tmux; a subsequent normal explicit start
  with a saved control prompt completed the authority initialization. No foreign
  session or manually edited native metadata was used.
