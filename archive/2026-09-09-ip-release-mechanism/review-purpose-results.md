# Purpose eligibility follow-up review

All Blocking and Important findings are addressed in published vpsAdmin
`e305efe2d223b6371842c3ec1c2a6d3422148442`. The final local Networking/DNS
browser integration passed, as did API Specs and the exact-pin KB checks.
The dev update and live admin/member checks passed with ownership, quota and
campaign data preserved. Full hosted integration CI was superseded by the later campaign-closure
revision; [state.md](state.md) records current verification and deployment.

## Initial review and remediation

Reviewed vpsAdmin0cb73e739..039ee3b6f and KB13fdab02..e550be8f.
High risk: public filtering and upgrade/rollback documentation. Four fresh
standalone Codex exec reviewers used gpt-6-astra/xhigh with read-only sandboxes.
Native spawn was refused by the agent thread limit. No reviewer reused an old
context or launched nested agents. General:01a0aeed-8ae2-7ac3-b508-3b0955604ad1;
architecture:01a0aeed-90ca-7d61-9fc6-32c66e60a1fa. Exact transcripts remain under
/tmp/ip-release-purpose-review-*.log; curated results are below.

General found no findings, noted the missing non-VPS browser case. Architecture,
risk and scope independently reported one Important issue: any-purpose networks
can contain export interfaces; NetworkInterface.Show inner-joined VPSes, and PHP
resolves a null VPS association before the proposed fallback. This can break
Networking/DNS lists. Reviewers reproduced PHP UnresolvedArguments. No other
findings in filtering, docs placement, preserved operational requirements or pins.

The initial remediation was to permit read-only interface details to the VPS/export
owner or admin, retain VPS-only Index/Update, guard vps_id before PHP association
resolution, suppress inapplicable VPS controls, and add API ownership/expansion
and browser coverage. This included checking HostIpAddress-to-IpAddress
association visibility for unowned export allocations. Architecture/risk
reruns were required for the newly explicit read boundary after quick checks.
Long local integration and cluster deployment had not started at this point.


The final five export-interface cases pass (seed12105,1m17s) after permitting
includes metadata in member IpAddress/HostIpAddress Index whitelists. The full
first run's other34 examples passed; its failed nested-expansion case and the
new unowned-allocation association case are both covered by the final rerun.
Direct IP Show/Index still hide unowned export allocations from members; only
already-authorized host associations expand their allocation metadata.
Existing VPS interface listing/update and foreign/support restrictions pass.
PHP96/398, JS syntax, Ruby lint and commit hooks passed before long integration.


Focused architecture and risk reruns on 039ee3b6f..5eb8e9bb6 completed using
fresh standalone Astra/xhigh read-only reviewers. Risk found no findings.
Architecture found one Important omission: HostIpAddress.Show did not honor
includes, so the PTR form for an unowned export allocation still attempted a
forbidden direct IpAddress.Show. The direct remediation uses with_includes on
the existing authorized scope; it changes no visibility policy. Existing API
coverage now exercises owner/admin Show expansion and foreign-owner rejection;
the browser case opens both owned and unowned export PTR forms.

The focused API case passes (1/0, seed7846, 35.36s), Ruby lint passes (2 files),
and the browser change is a call to the existing helper. No additional reviewer
rerun is needed for this narrow implementation of the reported fix. All
Blocking/Important findings are addressed before browser integration. Exact
final commits are recorded in state.md after autosquash.
