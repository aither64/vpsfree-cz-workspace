# Availability review remediation

Authoritative all-lane follow-up: claims-availability-review-result.md at runtime
63f08f42, workspace c081c5ee and configuration 36e4d181. The reviewer accepted
naming fallback, scope, complete histories, final pin streams and no migrations.
R5 identified two missing users of the replacement payload guard.

Both requested corrections are folded into collection commit 721beab7; final
runtime is fda9db07ee7a1eadf92527d0221fc09a3139c681. Candidate source retention,
artifact/root publication and snapshot registration share the preparation guard
through prepare_candidate_snapshot. The candidate entry calls that helper under
its original exact generation/session admission and source/owner checks. Legacy
Engine#claim takes the same shared guard nonblockingly and returns no grants while
collection owns it, leaving ordinary scheduler retries in control.

Focused reproduction pauses an actual collector at Git removal after its last
resource check. A retained queued legacy job cannot obtain an attempt, and
candidate publication cannot reach source retention. After deletion finishes,
the candidate reuses/recreates the exact source, publishes a valid snapshot and
root, and the retained job can obtain its original eligible grant. Host collection
still permits concurrent shared session admission and excludes preparation and
package activation. This exercises the actual deletion window cited in R5.

Checks after the correction: claims 21 tests / 99 assertions; host collection,
candidate concurrency, original candidate forward recovery, reservation completion
and large-snapshot admission 5 / 41. The new concurrency pair alone passes 2 / 12.
Whitespace check passes. The naming tree is unchanged from the reviewed source.

Other publication entry points were inspected: ordinary coordinator preparation
and direct profile-artifact preparation hold the guard; integration-owned
refresh/source publication is protected by its driver lock, which collection
tries without waiting; bootstrap publication holds exclusive generation admission.
Candidate recovery reads its existing artifact and original held reservation;
its subsequent activation retains exclusive transition admission. No new format,
public interface, adapter or executor is added.

This is a direct correction requested by R5 within the reviewed exclusion design.
Mandatory review step 9 calls for focused verification, not a confirmation-only
review rerun. Final pin streams will be regenerated mechanically and consolidated
before longer verification. The original reports and reviewed revisions remain
retained; no default-branch integration is authorized.
