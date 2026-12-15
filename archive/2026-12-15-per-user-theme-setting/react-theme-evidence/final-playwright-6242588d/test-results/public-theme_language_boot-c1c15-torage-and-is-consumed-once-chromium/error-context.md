# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: public/theme_language_bootstrap.spec.ts >> OAuth light return survives denied localStorage and is consumed once
- Location: e2e/specs/public/theme_language_bootstrap.spec.ts:48:3

# Error details

```
Error: expect(received).toBe(expected) // Object.is equality

Expected: "light"
Received: undefined

Call Log:
- Timeout 15000ms exceeded while waiting on the predicate
```

# Page snapshot

```yaml
- generic [ref=e3]:
  - link "Skip to main content" [ref=e4] [cursor=pointer]:
    - /url: "#main-content"
  - banner [ref=e5]:
    - generic [ref=e7]:
      - link "vpsAdmin" [ref=e8] [cursor=pointer]:
        - /url: /
      - navigation [ref=e9]:
        - link "Overview" [ref=e10] [cursor=pointer]:
          - /url: /
        - link "Outages" [ref=e11] [cursor=pointer]:
          - /url: /outages
        - link "Security advisories" [ref=e12] [cursor=pointer]:
          - /url: /security-advisories
      - generic [ref=e13]:
        - group "Language" [ref=e14]:
          - button "Auto" [pressed] [ref=e15]
          - button "EN" [ref=e16]
          - button "CS" [ref=e17]
        - group "Theme" [ref=e18]:
          - button "Auto" [ref=e19]:
            - img [ref=e20]
          - button "Light" [pressed] [ref=e22]:
            - img [ref=e23]
          - button "Dark" [ref=e29]:
            - img [ref=e30]
      - link "Log in" [ref=e32] [cursor=pointer]:
        - /url: http://127.0.0.1:4176/oauth/login?next=%2Fapp&theme=light&theme_return=1
  - main [ref=e33]:
    - generic [ref=e35]:
      - heading "Status" [level=1] [ref=e37]
      - generic [ref=e38]:
        - generic [ref=e40]:
          - generic [ref=e41]:
            - generic [ref=e43]: News
            - link "All news" [ref=e45] [cursor=pointer]:
              - /url: /news
          - generic [ref=e47]: No news published yet.
        - generic [ref=e48]:
          - generic [ref=e49]:
            - generic [ref=e51]: Security advisories
            - link "All advisories" [ref=e53] [cursor=pointer]:
              - /url: /security-advisories
          - generic [ref=e56]: Failed to load security advisories
        - generic [ref=e58]:
          - generic [ref=e61]: Nodes
          - generic [ref=e63]: No nodes returned.
        - generic [ref=e65]:
          - generic [ref=e69]:
            - generic [ref=e73]: Members
            - generic [ref=e75]: "0"
          - generic [ref=e79]:
            - generic [ref=e83]: VPS
            - generic [ref=e85]: "0"
  - contentinfo [ref=e86]:
    - generic [ref=e88]:
      - link "About" [ref=e89] [cursor=pointer]:
        - /url: /about
      - link "View commit 7d5866a24e15*" [ref=e90] [cursor=pointer]:
        - /url: https://github.com/vpsfreecz/vpsadmin-webui/commit/7d5866a24e15d63e01f216edc7326cbb277ecb9f
        - text: 7d5866a24e15*
```

# Test source

