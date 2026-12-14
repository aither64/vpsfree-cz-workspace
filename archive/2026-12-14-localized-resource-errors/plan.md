# 2026-12-14-localized-resource-errors

## Goal

vpsadmin user reported this error message today:

```

Chybová zpráva: Chyba alokace zdroje: you only have 0 of CPU in 
Production left. VPS can use at most 8 of CPU. Either reconfigure the 
VPS or contact support if you need more resources.
```

is this even possible? part of the message is in czech and the other in english. if this really happens, then it's a bug that should be fixed. so please investigate and fix such occurrences.

## Affected repositories

- vpsAdmin owns the API resource-allocation detail and the WebUI error display.
- vpsfree-cz-configuration owns the `vpsadmin` channel that selects the
  service revision.
- Assess affected controls, error examples and screenshots against the
  vpsFree.cz KB contracts before deciding whether any KB content needs edits.

## Approach

Trace the reported detail from quota calculation through API serialization to
the WebUI. Identify related untranslated quota failures, fix confirmed paths,
and verify the existing form feedback in Czech and English.

The [implementation brief](design.md) records the affected validator paths
and Czech and English regression checks.

## Decisions

Translate the details in the API, which owns the quota text. Keep the existing
WebUI error banner and allocation behavior. The same validator supplies
details for VPS, dataset and other resource allocations. Translate the
per-environment VPS count rejection on create and clone through its existing
action error.

Integrate the verified vpsAdmin branch into `master`. Update the service
channel to the verified revision and integrate the configuration branch into
its `master`.

## Compatibility and deployment

The API ships the validator and its translation catalogs together. Existing
clients consume the same HTTP status and error response. An older API may
still send English details to a Czech WebUI. Verify the complete diff for any
declared API changes before deciding on client synchronization.

Verify the downstream channel lock and affected service configuration before
merging. Production activation is outside the current request.

## Documentation

Keep investigation and verification evidence here for maintainers. Update
product material if it documents an affected message or workflow.

## Testing plan

Verify the reported zero-remaining CPU case through a real API request in
Czech and English. Exercise the other validation failures and label fallbacks,
the count rejection on both actions, catalog normalization and health, and the
repository's selected CI checks.
