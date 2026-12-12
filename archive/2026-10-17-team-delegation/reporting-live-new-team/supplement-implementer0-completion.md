Completed exactly two sequential native reporting calls. Both returned `isError: false` and identical delivery identities; neither returned an explicit duplicate/reused status.

Call 1 raw receipt:

```json
{"content":[{"type":"text","text":"Report sent to lead. Receipt: {\"turnId\":\"01a14c33-28cb-7643-bf38-dce4f4dd5b6c\",\"clientUserMessageId\":\"3d56d0c2-4fc4-49b9-9d74-ab917f734296\",\"steered\":true}"}],"isError":false}
```

Call 2 raw receipt:

```json
{"content":[{"type":"text","text":"Report sent to lead. Receipt: {\"turnId\":\"01a14c33-28cb-7643-bf38-dce4f4dd5b6c\",\"clientUserMessageId\":\"3d56d0c2-4fc4-49b9-9d74-ab917f734296\",\"steered\":true}"}],"isError":false}
```

No other tools, commands, reads, writes, or fallback were used in this supplemental task.
