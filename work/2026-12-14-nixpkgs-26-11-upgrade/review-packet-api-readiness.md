# Review of downstream fixture API readiness

A post-review CI run for the web port failed before browser tests.
In [run 49327740753](https://github.com/vpsfreecz/web/actions/runs/49327740753/attempts/1)
both guests booted and the API returned 172 successful GET responses
after startup. Its new docs app lacked the retired literal
“API description”. The web nginx and PHP-FPM units started. The same
copied fixture readiness check exists in status, Terraform and IRC.
See the exact shared boundary in [design.md](design.md). The source
match is vpsAdmin a2c7a56f tests/runner/extensions/vpsadmin_services.rb.

Review the new deltas against their independently reviewed branch
history ([web](review-packet-web-templates.md),
[status](review-packet-status.md), [Terraform](review-packet-terraform.md),
[IRC](review-packet-irc.md)). The original pins, application/service
source, API protocol and migrations are unchanged. Existing candidate
history is published and retained. The final correction phase keeps
one test-fixture commit per project, with no intermediate releases or
production effects. Confirm that each current scope and full series
preserve the same logical pin streams and migration inventory.

| Project | Prior reviewed head | Current correction |
| --- | --- | --- |
| web | ce2ad89cb6a6cfab88c1a3104454120ad179e46b | b6dc90da30b3ef87b7f16a704b381a68dfef7487 tests: probe the vpsAdmin version discovery endpoint |
| vpsf-status | e39eeb732c058412cf99dcc8b37e6f7a094aa089 | 9df3f22bb4e19ab28abef24a21f60a20e5f886c8 Check API version discovery before starting status tests |
| vpsfree-irc-bot | 266ddf93425f9c8d0d4bbbea5f2e7b31aa36039a | 9fceb771017000c14848583b3c34097af1c3ff88 Check API version discovery from both IRC test guests |
| terraform-provider-vpsadmin | b7a363509eae37f221cce64cc97664fb54c587a8 | 74df1d16fe5cf7f9b14aea090576437f023123df tests: probe the vpsAdmin version discovery endpoint |

Use their original bases in the packets. Worktrees are
`worktrees/2026-12-14-nixpkgs-26-11-upgrade/<repo>`. W and F stayed within their copied helper.
Use unauthenticated OPTIONS /?describe=versions with JSON content,
status true and nonempty string default in versions array. Preserve
runner errors and retry deadlines. W reused the upstream method
byte-for-byte. F preserves the existing diagnostic GET outside this
readiness predicate. F and I's obsolete VM runs were canceled while
still queued. T's previous run was already active and retained for
failure evidence. Existing CI path filtering determines how the
corrected VM uses runner capacity. No new runtime service, dependencies
or compatibility library. Existing project fixture docs still apply.

W quick checks: exact helper mock with stale real HTML, arbitrary
malformed/incorrect responses and positive case, fixed timeout and
runner error; Ruby/Nix parse, diff, locked metadata, actual test
discovery and pinned PHP validator. F quick checks: same protocol
and timeout cases including transient recovery and no extra expiry
request; Ruby parse/diff and ordinary Lefthook i18n hook. Existing
signed guest kernel/cache evidence remains valid for the unchanged
fixture boot graph. One corrected VM run on each exact head after
review. Medium risk in test harness behavior, no app code. Relevant
lanes general, architecture, scope and risk.

I also changes the runner and generated test to share the same probe.
Default machine is the services guest at 600s. Its second call explicitly
uses the IRC guest after the address waits with the original 120s network
deadline. Hooks, Ruby/Nix syntax, generated script parse and actual
plan, protocol shape/deadline/exception/routing mocks passed. Package
and app code stay the same as the fully qualified earlier native build.
Exact plan retains the same cache-qualified kernel inputs.

T changes only its existing helper method and preserves its own timeout
arithmetic and message. Focused exact-method mock passed all ten responses,
decreasing request budget, deadline and runner propagation. Ruby and fixture
Nix parse, exact locked graph, whitespace and workflows/default fixture
discovery passed. Earlier T attempt was in progress and did not yet supply
failure evidence when the independently proven duplicate was corrected.
