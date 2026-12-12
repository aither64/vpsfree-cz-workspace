# Read-only live catalog diagnosis

External supervisor independently confirmed live portal PID1905879 and selected
profile061hnss1, GET portal.sock digestbd3278a2 matching that installed catalog.
The predecessor preparation.js freezes a request before POST, throws on stale409,
then reload/GET404 replays the same old digest indefinitely. This corroborates
reporting-live-catalog-socket-observation.json.

The final reviewed runtime679273d5 already repairs this exact path. It unlocks
only an exact structured preacceptance rejection matching request ID and submitted
digest, emitted before any receipt/upload claim. Text, settings, upload scope and
selected-file storage remain. Ambiguous acceptance, generic409 and GET404 retain
exact-byte recovery. Existing retained identity tests remain; new positive
recovery checks passed in the concrete browser suite26.2s.

The code is not live while original profile jobf5b8b81c awaits natural idle
recovery. No additional source change is justified by this matching diagnosis.
Actual browser fresh creation and stale-saved-draft recovery must pass after
cutover before conditional integration; native CLI-only creation is insufficient.
Background continuation pickup is verified, original job/claim/reservation held.