```ts
  1  | import { expect, test } from '@playwright/test';
  2  | 
  3  | import { bootstrapVpsAdminWindow, installHaveApiMock, jsonFulfill, failEnvelope } from '../../fixtures';
  4  | 
  5  | /**
  6  |  * Theme + language bootstrap.
  7  |  *
  8  |  * Validates that `index.html` applies cached preferences before React mounts.
  9  |  *
  10 |  * Note: Playwright is not yet wired in CI (see `e2e/README.md`).
  11 |  */
  12 | 
  13 | test('public bootstrap applies an unmarked legacy theme and language cache', async ({ page }) => {
  14 |   await page.addInitScript(() => {
  15 |     localStorage.setItem(
  16 |       'vpsadmin.uiSettings.v1',
  17 |       JSON.stringify({
  18 |         sidebarCollapsed: false,
  19 |         theme: 'dark',
  20 |         language: 'cs',
  21 |       })
  22 |     );
  23 |   });
  24 | 
  25 |   // Keep the page fully deterministic.
  26 |   await bootstrapVpsAdminWindow(page, { apiUrl: '/api', apiVersion: '7.0', sessionToken: 'TEST' });
  27 |   await installHaveApiMock(page, {
  28 |     user: { id: 1, login: 'test', level: 1 },
  29 |     handlers: {
  30 |       'GET cluster/public_stats': () => ({ cluster: { user_count: 0, vps_count: 0, ipv4_left: 999 } }),
  31 |       'GET nodes/public_status': () => ({ nodes: [] }),
  32 |       'GET outages': () => ({ outages: [] }),
  33 |       'GET news_logs': () => ({ news_logs: [] }),
  34 |       'GET help_boxes': () => ({ help_boxes: [] }),
  35 |     },
  36 |   });
  37 | 
  38 |   await page.goto('/');
  39 | 
  40 |   await expect(page.locator('html')).toHaveAttribute('data-theme', 'dark');
  41 |   await expect(page.locator('html')).toHaveAttribute('lang', 'cs');
  42 | });
  43 | 
  44 | // TODO(e2e): add a locale-driven test for `System` language default:
  45 | // - en unless browser preferred language includes `cs`.
  46 | 
  47 | for (const theme of ['light', 'dark', 'auto'] as const) {
  48 |   test(`OAuth ${theme} return survives denied localStorage and is consumed once`, async ({ page, baseURL }, testInfo) => {
  49 |     if (!baseURL) throw new Error('An isolated fixture base URL is required');
  50 |     await page.emulateMedia({ colorScheme: 'dark' });
  51 |     await page.context().addCookies([{
  52 |       name: 'vpsadmin_oauth_theme', value: `${theme}.light`, url: baseURL,
  53 |       sameSite: 'Lax', expires: Math.floor(Date.now() / 1000) + 120,
  54 |     }]);
  55 |     await page.addInitScript(() => {
  56 |       Object.defineProperty(window, 'localStorage', { get() { throw new DOMException('Denied', 'SecurityError'); } });
  57 |     });
  58 |     await bootstrapVpsAdminWindow(page, { webuiNext: { uiSettings: { persistence: 'local' } } });
  59 |     await installHaveApiMock(page, {
  60 |       user: { id: 1, login: 'fixture', level: 1 },
  61 |       handlers: {
  62 |         'GET users/current': () => jsonFulfill(failEnvelope('Not authenticated'), 401),
  63 |         'GET cluster/public_stats': () => ({ cluster: { user_count: 0, vps_count: 0, ipv4_left: 999 } }),
  64 |         'GET nodes/public_status': () => ({ nodes: [] }),
  65 |         'GET outages': () => ({ outages: [] }),
  66 |         'GET news_logs': () => ({ news_logs: [] }),
  67 |         'GET help_boxes': () => ({ help_boxes: [] }),
  68 |       },
  69 |     });
  70 |     // Pause the application module so the assertion observes only the head script.
  71 |     let prepaint: string | null | undefined;
  72 |     await page.route('**/src/bootstrap.ts', async (route) => {
  73 |       prepaint = await page.locator('html').getAttribute('data-theme');
  74 |       await route.continue();
  75 |     });
  76 |     await page.goto('/');
  77 |     const expected = theme === 'auto' ? null : theme;
> 78 |     await expect.poll(() => prepaint).toBe(expected);
     |                                       ^ Error: expect(received).toBe(expected) // Object.is equality
  79 |     await expect(page.getByTestId('public.main')).toBeVisible();
  80 |     expect(await page.locator('html').getAttribute('data-theme')).toBe(expected);
  81 |     await expect.poll(async () => (await page.context().cookies()).some((cookie) => cookie.name === 'vpsadmin_oauth_theme')).toBe(false);
  82 |     const login = new URL((await page.locator('a[href*="/oauth/login"]').first().getAttribute('href'))!);
  83 |     expect(login.searchParams.get('theme')).toBe(theme);
  84 |     expect(login.searchParams.get('theme_return')).toBe('1');
  85 |     await page.screenshot({ path: testInfo.outputPath(`oauth-return-${theme}.png`), fullPage: true });
  86 |     if (theme === 'auto') {
  87 |       const dark = await page.locator('body').evaluate((element) => getComputedStyle(element).backgroundColor);
  88 |       await page.emulateMedia({ colorScheme: 'light' });
  89 |       await expect.poll(() => page.locator('body').evaluate((element) => getComputedStyle(element).backgroundColor)).not.toBe(dark);
  90 |     }
  91 |   });
  92 | }
  93 | 
```