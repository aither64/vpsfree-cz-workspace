**Accept all four mappings as `reviewed_change` for `refs/heads/master`. No new findings.** This supplements the accepted general and risk/compatibility review.

| Repository | From | To | Decision |
|---|---|---|---|
| codex-web | `9a8c5fd675fafee8e562cb12e43256bc04727fdc` | `738b064a564d4f0050c676a742996cbe7680519c` | Accept |
| dev-workspace | `1395387ff02729256ba52cc7c9ded74397cbe1a6` | `74ff349efc9238922a63a47af815504c305c9838` | Accept |
| dev-workspace | `d68f88aa6ffdf99e6929a29c0d9ad2531a19936a` | `74ff349efc9238922a63a47af815504c305c9838` | Accept |
| dev-workspace | `6865e00bd91457ff5b84a568ab25572295484ff2` | `74ff349efc9238922a63a47af815504c305c9838` | Accept |

Both bases are `c064ce09cfcea8d8af6bf676635a53cd823f772c` for the helper mapping and `ea3f9d36397e8c2c846bd456e51385d73a3a358a` for each runtime mapping. I independently regenerated all four range-diffs; they match the saved evidence exactly. Each source is a nonancestor of its replacement and remains reachable through retained local and origin-tracking refs. Final helper/runtime heads are unchanged.

- **Helper mapping:** the first three patches are unchanged. The amended UI patch contains the already-reviewed defaults/navigation changes. Schema-1 drafts, explicit choices, answers, exact attempt IDs and saved envelopes remain supported.
- **Runtime `1395387f` mapping:** archive recovery is patch-identical. Original question integration loses only the relocated dependency selections. The added naming and compact UI behavior has already received substantive review and subsequent verification; saved preparation identities and retry contracts remain compatible.
- **Runtime `d68f88aa` mapping:** archive recovery and naming patches are identical. Consolidation and the reviewed UI/helper updates preserve their supported deployed-state behavior.
- **Runtime `6865e00b` mapping:** original integration, archive recovery and naming patches are identical. Remaining changes are the accepted navigation/defaults update and matching dependencies.

The reservation contains eight applied records. The old runtime revisions occur in records 1–6; final runtime deployment follows in records 7–8. The old helper occurs in record 6 and its replacement in record 8. Final deployment attempts match the live-verification record, and all five recorded live asset hashes match the exact committed source bytes.

Retained evidence records successful rendered-browser, helper/runtime package and exact-head CI checks. No additional implementation review or test run is required for this supplement.

**No migrations.** No database, browser-schema, preparation-record, archive-journal, cleanup-sidecar or native-protocol migration lineage is lost. The accepted collapsed-bar focus advisory remains unchanged.

This acceptance covers these exact handwritten-source mappings. Separate workspace/configuration pin certification remains the installed generated-pin certifier’s responsibility. It does not establish merge completion or release the reservation.

No operations, tests, agents or mutations were launched. I returned the report here for parent capture; higher-priority read-only instructions prevent writing `merge-lineage-review.md`.