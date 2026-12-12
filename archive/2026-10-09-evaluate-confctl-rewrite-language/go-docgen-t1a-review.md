# T1a independent committed-unit review

Retained reviewer1 (gpt-6-astra/xhigh/read_only) reviewed all four lanes and the
complete two-commit bbde13f..dfcec00 unit. Three Important findings and one
Advisory; no full-product readiness or backend approval. Complete native report
was delivered in the lead conversation.

| Finding | Severity / lanes | Source issue and disposition |
| --- | --- | --- |
| T1A-F1 | Important; general, risk, shared-provider architecture | strconv.Quote emits Go-only control escapes which Nix drops/changes, affecting values and keys. Design one Nix-semantic encoder, explicit NUL boundary and finite roundtrips; coordinate intentional SDK scalar changes. |
| T1A-F2 | Important; general, risk | Negative list entries need grouping; exponent-only JSON tokens need decimal FLOAT syntax. Preserve precision without float64 rounding and document lexical-policy exceptions. |
| T1A-F3 | Important; general, risk | Ordinary alphabetic key regex admits reserved Nix words. Quote the whole private-mode map for actual reserved names, preserving default quoted policy; choose or deliberately from grammar. |
| T1A-A1 | Advisory; general, scope | T1b must adjust md2man indentation/multiline spans for real Pandoc definitions/fences and verify rendered structure; current synthetic golden is not backend proof. |

References: shared extension.go417/426–442/454–497; docgen/options.go26–27,
306–318 and markdown.go82–91; README35–39. Retained Nix2.34.8 lexer.l11287B
SHA256 d99728c459b66439292bbbc7774865c5d3586bf38e3e0bbd6184cf540dfa007b
and parser.y24197B SHA256
1d015ecd5362288568cdfdf82fd97c9d5361c61001a3717a25eda2c693dc0e25
establish the cited escape/number/list/key grammar. No Nix was executed by review.

Lead accepts fixes for F1–F3 and assigned architect0 a small correction brief;
imp2 remains the shared formatter owner, imp5 owns docgen integration/docs.
One serializer remains; ordinary SDK key policy stays quoted, while scalar/list
corrections may intentionally change invalid prior output. No claim that those
bytes are unchanged. Reuse reviewer1 for affected general/risk and any materially
affected architecture lanes after committed fixes/quick checks; do not rerun
unaffected scope work automatically. T1b backend work retains A1 as explicit
acceptance work. Longer Nix/backend/package integration waits for reconciliation.

Other conclusions: authoritative Registry.Help, source selection/grouping/
presence/raw-expression/entity rules and explicit date/version are appropriate.
The fixed writer preserves render-before-open and actual alias/residue effects.
Distinct G1 render-after-open writer is justified. SDK/service owner chain and
configuration pins at719363/0c557149 inspected; no extra architecture/scope issue.

History: shared prerequisite177899d (content-identical b14e461 with provenance)
then docgen dfcec00 are coherent. No obsolete unit history, repeated update
streams or migrations. Integrate the formatter once, then T1a source. Complete
inherited rewrite history still needs final review.

Reviewer independently matched clean head,15 source hashes and12860B handoff/
64914B diff, checked read-only formatting/whitespace and inspected quick/hook
receipts. Tests were not repeated under read-only access. Exact native current
turn01a13745-0af5-7d11-bf3c-6e97365ebc00/thread
01a131f4-0f03-7743-9f70-3bd83289294f confirms Astra/xhigh/read-only/never and
the exact tracking CWD; parent independently projected only safe metadata fields.

Real Nix value/key roundtrips, backend/package/manual install, consumer runtime,
publication and whole-rewrite acceptance remain pending. Historical fixtures and
normalizers are unchanged; no execution, mutation, nested review or lifecycle
action occurred during review.
