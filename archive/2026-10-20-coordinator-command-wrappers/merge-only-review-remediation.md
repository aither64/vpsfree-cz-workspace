# Final review remediation

M1 accepted: lead/member bindings now use the one CoordinationInstructions constant. Both policy tests prove the narrow scope and preserved saved role suffixes. Focused Go workspacecodex/teamruntime suites pass (about 6.7s each). No new policy refresh registry or session migration.

M2 accepted: generic and workspace instructions explicitly require repository claim first, then a nonblocking attempt at dev-session-tracking.lock for shared-master integration. If busy, release the claim before waiting/retrying. Hold both through final validation/merge/hooks/push/proof, preserving unrelated dirty/index state. Independent tracking still uses only its short lock. Added disposable barrier fixture proves a tracking writer cannot commit during that sequence while a different feature publishes, and a busy tracking lock does not retain merge ownership. Claims suite passes 24 cases / 128 assertions.

Both corrections follow the review's requested narrow design and are verified directly under mandatory review step 9; no confirmation-only reviewer rerun. Final source/history/pins will be bound in merge-only-final-inventory.json. Consumer pins are regenerated and consolidated to one final selection each; no deployed source or merged history rewritten. The original report and reviewed inventory remain unchanged.
