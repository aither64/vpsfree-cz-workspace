# Narrow browser-fixture correction

Source head 536116139c2b9f65407c3906eba8a61538ac3233 follows reviewed 8fce69b.
It changes one preexisting lifecycle fixture assertion from Automatic archival
to Operations. Existing templates/index.html gives the Operations entry autofocus.
Production code is unchanged. The correction is a separate test commit because
it validates existing sidebar behavior. Chromium and Firefox lifecycle/dismissal
regressions pass at the final source tree (23.993 seconds). Package/source checks
already pass at unchanged production code; final composed build still pending.
No migrations or repeated source update streams. Review the general/history lane
for this narrow test correction; previous source architecture/risk/scope conclusions
remain applicable. Final consolidated consumer-pin supplement follows.
