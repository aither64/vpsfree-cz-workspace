**Result: incomplete; both jobs remain in contention waits.** The authoritative status is still at revision 1031:

- Machine job `6109ea54-0dc6-45e1-b6e5-fc58c30ab4cc`: `waiting_resource`, reason `machine_owned` by owner `c7fbd286-e060-419b-b538-6675336ab1ce` (`2026-10-16-update-codex`).
- Profile job `5601d037-1516-47fe-9b98-696d08a9f1a6`: `waiting_dependency`, reason `dependency_pending`.

Neither job has a result yet. I made no changes to the jobs or reservation. The latest full JSON and compact observations are at [deployment-watch-latest.json](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-16-portal-session-request-fix/deployment-watch-latest.json) and [deployment-watch-transitions.jsonl](/home/aither/workspace/ai/vpsfree.cz/work/2026-10-16-portal-session-request-fix/deployment-watch-transitions.jsonl).