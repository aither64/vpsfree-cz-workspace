# Set the HTTPS origin before mounting a protected browser fixture

A Chromium test could read the task list but failed when saving the first
item. The protected portal checks the origin on writes. Changing the server
configuration after mounting left the original trusted origins in effect.

Create the listener with `httptest.NewUnstartedServer(nil)`. Set
`f.config.BaseURL` to `"https://" + web.Listener.Addr().String()` before
`f.openMounted` constructs the portal. Then attach `f.server.Handler()` to
`web.Config.Handler` and call `web.StartTLS()`. This runs the normal origin
check against the address that Chromium actually visits.

`TestSessionTasksBrowser` passed creation, opening an item and retiring the
page with `PORTAL_BROWSER_TEST=1`. See the [portal task verification](../../work/2026-12-22-portal-tasks/state.md).
