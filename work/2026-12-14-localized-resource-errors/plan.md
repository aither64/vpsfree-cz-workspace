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
- Assess affected controls, error examples and screenshots against the
  vpsFree.cz KB contracts before deciding whether any KB content needs edits.

## Approach

Trace the reported detail from quota calculation through API serialization to
the WebUI. Identify related untranslated quota failures, fix confirmed paths,
and verify the existing form feedback in Czech and English.

The architect owns the trace and design. A vpsAdmin implementation package
will follow the accepted design.

## Decisions

Use a development branch. Preserve the existing request and error handling
unless the trace demonstrates that a change is needed for localization.

## Compatibility and deployment

Aim for a presentation-only correction and assess any wire or client impact
before choosing the approach. Verify staggered operation if more than one
component needs changes. Scope is branch delivery pending integration approval.

## Documentation

Keep investigation and verification evidence here for maintainers. Update
product material if it documents an affected message or workflow.

## Testing plan

Verify the reported zero-remaining CPU case in Czech and English and cover any
additional affected resource-error variants. Select quick checks and applicable
integration coverage from the vpsAdmin procedures and the design brief.
