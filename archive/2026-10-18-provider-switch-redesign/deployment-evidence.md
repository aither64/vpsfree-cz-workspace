# Exact reviewed rollout evidence

User direction in the original provider-switch conversation: "deploy it to aitherdev".
Machine: vpsfree:aitherdev. Actions: switch, profile_activate; no reboot.
No integration direction was given.

Runtime 2b96a3f44569fd9f5e5bba01e1c2c94a3f2a8fe8 and codex-web
c064ce09cfcea8d8af6bf676635a53cd823f772c passed independent final review and
exact-head CI. See review-stock-final-result.md, state.md and ci-stock-final.json.

Deployment-only mechanical pins:
- workspace aeb3c2a185be34fa4d206ab3a4da21204331243c -> 0d16eba3513bb84b35b3dfb1cc5172da4b00b9a0: one commit, nested runtime URL and generated lock only.
- configuration 5066331ef1931f81b5e7f149ce893bd85c414f20 -> 7f8d4ec297606b408ad5e1ad51aeff79109ac67a: one generated confctl channel update, lock only.

Semantic pin proof deployment-pin-proof.json confirms the only lock nodes changed
are the runtime and its codex-web dependency. Extension, sibling inputs, input
edges and host/workspace identity remain unchanged. Composition checker passed.
Configuration hooks passed. Each pin stream has one commit, no obsolete pins,
substantive configuration changes, migrations or new supported state boundaries.
Mechanical-content review exemption applies; earlier application review stands.
The exact final configuration embeds its own revision and is built separately.

Native Codex stays stock 0.163.0 with unchanged binary and launch policy.
No shared-daemon restart or live provider change is required by this rollout.
Follow coordinator system-before-profile ordering; retain machine reservation
for review and all four unmerged owned branches. Reconcile original jobs on
uncertain effects; profile recovery stays forward-only.
