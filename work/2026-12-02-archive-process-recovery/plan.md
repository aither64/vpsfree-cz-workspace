# Archive process recovery

Resolve failed workspace portal archive processes, identify root causes, fix and verify the underlying bugs, and finish the original archives. The user explicitly authorizes operator access, deployment of aitherdev through vpsfree-cz-configuration, merging completed changes, and releasing aitherdev afterward.

## Scope and approach

Inspect portal receipts, lifecycle journals, selected runtime, and actual filesystem/runtime effects before retrying. Preserve original operation identities, evidence and unrelated work. Prefer supported recovery; when broken, use proportionate administrative recovery with backups and writer exclusion. Do not fabricate completion or integration evidence.

Expected repositories: dev-workspace (runtime), workspace (runtime composition), vpsfree-cz-configuration (matching host selection if required). Confirm scope from failures. Integration authorization applies to their default master branches for this repair.

Preserve persisted formats and predecessor recovery contracts. Avoid schema changes unless evidence requires them. Deploy a reviewed compatible candidate, reconcile existing journals, verify portal and conversations, merge the complete deployed lineage and release the machine only after effects settle.

## Verification and documentation

Record a design and verification brief after diagnosis. Add focused regression checks for demonstrated failures, run quick checks, commit and independently review, then run appropriate integration checks and deployment verification. Runtime behavior/recovery documentation belongs in dev-workspace; host procedures belong in configuration. Keep incident evidence and exact rollout revisions here. Readers are runtime maintainers and workspace operators.
