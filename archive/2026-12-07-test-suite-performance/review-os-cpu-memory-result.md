# CPU-view local RAM candidate: independent affected review

Reviewer0, retained gpt-6.1-sol/xhigh/read-only, reviewed committed
`9783ab9dafae103d6df34a2f3b02709f2df6c366` →
`fae5143d9f842e938c10dd92f0d3d88afc6a4d3e`, tree
`93cb17e5f68fdc9cf3ef8bb3a253d0dce51ef2d9`.
All four mandatory review lanes applied; conservative HIGH risk due to guest
resource behavior. Blocking: none. Important: none. Advisory: none.

Accepted to proceed to focused runtime validation. The one-file +5/−1 change
uses existing local `extraConfig` to set each of the two guests to4096MiB.
Both kernel roles,8CPUs each, topology/128-possible-CPU override, one script,
165 example identities, deadlines and cleanup remain. Actual machine settings
drive admission accounting:2VMs/16CPUs,8192MiB RAM/shm and4096MiB maximum VM.
No shared/global default, ZFS policy, runner framework or consumer change.

The reviewer inspected the checker, metadata/config summaries, actual evaluator
registration proof and hook logs, without rerunning them. Managed evaluation
`6cc80b197c664d59b603a1dc1d41e06c` passed0/84.1s, session45231/all joined:
173total/107CI parents/299scripts, other172records identical. All165 full
example names match retained9783. Normal hooks passed. See
[implementation evidence](implementation-os-tests.md).

Full series fromf2b3 is078164c4,b6e54a56,d1ef52fb,9783ab9d,fae5143d9.
Prior independent conclusions cover unchanged firstfour commits. Full committed
diff125files+421/−1135. Rejected split e91/routing95 remain outside delivery.
No obsolete branch approach, WIP chain, migrations or repeated dependency/pin
streams. Consumer72d2/providerd1 remains unaffected. Product documentation needs
no change for these local overrides; rationale and validation limits belong in
the owning fixture, commit and session evidence. No recovery guidance removed.

4096MiB is an unvalidated candidate, not an established safe floor or promised
speedup. Required runtime: both boots/tank/container setup, all165assertions,
cleanup and no observed OOM/kernel failure. Keep the normal profile/deadlines;
stop unexpected local kernel builds. Reduced cache can slow the guests. A pass
qualifies only that launch, not full-concurrency reliability. Original9783 full
failure and focused syslog pass retain their original limits.

Disjoint uncommitted NFS edits were explicitly excluded from this review.
Combined validation awaits that package's commit, quick checks and independent
affected review. No tests/builds/VM/API/SSH/writes/publication/lifecycle actions
were performed by the reviewer. No merge/deployment approval follows.
