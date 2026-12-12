# Settled reconstruction evidence

The final inventory, 18 checkpoint identities/summaries and review acceptance
remain directly readable here. Raw command streams, command receipts, stopped
attempts and root helper scripts were compacted after independent review into
`checkpoint-raw-receipts.tar.gz`. `raw-receipt-relocation.json` maps every original
path to its exact archive member, mode, size and SHA256. Every member was read
back and verified before removing the loose file. Historical report paths under
this directory resolve through that manifest; no failed command was relabelled.
Read members directly or extract only the small files needed.

Canonical source, commits, refs, the original recipe archive and active CI or
configuration work were untouched. The final full base-to-head patch remains
separately compressed as `final-unit-series.diff.gz`. No reconstruction cache
or VM disk remains.
