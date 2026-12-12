# Reviewer2 interim T3b

Verbatim direct report against immutable438ca6e; final review continues.

Additional Important T3b, general/architecture/risk: new module cache is outside the parent's owned cleanup set. Immutable 438ca6e (owner cb0585ad), cmd/confctl-hooks/bindings.go:281–282 assigns GOMODCACHE=<control>/gomodcache. internal/hookcheck/runner.go:182–195 creates/registers only home,tmp,config,cache,gocache,gopath; close():238–258 removes only registered entries and deliberately leaves unknown root entries, then os.Remove(control) fails. RunHook:348–352 joins that cleanup error into the hook result. When a real external module is downloaded/unpacked from the new file proxy, Go creates gomodcache; even successful vet/test then leaves this cache and rejects the commit with directory-not-empty cleanup. The actual configuration SDK and new fixture exercise exactly this path. Prefer locating GOMODCACHE under an already owned/cache subtree (or explicitly own/register it through the full parent lifetime), preserving the foreign-resource refusal; add a focused parent-lifetime regression that creates module-cache content and verifies successful cleanup as well as failure/cancellation cleanup. No runtime was executed; this follows directly from new path + existing cleanup ownership. I am checking read-only module-cache permissions too before the consolidated report.

Lead accepts Important; implementer5 owns narrow cache-placement/lifetime fix.

Reviewer clarification: placement alone is insufficient. Go ModCacheRW=false
makes extracted module directories0555/files0444; existing cleanup cannot remove
children of those directories as UID1000. Parent verified declared Go help:
-modcacherw leaves newly created cache directories read-write. Lead approved that
standard flag alongside -mod=readonly and the owned gopath/pkg/mod placement;
no recursive chmod or foreign-identity relaxation is introduced. Actual extracted
cache content must be tested across parent success/failure/cancellation.

Actual cache regression exposed default Go telemetry's asynchronous sidecar
recreating private config after cleanup. Architect settled the supported route
at delivery-reset-design.md:434: once-only bound go telemetry off after all
module/environment preflight, before vet/test, only for nonempty module set,
using the first validated module environment and snapshot root. Any failure
stops semantic checks. Declared Go explicitly avoids counter/parent startup for
that exact command. GOTELEMETRY is report-only, so no ignored env variable or
handwritten mode file is used. Existing Invoke retains ownership/cancel/join.
