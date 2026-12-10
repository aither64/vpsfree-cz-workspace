# Prepared lead-only integration commands (not executed by implementer1)

Source: f07dfccace52119c46da1981bddf4d8777692a1c / 825d4aed03b96e7bbd0067bd2993c748188d0b6f.
Detached target: df9ccc94642bc9daa5942624403e30e989c4b617 / 36b09d95d294bb45273b2462798841cae52da3d0.
Normal precommit hooks passed. Installed post-merge hook/trust preflight passed;
source/target .overcommit.yml both SHA25694ef6446fbb985c77838135a064548e41243afee72f3c2cfd3f8eb01d3b09261.

Enter the declared, already prepared source environment BEFORE acquiring a claim:

```sh
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos
nix develop --offline --command bash
cd /home/aither/workspace/ai/vpsfree.cz/worktrees/2026-12-07-test-suite-performance/vpsadminos-staging-target-20261209
```

Lead owns affected review/readiness acceptance and the short vpsadminos claim.
Under that held claim, recheck current remote staging against df9ccc94642bc9daa5942624403e30e989c4b617,
exact source head, target cleanliness and ancestry. If remote moved, release and
reconcile outside claim. The following ordinary commands are separate so actual
merge/hook output can be inspected before pushing:

```sh
git merge --ff-only f07dfccace52119c46da1981bddf4d8777692a1c
# Inspect actual hook output: Git may exit zero after a failed post-merge hook.
git push origin HEAD:refs/heads/staging
```

Canonical SSH origin is git@github.com:vpsfreecz/vpsadminos.git. Prove the remote
ref and release immediately before records/CI. No worktree/ref removal or service
cleanup is authorized. The target/default has not been advanced by preparation.
No merge, claim or push command was executed by this package.
