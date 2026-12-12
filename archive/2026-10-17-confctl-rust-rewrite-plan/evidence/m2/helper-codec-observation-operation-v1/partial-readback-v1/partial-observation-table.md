# Codec operation partial observations

Partial retained data only:7complete index pairs, one infrastructure-failed
original side,69unstarted sides. No complete codec42 result or policy verdict.

| Mode/case | Original native / adapter | Candidate native / adapter | State |
| --- | --- | --- | --- |
| index/identity | 0 / true | 0 / true | observed-pair |
| index/gzip | 0 / true | 0 / true | observed-pair |
| index/deflate | 0 / true | 0 / true | observed-pair |
| index/gzip-chunked | 0 / true | 0 / true | observed-pair |
| index/deflate-chunked | 0 / true | 0 / true | observed-pair |
| index/x-gzip | 0 / true | 0 / true | observed-pair |
| index/mixed-case | 0 / true | 0 / true | observed-pair |
| index/range-bypass | 1 / unknown (no receipt) | unstarted / unknown | interrupted |
| index/unsupported-whole-header | unstarted / unknown | unstarted / unknown | unstarted |
| index/gzip-label-zlib-envelope | unstarted / unknown | unstarted / unknown | unstarted |
| index/deflate-label-gzip-envelope | unstarted / unknown | unstarted / unknown | unstarted |
| index/gzip-empty-wire | unstarted / unknown | unstarted / unknown | unstarted |
| index/gzip-empty-member | unstarted / unknown | unstarted / unknown | unstarted |
| index/gzip-corrupt | unstarted / unknown | unstarted / unknown | unstarted |
| index/gzip-truncated | unstarted / unknown | unstarted / unknown | unstarted |
| index/gzip-trailing | unstarted / unknown | unstarted / unknown | unstarted |
| index/gzip-two-members | unstarted / unknown | unstarted / unknown | unstarted |
| index/gzip-corrupt-second | unstarted / unknown | unstarted / unknown | unstarted |
| index/zlib-trailing | unstarted / unknown | unstarted / unknown | unstarted |
| index/http-short-length | unstarted / unknown | unstarted / unknown | unstarted |
| index/http-short-chunk | unstarted / unknown | unstarted / unknown | unstarted |
| body/identity | unstarted / unknown | unstarted / unknown | unstarted |
| body/gzip | unstarted / unknown | unstarted / unknown | unstarted |
| body/deflate | unstarted / unknown | unstarted / unknown | unstarted |
| body/gzip-chunked | unstarted / unknown | unstarted / unknown | unstarted |
| body/deflate-chunked | unstarted / unknown | unstarted / unknown | unstarted |
| body/x-gzip | unstarted / unknown | unstarted / unknown | unstarted |
| body/mixed-case | unstarted / unknown | unstarted / unknown | unstarted |
| body/range-bypass | unstarted / unknown | unstarted / unknown | unstarted |
| body/unsupported-whole-header | unstarted / unknown | unstarted / unknown | unstarted |
| body/gzip-label-zlib-envelope | unstarted / unknown | unstarted / unknown | unstarted |
| body/deflate-label-gzip-envelope | unstarted / unknown | unstarted / unknown | unstarted |
| body/gzip-empty-wire | unstarted / unknown | unstarted / unknown | unstarted |
| body/gzip-empty-member | unstarted / unknown | unstarted / unknown | unstarted |
| body/gzip-corrupt | unstarted / unknown | unstarted / unknown | unstarted |
| body/gzip-truncated | unstarted / unknown | unstarted / unknown | unstarted |
| body/gzip-trailing | unstarted / unknown | unstarted / unknown | unstarted |
| body/gzip-two-members | unstarted / unknown | unstarted / unknown | unstarted |
| body/gzip-corrupt-second | unstarted / unknown | unstarted / unknown | unstarted |
| body/zlib-trailing | unstarted / unknown | unstarted / unknown | unstarted |
| body/http-short-length | unstarted / unknown | unstarted / unknown | unstarted |
| body/http-short-chunk | unstarted / unknown | unstarted / unknown | unstarted |

index/range-bypass original stderr retains JSON::GeneratorError from the
unchanged probe JSON.pretty_generate path. Raw stdout is empty; no adapter
payload was captured. Driver JSONDecodeError is infrastructure failure, not a
codec policy result. Candidate side and all later children were not launched.

Native driver1/status256 is retained separately from CLI0. The wrapper entered
HOLD; its native terminal/reap is unknown. Exact-PID /proc ENOENT is metadata
only. No toolhandle61535 was transferred or reused.

See [full data](partial-observation-table.json) and
[monitoring/custody assessment](monitoring-and-custody-assessment.json).
No expectation/filtering/policy promotion, replay or recovery was performed.
