Parent self-inspection while review runs: please check app.js limits behavior
when a session page has observedActiveProvider=openai, the provider dialog is
changed to Workspace default, and the inherited session then changes to pool.
The preview callback intentionally ignores catalog.active when catalog.session
is not the page slug. createCodexLimitsReader's acceptSnapshot still rejects the
new effective pool, and onMismatch refreshes only the selected preview scope.
That appears able to loop rather than refreshing the page-session identity.
A focused browser regression is likely needed. No edits made during review.
