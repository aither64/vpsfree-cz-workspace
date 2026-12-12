# Compact preparation retry observation

- Result: passed; current completion marker `compact-deployment-prepare.exit` contains `0`.
- Operation identity: PID/PGID `2001562/2001562`, command `bash /home/aither/workspace/ai/vpsfree.cz/work/2026-10-19-browser-optional-questions/compact-prepare-driver.sh`. The preparation ran from about 13:58:44 UTC until the marker appeared at 14:09:33 UTC on 2026-10-20 (about 10m 49s); observation began at 13:58:54 UTC.
- Tested inventory: [compact-focus-final-inventory.json](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-19-browser-optional-questions/compact-focus-final-inventory.json), SHA-256 `c2c799be4e00cd849eb81b88b41b8e7870aaf9c8da5b9acb5ec1d0bcd3c54c19`.
- Evidence paths:
  - `work/2026-10-19-browser-optional-questions/compact-deployment-prepare.log`
  - `work/2026-10-19-browser-optional-questions/compact-deployment-prepare.exit`
  - `work/2026-10-19-browser-optional-questions/compact-system-prepare.log` and `compact-system-prepare.exit`
  - `work/2026-10-19-browser-optional-questions/compact-profile-prepare.log` and `compact-profile-prepare.exit`
- Exit markers: system `0`; profile `0`; deployment `0`.
- Bounded output: `Preparing system`; system snapshot SHA-256 `324c05b7c409a1243e79f18c63908f091533cb49f3a8404b39bed3b5b340ffc8`; `Preparing profile`; profile snapshot SHA-256 `abf661d21884d4b85665ca03817d2e8683f5bc020860ccef43cf3acad22f342d`. Profile log reports “Codex App Server protocol contract is compatible,” “local semantic observation protocol contract passed,” and compatible Codex `0.163.0`. No failure excerpt was present.
- At completion, the driver PID was no longer running. No still-running preparation operation was observed. No cancellation was taken.
