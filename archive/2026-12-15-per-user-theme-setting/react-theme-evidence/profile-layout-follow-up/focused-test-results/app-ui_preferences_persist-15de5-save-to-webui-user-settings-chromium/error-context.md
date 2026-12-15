# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: app/ui_preferences_persistence.spec.ts >> @pr-smoke @pr-smoke-mobile authenticated UI preferences load from and save to webui_user_settings
- Location: e2e/specs/app/ui_preferences_persistence.spec.ts:41:1

# Error details

```
Test timeout of 25000ms exceeded.
```

```
Error: expect(locator).toHaveValue(expected) failed

Locator: getByRole('combobox', { name: 'Default theme' })
Expected: "system"
Error: element(s) not found

Call log:
  - Expect "toHaveValue" with timeout 15000ms
  - waiting for getByRole('combobox', { name: 'Default theme' })

```

```yaml
- text: Loading…
```

# Test source

```ts
  42  |   await bootstrapVpsAdminWindow(page, {
  43  |     sessionToken: 'TEST_USER_SESSION',
  44  |     webuiNext: serverUiSettingsConfig(),
  45  |   });
  46  | 
  47  |   const storedSetting: MockSetting = {
  48  |     id: 1,
  49  |     namespace: SETTINGS_NAMESPACE,
  50  |     key: SETTINGS_KEY,
  51  |     value: encodeSettings({
  52  |       sidebarCollapsed: true,
  53  |       theme: 'dark',
  54  |       language: 'system',
  55  |       tips: {
  56  |         sidebarTimeZone: 'visible',
  57  |       },
  58  |     }),
  59  |   };
  60  | 
  61  |   let savedTheme: MockSetting | undefined;
  62  |   const writes: Array<{ key: string; envelope: unknown }> = [];
  63  |   const user = { id: 10, login: 'alice', level: 1 };
  64  | 
  65  |   await installHaveApiMock(page, {
  66  |     user,
  67  |     handlers: {
  68  |       'GET users/10': () => ({ user }),
  69  |       'GET webui_user_settings': () => ({ webui_user_settings: savedTheme ? [storedSetting, savedTheme] : [storedSetting] }),
  70  |       'PUT webui_user_settings/ui/settings': ({ reqJson }) => {
  71  |         writes.push({ key: 'settings', envelope: reqJson });
  72  |         storedSetting.value = (reqJson as { webui_user_setting: { value: string } }).webui_user_setting.value;
  73  |         return { webui_user_setting: storedSetting };
  74  |       },
  75  |       'PUT webui_user_settings/ui/theme': ({ reqJson }) => {
  76  |         writes.push({ key: 'theme', envelope: reqJson });
  77  |         savedTheme = { id: 2, namespace: 'ui', key: 'theme',
  78  |           value: (reqJson as { webui_user_setting: { value: string } }).webui_user_setting.value };
  79  |         return { webui_user_setting: savedTheme };
  80  |       },
  81  |       'GET vpses': () => ({ vpses: [], _meta: { total_count: 0 } }),
  82  |     },
  83  |   });
  84  |   await page.emulateMedia({ colorScheme: 'light' });
  85  |   await page.goto('/app/vps');
  86  | 
  87  |   const html = page.locator('html');
  88  |   await expect(html).toHaveAttribute('data-theme', 'dark');
  89  |   const desktopSidebar = (page.viewportSize()?.width ?? 1280) >= 768;
  90  |   if (desktopSidebar) await expect(page.getByTestId('nav.sidebar.vps')).toHaveText('VPS');
  91  |   await expect(page.getByRole('button', { name: /collapse sidebar|expand sidebar|sbalit panel|rozbalit panel/i })).toHaveCount(0);
  92  | 
  93  |   await clickShellControl(page, 'shell.user-menu-button');
  94  |   const menu = page.getByTestId('shell.interface-preferences');
  95  |   const useAccount = menu.getByRole('button', { name: 'Use account theme' });
  96  |   const auto = menu.getByRole('button', { name: 'Auto', exact: true });
  97  |   await expect(useAccount).toHaveAttribute('aria-pressed', 'true');
  98  |   await auto.click();
  99  |   await expect(auto).toHaveAttribute('aria-pressed', 'true');
  100 |   await expect(useAccount).toHaveAttribute('aria-pressed', 'false');
  101 |   await expect(html).not.toHaveAttribute('data-theme');
  102 | 
  103 |   // The next aggregate save must carry only the backed-up legacy theme.
  104 |   await menu.getByTestId('shell.interface-preferences.language.en').click();
  105 |   await expect.poll(() => writes.map(({ key }) => key)).toEqual(['settings']);
  106 |   const savedPayload = JSON.parse(storedSetting.value);
  107 |   expect(savedPayload.theme).toBe('dark');
  108 |   expect(savedPayload.language).toBe('en');
  109 |   expect(savedPayload.sidebarCollapsed).toBe(false);
  110 | 
  111 |   await page.goto('/app/profile');
  112 |   const field = page.getByRole('combobox', { name: 'Default theme' });
  113 |   await expect(field).toHaveValue('dark');
  114 |   await expect(field).toHaveAccessibleDescription('Used after sign-in on browsers that follow your account settings.');
  115 |   await field.selectOption('light');
  116 |   await expect(page.getByText('Default theme saved.', { exact: true })).toBeVisible();
  117 |   await expect(field).toHaveValue('light');
  118 |   await expect(html).not.toHaveAttribute('data-theme');
  119 | 
  120 |   await page.reload();
  121 |   await expect(field).toHaveValue('light');
  122 |   await expect(html).not.toHaveAttribute('data-theme');
  123 |   await clickShellControl(page, 'shell.user-menu-button');
  124 |   await expect(auto).toHaveAttribute('aria-pressed', 'true');
  125 |   await useAccount.click();
  126 |   await expect(useAccount).toHaveAttribute('aria-pressed', 'true');
  127 |   await expect(html).toHaveAttribute('data-theme', 'light');
  128 |   await closeThemeMenu(page);
  129 |   await expect(field).toHaveValue('light');
  130 | 
  131 |   await field.selectOption('system');
  132 |   await expect(page.getByText('Default theme saved.', { exact: true })).toBeVisible();
  133 |   await expect(html).not.toHaveAttribute('data-theme');
  134 |   expect(writes.slice(1)).toEqual([
  135 |     { key: 'theme', envelope: { webui_user_setting: { value: 'light' } } },
  136 |     { key: 'theme', envelope: { webui_user_setting: { value: 'auto' } } },
  137 |   ]);
  138 |   expect(JSON.parse(storedSetting.value).theme).toBe('dark');
  139 | 
  140 |   await page.evaluate(() => localStorage.removeItem('vpsadmin.uiSettings.v1'));
  141 |   await page.reload();
> 142 |   await expect(field).toHaveValue('system');
      |                       ^ Error: expect(locator).toHaveValue(expected) failed
  143 |   await expect(html).not.toHaveAttribute('data-theme');
  144 | });
  145 | 
  146 | test('an unmarked browser cache yields to Auto after an empty account load', async ({ page }) => {
  147 |   await bootstrapVpsAdminWindow(page, { sessionToken: 'TEST', webuiNext: serverUiSettingsConfig() });
  148 |   await setUiSettingsLocalStorage(page, { language: 'en', theme: 'dark', themeOverride: false });
  149 |   const user = { id: 10, login: 'alice', level: 1 };
  150 |   let finishLoad!: () => void;
  151 |   const accountLoad = new Promise<void>((resolve) => { finishLoad = resolve; });
  152 |   await installHaveApiMock(page, { user, handlers: {
  153 |     'GET users/10': () => ({ user }),
  154 |     'GET webui_user_settings': async () => {
  155 |       await accountLoad;
  156 |       return { webui_user_settings: [] };
  157 |     },
  158 |   } });
  159 |   await page.goto('/app/profile');
  160 |   const row = page.getByRole('group', { name: 'Default theme' });
  161 |   try {
  162 |     await expect(row.getByRole('status')).toHaveText('Loading…');
  163 |     await expect(row.getByRole('combobox')).toHaveCount(0);
  164 |   } finally {
  165 |     finishLoad();
  166 |   }
  167 |   await expect(row.getByRole('combobox', { name: 'Default theme' })).toHaveValue('system');
  168 |   await expect(page.locator('html')).not.toHaveAttribute('data-theme');
  169 |   await expect.poll(() => page.evaluate(() => JSON.parse(localStorage.getItem('vpsadmin.uiSettings.v1')!).themeOverride)).toBeUndefined();
  170 | });
  171 | 
  172 | test('a rejected account theme retains a distinguishable draft for deliberate retry', async ({ page }) => {
  173 |   await bootstrapVpsAdminWindow(page, { sessionToken: 'TEST', webuiNext: serverUiSettingsConfig() });
  174 |   await setUiSettingsLocalStorage(page, { language: 'en', theme: 'system', themeOverride: true });
  175 |   const user = { id: 10, login: 'alice', level: 1 };
  176 |   const stored = { id: 1, namespace: 'ui', key: 'theme', value: 'light' };
  177 |   const attempts: unknown[] = [];
  178 |   let rejectFirstSave!: () => void;
  179 |   const firstSave = new Promise<void>((resolve) => { rejectFirstSave = resolve; });
  180 |   await installHaveApiMock(page, { user, handlers: {
  181 |     'GET users/10': () => ({ user }),
  182 |     'GET webui_user_settings': () => ({ webui_user_settings: [stored] }),
  183 |     'PUT webui_user_settings/ui/theme': async ({ reqJson }) => {
  184 |       attempts.push(reqJson);
  185 |       if (attempts.length === 1) {
  186 |         await firstSave;
  187 |         return jsonFulfill(failEnvelope('Theme update temporarily unavailable'), 503);
  188 |       }
  189 |       stored.value = 'dark';
  190 |       return { webui_user_setting: stored };
  191 |     },
  192 |   } });
  193 |   await page.goto('/app/profile');
  194 |   const field = page.getByRole('combobox', { name: 'Default theme' });
  195 |   const html = page.locator('html');
  196 |   await expect(field).toHaveValue('light');
  197 |   try {
  198 |     await field.selectOption('dark');
  199 |     await expect(field).toBeDisabled();
  200 |     await expect(html).not.toHaveAttribute('data-theme');
  201 | 
  202 |     await clickShellControl(page, 'shell.user-menu-button');
  203 |     const reset = page.getByTestId('shell.interface-preferences.theme.account');
  204 |     await expect(reset).toHaveAttribute('aria-pressed', 'false');
  205 |     await reset.press('Enter');
  206 |     await expect(reset).toBeFocused();
  207 |     await expect(reset).toHaveAttribute('aria-pressed', 'true');
  208 |     await expect(html).toHaveAttribute('data-theme', 'light');
  209 |     await closeThemeMenu(page);
  210 |     await expect(field).toBeDisabled();
  211 |     await expect(field).toHaveValue('dark');
  212 |     await expect.poll(() => page.evaluate(() => JSON.parse(localStorage.getItem('vpsadmin.uiSettings.v1')!).themeOverride)).toBeUndefined();
  213 |     await expect.poll(() => attempts).toEqual([{ webui_user_setting: { value: 'dark' } }]);
  214 |   } finally {
  215 |     rejectFirstSave();
  216 |   }
  217 | 
  218 |   const alert = page.getByRole('alert').filter({ hasText: 'Could not save the account theme.' });
  219 |   await expect(alert).toContainText('Saved theme: Light');
  220 |   await expect(field).toHaveValue('dark');
  221 |   await expect(field).toHaveAttribute('aria-invalid', 'true');
  222 |   await expect(html).toHaveAttribute('data-theme', 'light');
  223 |   expect(attempts).toEqual([{ webui_user_setting: { value: 'dark' } }]);
  224 | 
  225 |   await page.getByTestId('prefs.theme.retry').click();
  226 |   await expect(alert).toHaveCount(0);
  227 |   await expect(field).toBeEnabled();
  228 |   await expect(html).toHaveAttribute('data-theme', 'dark');
  229 |   expect(attempts).toEqual([
  230 |     { webui_user_setting: { value: 'dark' } },
  231 |     { webui_user_setting: { value: 'dark' } },
  232 |   ]);
  233 | });
  234 | 
  235 | test('public pages do not call webui_user_settings', async ({ page }) => {
  236 |   await bootstrapVpsAdminWindow(page, {
  237 |     sessionToken: 'TEST_USER_SESSION',
  238 |     webuiNext: serverUiSettingsConfig(),
  239 |   });
  240 | 
  241 |   let settingsCalls = 0;
  242 | 
```