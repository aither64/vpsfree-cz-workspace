# NFS bounded official upstream HTTP evidence

Captured 2026-10-20T20:19:31.279287+00:00. Read-only HTTP; no Git fetch/ref/source mutation.

- https://api.github.com/repos/torvalds/linux/commits/4aeb63d5ac2dba2a474e7b64d60776d9dd1c6cd2: HTTP 200; body SHA256 `f554f17f775d9c2c2a36fbb0042626524cb49b2f0215c96af8ff2dc45004748a`.

Fix `4aeb63d5ac2dba2a474e7b64d60776d9dd1c6cd2`, exact parent `cf616096a0f3a2b60f7d68b6b39674a6867ded9c`.
Author Anna Schumaker, author date 2026-06-30T19:39:45Z; committer date 2026-07-20T15:04:04Z.
Files: 1.
- `fs/nfs/nfs4proc.c`: additions 13, deletions 7, resulting blob `7d98e9a98580ebde1df9c8985be89eeb0f389c22`; diff SHA256 `061d7b4976f869a0f0f1a241d1ed67531b7622cbc137f84e8c092883e206f16d`.

Exact upstream diff is available through the API URL above or https://github.com/torvalds/linux/commit/4aeb63d5ac2dba2a474e7b64d60776d9dd1c6cd2.patch . Its two hunks start at old/new lines 10403/10403 and 10433/10434. It introduces a default EIO return variable, routes failed server activation through client cleanup, routes calldata allocation failure through server then client cleanup, and retains ordinary asynchronous task-return handling. It identifies the earlier client-pin commit 576acc259146 in its Fixes trailer. It is the direct child of the server-pin fix, not an independently invented downstream change.

- https://api.github.com/repos/torvalds/linux/commits/master: HTTP 200; body SHA256 `16ea175eb568ab03e163a651fd890e247ddd526f666753e29ab09c10359cfbdd`.
  Resolved `master` to `f47d223627f80cb7a1eb14c585fe6cb35de5e984`, committed 2026-10-20T07:03:21Z.
- https://raw.githubusercontent.com/torvalds/linux/f47d223627f80cb7a1eb14c585fe6cb35de5e984/fs/nfs/nfs4proc.c: HTTP 200; body SHA256 `d9e1a5a2c23bed42c79300e08c976e5da3bb6e7e1f24b1b6763edcc6d82c1b45`.
  Function lines 10445-10499; function SHA256 `284070f888c94651287e362790afdbd69f2393a7042836e31598810a27fec636`.
  Allocation failure reaches the server-deactivation/client-put labels; the upstream correction remains present.
- https://api.github.com/repos/gregkh/linux/commits/linux-6.12.y: HTTP 200; body SHA256 `b06e86d2f7668b78d59897a50e4d3ea7ce0b102ad607de0284cc74f18761ffd8`.
  Resolved `linux-6.12.y` to `7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e`, committed 2026-10-15T09:56:43Z.
- https://raw.githubusercontent.com/gregkh/linux/7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e/fs/nfs/nfs4proc.c: HTTP 200; body SHA256 `bd5ec524c7d1f7fe5f594ec776ef10c1554541c2755f7800e247345ab842542e`.
  Function lines 10611-10657; function SHA256 `ad3699538bf028cc4d323ae988f5b62e9accedb29d4a520f19bd5b16a924f4a4`.
  Allocation failure still immediately returns ENOMEM after both acquisitions; no matching local unwind is present.
- https://api.github.com/repos/gregkh/linux/commits/linux-6.18.y: HTTP 200; body SHA256 `78f69584d397836b3c28877fa37e1e7c8a6c788b3ad1cb7e58e8ba9625e01a0e`.
  Resolved `linux-6.18.y` to `2ff600d29ee478d0a8d46ef8a58afb5e038fe692`, committed 2026-10-15T09:58:20Z.
- https://raw.githubusercontent.com/gregkh/linux/2ff600d29ee478d0a8d46ef8a58afb5e038fe692/fs/nfs/nfs4proc.c: HTTP 200; body SHA256 `9f17a676559be9a50cbf3fbae328176a3a077d4b79ef4462e1f5ea312b1f2e03`.
  Function lines 10660-10707; function SHA256 `c39c311f8933873ea04b916260418130ea39ec786f6ddccae5522762ea954ef6`.
  Allocation failure still immediately returns ENOMEM after both acquisitions; no matching local unwind is present.

## Search scope and access limitations

- Official GitHub commits API for `torvalds/linux`, scoped to `fs/nfs/nfs4proc.c` since 2026-06-25, returned 8 entries in one bounded page with no next-page link; it identified 4aeb63d5 and cf616096. Query: https://api.github.com/repos/torvalds/linux/commits?path=fs/nfs/nfs4proc.c&since=2026-06-25T00%3A00%3A00Z&per_page=100 .
- Earlier bounded web searches: `site.lore.kernel.org "nfs41_free_stateid" "ENOMEM"`; `site.git.kernel.org "FREE_STATEID" "leak"`; `site.kernel.org "nfs41_free_stateid" "allocation"`. Results were insufficient for attribution; exact official API/source reads above supplied it. Unrelated NFS-server FREE_STATEID CVE search hits were not treated as evidence of this client bug.
- Browser-tool opens of the kernel.org commit page and GitHub commit page/API failed (inaccessible/timeout); direct read-only HTTPS requests to official GitHub API/raw source succeeded with the statuses recorded above.
- This establishes presence in the pinned mainline and absence of its local unwind in the two checked stable tips. It does not establish absence from all stable queues, mailing-list submissions or vendor trees. No such exhaustive claim is made. Recheck current tips/queues before a future submission.
- Stable submission options were read from the exact local .113 `Documentation/process/stable-kernel-rules.rst`: request pickup of an existing mainline fix or submit an explicitly adapted equivalent, after testing; consider affected newer maintained stable series. No email/submission was sent.
