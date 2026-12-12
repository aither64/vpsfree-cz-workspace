# Browser attachment synchronization

The second CI failure occurred before any session request or naming inference. The browser diagnostic has phase=create, record=null, no POST /sessions, and only upload-draft creation/limits reads. Playwright timed out waiting for an upload error while no upload was sent. The 404 model-refresh messages also occur in the successful preceding scenarios and are unrelated to the assertion.

The fixture programmatically selected a hidden picker while the real Add attachments control was disabled waiting for limits. The existing upload controller ignores additions before its limits arrive. The source-only harness correction waits for that control to become enabled, matching real interaction. Node syntax and whitespace checks passed. Runtime application code, snapshots, consumer pins and their exact built artifacts remain unchanged at fdb13f8. This is a narrow CI remediation under mandatory review step 9, without new product behavior or migration.

Commit 2c29b8019f35f86563ef9725aba7073533eafe67 is a separate test synchronization fix after the prepared fdb13f8 source; fdb13f8 remains its published ancestor. Exact package acceptance imports the corrected fixture with self and mkPackage bound to immutable fdb13f8, so the runtime under test is the already prepared runtime. CI additionally checks the final branch. No default branch is changed.
