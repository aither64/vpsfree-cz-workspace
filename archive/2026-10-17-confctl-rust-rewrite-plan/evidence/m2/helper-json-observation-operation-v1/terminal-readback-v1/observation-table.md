# JSON7 recorded observations

This is the retained seven-pair table for later policy disposition. All seven
original probes returned native1; all seven candidate libtests returned native0.
Both adapters report success:false for every input. No expectation was promoted.

| Case | Body bytes | Original probe error_primary | Candidate coordinates |
| --- | ---: | --- | --- |
| bad-object-observed | 4 | expected object key, got 'bad' at line 1 column 2 | 1:2 |
| empty | 0 | unexpected end of input at line 1 column 1 | 1:0 |
| whitespace-only | 4 | unexpected end of input at line 2 column 1 | 2:0 |
| eof-after-object-open | 1 | expected object key, got EOF at line 1 column 2 | 1:1 |
| truncated-literal | 16 | unexpected token 'tru' at line 1 column 14 | 1:16 |
| multiline | 29 | unexpected character: '}' at line 3 column 5 | 3:5 |
| nonascii | 8 | unexpected character: '}' at line 1 column 8 | 1:8 |

Every candidate adapter primary is `ERROR: Could not parse JSON: invalid JSON
at line {line} column {column}`, using the observed coordinates above. Empty
and whitespace-only retain column0; there is no clamp or policy change.
Original JSON::ParserError traces and original_helper_stderr remain in full
raw receipts; candidate InvalidData remains a distinct adapter diagnostic.

Decoded input bytes match between both adapters for these seven failed inputs.
All fourteen listeners have actual checked socket closure/thread joins and
fourteen recorded requests, with exact request/frame/served-response bindings.
These finite observations supply neither full-helper output nor codec behavior.

The utility supplied no evidenced live global/attempt reads or extent ledger.
Parent terminal reads cover all retained files separately. See
[monitoring assessment](monitoring-coverage-assessment.json) for this material gap.

Full native/adapter data, exact argv/env/cwd, raw paths and hashes are retained in
[observation-table.json](observation-table.json). No source or expectation edits.
