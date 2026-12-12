# T-F1 health PTY helper admission

SOURCE_READY. Only `internal/core/health_presentation_linux_test.go` changed, unstaged, on
`64095a280c1d5e9caf3a528d62c82b775877a424`. The helper reads its mode once, accepts exactly `standalone` or
`deployment`, and branches on that admitted mode. Absent, unknown and old `1`
values return before setup. The standalone path still calls actual HealthCheck;
deployment still calls the production RunHealth closure/deployProcess. Both
parent paths and every before-release/progress/raw-log/resize/join assertion
are byte-identical: final file equals exactly the two requested replacements.
No production file/API/framework or other owner source changed here.

Declared environment checks all0: gofmt0.014s, empty gofmt-list0.012s,
whitespace0.009s; core compile-only10.470s; focused deterministic health2.965s.
`checks.json` records exact argv/CWD/environment and separate raw streams.
No actual PTY, helper child, network, Nix, race, product or long test ran.
Prior640 static review is not runtime proof and earlier receipts are unchanged.

`source.json` and `correction.diff` bind the exact file/delta. Final SHA256
`3dd5487e0d45a01e36e5025b3b0a1706e1346407a0b3660777b373fcfd305ae9`; diff SHA256 `0472b48929de650fb3412eb67e02ff6b1341849d59962d2c093887cf2811ab5b`.
Root owns ordinary folding into c696184, hooks/history and monitored PTY
acceptance after all fixes are committed. No staging/commit/ref action here.
Current/env/native/live saved implementer2 Sol/xhigh/workspace_write verified.
Session remains open:
https://vpsfree-cz.workspace.aitherdev.int.vpsfree.cz/2026-10-09-evaluate-confctl-rewrite-language/
