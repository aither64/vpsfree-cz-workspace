# Additive note: normal-owner prose amend and local SDK retention

Message ID: imp2-history-prose-sdk-9bb31614-51be-448b-8435-4db003c2360c

The [8529 history refresh](delivery-main-history-refresh-8529dc7-implementer2-v1.md)
and its JSON, plus both original49-commit inventory files, remain unchanged.
This note records only the lead's new boundary; it does not rebuild that inventory.

MAIN endpoint supplied by lead is now
`1aef3f54768f59637bfc2e79369906f762905ea2`, tree
`7b0bc1905a5bb8a4ff64cb97dcad09e921790a38`. It replaces the normal-owner
`8529dc7bd047a7e47463863a61228a902022bf66` commit by ordinary amendment:
both have sole parent `7c67d980cd136b9b397ef4a13e8cff7996ae54aa` and the same
message. This is still57 commits from cc40679, not a58th sequential commit.

Exact tree difference is one0644 path, docs/compatibility/fixtures.md, one line
replaced. Blob `aaa7cd794d4bf1cf472da7b71c8c947cffad6790` becomes
`3079c3c0761700b7a8e89da4746e93e6f7af139f`. The sentence now assigns external
site executables to the configuration repository instead of naming removed
root site/ code. No application source, package behavior or fixture data changed.
Map this prose to the final normal-owner/docs composition; the earlier stale-site
wording candidate is resolved at this endpoint. Other pending wording candidates
are not implicitly resolved by this note.

Read-only show-ref confirms the exact **local** retained ref:

`refs/heads/retained/2026-10-09-evaluate-confctl-rewrite-language/public-sdk-719363d`
→ `719363dbce6d360db0eccbab6a694e026015d0c4`.

This supersedes the8529 observation that no ref pointed exactly at SDK719.
The lead created it; this inventory task made no ref change. It is **not yet
published**, per lead. Lead retains publication before or atomically with
replacing the sole public feature lineage; local reachability alone is not a
remote pseudo-version/public retention proof. No fetch or remote query occurred.

No reconstruction or ref movement to MAIN is selected. Later prompt, CI and
installed-fixture edits are active in three isolated roots from1aef, per lead;
their WIP was not inspected or included. The final assembly target remains later.
The prior chronological fold/dependency/migration map remains preparatory and
will need an additive refresh at that final exact source. No source readiness,
independent review, installed acceptance or publication claim is added here.

Raw headers/diff/ref/tree argv, native0 statuses and separate stdout/stderr:
`/tmp/2026-10-09-confctl-main-history-refresh-implementer2-v1/commands/normal-prose-amend-headers/`,
`normal-prose-amend-diff/`, `local-sdk-retention-ref/`, `normal-prose-amend-tree/`.

Current/env/native session binding verified. No project source/index/ref/history
mutation, tests, builds, commits, worktree operation or lifecycle action performed.
Only this additive note and owned /tmp receipts were written. Session open.

https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
