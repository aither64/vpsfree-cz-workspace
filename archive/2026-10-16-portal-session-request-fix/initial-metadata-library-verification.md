# Initial metadata verification

Exact library head5daae414ed9c1a1919242cf87d5b4af681284d0d.

- Focused EnsureInitialMessage regression checks passed before review.
- Independent review at377796eb found one missing protocol corpus entry;5daa adds that exact specimen with unchanged Go code. Coverage-only check passed.
- Full packaged library check passed; initial-metadata-library-package.log/status and initial-metadata-library-check root.
- Native Codex0.163 named metadata-only root test passed in1.112s. It submitted and recovered exactly one matching initial message. See initial-metadata-native.log/status.
- LibraryCI38956713625 succeeded.

Fresh Luna/low verification utility completed without retries or mutations. Its per-phase logs/status are authoritative; no outer batch log/status was created.

The superseded runtime8183559 CI38956329648 failed at the reviewed corpus call-count mismatch (thread/read10 implementation sites vs9 specimens). Failed logs were inspected, and this exact finding is corrected in5daa. Runtime2a4e48ef selects5daa; its separate CI and final consumer/host artifacts remain pending.
