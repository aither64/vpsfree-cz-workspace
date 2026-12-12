New exact repair head CI 39066641460 failed in WorkspaceHostTest#test_normal_switch_still_refuses_journal_then_succeeds_after_recovery (archive_recovery_test.rb:400). Focused local reproduction fails deterministically; investigating diagnostic before acceptance. This is separate from original unrelated timing CI limitation. Full CI failed logs retained in reporting-runtime-ci-failure.log. No long repair checks begun.

The failure was a test fixture mismatch: archive recovery copied the complete
new runtime contract but its mocked registration plan still contained only
agents.* argv. Retaining the truthful full contract and generating the owned
reporting argv for that fixture fixed the regression. Focused test passed 1/5;
source is folded into reporting commit 1ee4a8c. Earlier diagnostic that removed
the optional capability invalidated that fixture's strict archive-recovery
contract, so was replaced before final review. No archive behavior is broadened.
