# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: app/dataset_snapshot_removal.spec.ts >> @pr-smoke @pr-smoke-mobile complete inventory and two separate removal confirmations (en)
- Location: e2e/specs/app/dataset_snapshot_removal.spec.ts:52:3

# Error details

```
Error: expect(locator).toHaveText(expected) failed

Locator: getByTestId('dataset.snapshot_removal.snapshots').getByRole('columnheader')
Timeout: 15000ms
- Expected  - 0
+ Received  + 1

  Array [
    "Dataset",
    "Snapshot",
    "Label",
+   "Created",
  ]

Call log:
  - Expect "toHaveText" with timeout 15000ms
  - waiting for getByTestId('dataset.snapshot_removal.snapshots').getByRole('columnheader')
    33 × locator resolved to 4 elements

```

# Page snapshot

```yaml
- generic [ref=e2]:
  - link "Skip to main content" [ref=e3] [cursor=pointer]:
    - /url: "#main-content"
  - generic [ref=e4]:
    - complementary [ref=e5]:
      - generic [ref=e6]:
        - generic [ref=e8]:
          - search [ref=e10]:
            - img [ref=e11]
            - combobox "Quickly search objects" [ref=e14]
          - button "Open tasks" [ref=e16]:
            - img [ref=e17]
            - generic [ref=e19]: Tasks
          - 'button "Account: synthetic-admin" [ref=e21]':
            - generic [ref=e22]: synthetic-admin
            - generic [ref=e23]: All
            - generic [ref=e24]: Admin
            - img [ref=e25]
        - navigation [ref=e27]:
          - link "Dashboard" [ref=e30] [cursor=pointer]:
            - /url: /admin
            - img [ref=e32]
            - generic [ref=e37]: Dashboard
          - region "Services" [ref=e38]:
            - generic [ref=e39]: Services
            - generic [ref=e40]:
              - link "VPS" [ref=e41] [cursor=pointer]:
                - /url: /admin/vps
                - img [ref=e43]
                - generic [ref=e46]: VPS
              - link "Datasets" [ref=e47] [cursor=pointer]:
                - /url: /admin/datasets
                - img [ref=e49]
                - generic [ref=e53]: Datasets
              - link "NAS" [ref=e54] [cursor=pointer]:
                - /url: /admin/nas
                - img [ref=e56]
                - generic [ref=e58]: NAS
              - link "Exports" [ref=e59] [cursor=pointer]:
                - /url: /admin/exports
                - img [ref=e61]
                - generic [ref=e64]: Exports
              - link "DNS" [ref=e65] [cursor=pointer]:
                - /url: /admin/dns
                - img [ref=e67]
                - generic [ref=e70]: DNS
              - link "Networking" [ref=e71] [cursor=pointer]:
                - /url: /admin/networking/ip-addresses
                - img [ref=e73]
                - generic [ref=e78]: Networking
          - region "Operations" [ref=e79]:
            - generic [ref=e80]: Operations
            - generic [ref=e81]:
              - link "Transactions" [ref=e82] [cursor=pointer]:
                - /url: /admin/transactions
                - img [ref=e84]
                - generic [ref=e87]: Transactions
              - link "Monitoring" [ref=e88] [cursor=pointer]:
                - /url: /admin/monitoring
                - img [ref=e90]
                - generic [ref=e92]: Monitoring
              - link "Incidents" [ref=e93] [cursor=pointer]:
                - /url: /admin/incidents/overview
                - img [ref=e95]
                - generic [ref=e97]: Incidents
              - link "Out-of-memory" [ref=e98] [cursor=pointer]:
                - /url: /admin/oom-reports
                - img [ref=e100]
                - generic [ref=e102]: Out-of-memory
              - link "Audit" [ref=e103] [cursor=pointer]:
                - /url: /admin/audit
                - img [ref=e105]
                - generic [ref=e108]: Audit
          - region "Users and finance" [ref=e109]:
            - generic [ref=e110]: Users and finance
            - generic [ref=e111]:
              - link "Users" [ref=e112] [cursor=pointer]:
                - /url: /admin/users
                - img [ref=e114]
                - generic [ref=e119]: Users
              - link "User namespaces" [ref=e120] [cursor=pointer]:
                - /url: /admin/user-namespaces/namespaces
                - img [ref=e122]
                - generic [ref=e126]: User namespaces
              - link "Requests" [ref=e127] [cursor=pointer]:
                - /url: /admin/requests
                - img [ref=e129]
                - generic [ref=e132]: Requests
              - link "Finance" [ref=e133] [cursor=pointer]:
                - /url: /admin/payments/incoming
                - img [ref=e135]
                - generic [ref=e137]: Finance
          - region "Infrastructure" [ref=e138]:
            - generic [ref=e139]: Infrastructure
            - generic [ref=e140]:
              - link "Cluster" [ref=e141] [cursor=pointer]:
                - /url: /admin/cluster/summary
                - img [ref=e143]
                - generic [ref=e153]: Cluster
              - link "Nodes" [ref=e154] [cursor=pointer]:
                - /url: /admin/nodes
                - img [ref=e156]
                - generic [ref=e159]: Nodes
              - link "Migration plans" [ref=e160] [cursor=pointer]:
                - /url: /admin/migration-plans
                - img [ref=e162]
                - generic [ref=e166]: Migration plans
              - link "Admin" [ref=e167] [cursor=pointer]:
                - /url: /admin/admin-info
                - img [ref=e169]
                - generic [ref=e171]: Admin
          - region "Content" [ref=e172]:
            - generic [ref=e173]: Content
            - generic [ref=e174]:
              - link "Mailer" [ref=e175] [cursor=pointer]:
                - /url: /admin/mailer/templates
                - img [ref=e177]
                - generic [ref=e180]: Mailer
              - link "News and help" [ref=e181] [cursor=pointer]:
                - /url: /admin/content/news
                - img [ref=e183]
                - generic [ref=e186]: News and help
          - generic [ref=e188]:
            - link "Outages" [ref=e189] [cursor=pointer]:
              - /url: /admin/outages
              - img [ref=e191]
              - generic [ref=e193]: Outages
            - link "Security advisories" [ref=e194] [cursor=pointer]:
              - /url: /admin/security-advisories
              - img [ref=e196]
              - generic [ref=e198]: Security advisories
        - generic [ref=e200]:
          - img [ref=e201]
          - generic [ref=e203]: vpsAdmin
        - generic [ref=e205]:
          - link "About" [ref=e206] [cursor=pointer]:
            - /url: /about
          - link "View commit 43d8bea52b83" [ref=e207] [cursor=pointer]:
            - /url: https://github.com/vpsfreecz/vpsadmin-webui/commit/43d8bea52b837f0d408a17c040d26614e34b0226
            - text: 43d8bea52b83
    - main [ref=e210]:
      - generic [ref=e213]:
        - generic [ref=e215]:
          - navigation "Dataset path" [ref=e218]:
            - link "Datasets" [ref=e219] [cursor=pointer]:
              - /url: /admin/datasets
            - generic [ref=e220]: /
            - 'heading "Dataset name: synthetic/root" [level=1] [ref=e222]'
            - generic [ref=e223]: "Internal ID: #42"
          - generic [ref=e225]:
            - link "Overview" [ref=e226] [cursor=pointer]:
              - /url: /admin/datasets/42
            - link "Snapshots" [ref=e227] [cursor=pointer]:
              - /url: /admin/datasets/42/snapshots
            - link "Downloads" [ref=e228] [cursor=pointer]:
              - /url: /admin/datasets/42/downloads
            - link "Exports" [ref=e229] [cursor=pointer]:
              - /url: /admin/datasets/42/exports
            - link "Plans" [ref=e230] [cursor=pointer]:
              - /url: /admin/datasets/42/plans
        - generic [ref=e231]:
          - generic [ref=e232]:
            - generic [ref=e234]:
              - generic [ref=e235]: Dataset plans
              - generic [ref=e236]: Administrators configure backup plans.
            - generic [ref=e238]:
              - generic [ref=e239]:
                - generic [ref=e240]: Assigned plans
                - generic [ref=e241]: "0"
              - generic [ref=e242]:
                - generic [ref=e243]: Available to assign
                - generic [ref=e244]: "0"
              - generic [ref=e245]:
                - generic [ref=e246]: Environment
                - generic [ref=e247]: Synthetic
          - paragraph [ref=e248]: Removing this plan stops the snapshots and transfers scheduled by it. Existing snapshots remain on primary and backup pools.
          - generic [ref=e250]:
            - generic [ref=e251]: No dataset plans assigned
            - generic [ref=e252]: No assignable environment dataset plans are available for this dataset.
          - generic [ref=e253]:
            - generic [ref=e256]: Remove snapshots and backups
            - generic [ref=e257]:
              - paragraph [ref=e258]: Permanently remove the listed snapshots and their backups. Datasets and their files are preserved.
              - generic [ref=e259] [cursor=pointer]:
                - checkbox "Include subdatasets" [ref=e260]
                - generic [ref=e262]: Include subdatasets
              - generic [ref=e263] [cursor=pointer]:
                - checkbox "Remove selected datasets from backup plans Checked by default to stop scheduled snapshots and backups for the selected datasets." [checked] [ref=e264]
                - generic [ref=e265]:
                  - generic [ref=e266]: Remove selected datasets from backup plans
                  - generic [ref=e267]: Checked by default to stop scheduled snapshots and backups for the selected datasets.
              - button "Preview removal" [ref=e268]
              - generic [ref=e269]:
                - generic [ref=e270]:
                  - generic [ref=e271]:
                    - term [ref=e272]: Datasets
                    - definition [ref=e273]: "1"
                  - generic [ref=e274]:
                    - term [ref=e275]: Snapshots
                    - definition [ref=e276]: "4"
                  - generic [ref=e277]:
                    - term [ref=e278]: Backup plan assignments to remove
                    - definition [ref=e279]: "1"
                - generic [ref=e280]:
                  - paragraph [ref=e281]: Selected datasets
                  - list [ref=e282]:
                    - listitem [ref=e283]: "synthetic/root (#42) · Backup plan assignments: 1"
                - paragraph [ref=e284]: The selected datasets will be removed from their backup plans.
                - table [ref=e287]:
                  - rowgroup [ref=e288]:
                    - row "Dataset Snapshot Label Created" [ref=e289]:
                      - columnheader "Dataset" [ref=e290]
                      - columnheader "Snapshot" [ref=e291]
                      - columnheader "Label" [ref=e292]
                      - columnheader "Created" [ref=e293]
                  - rowgroup [ref=e294]:
                    - row "synthetic/root (#42) snapshot-1 (#1) Review snapshot 11/26/2026, 1:00:00 PM" [ref=e295]:
                      - cell "synthetic/root (#42)" [ref=e296]
                      - cell "snapshot-1 (#1)" [ref=e297]
                      - cell "Review snapshot" [ref=e298]
                      - cell "11/26/2026, 1:00:00 PM" [ref=e299]
                    - row "synthetic/root (#42) snapshot-2 (#2) — 11/26/2026, 1:00:00 PM" [ref=e300]:
                      - cell "synthetic/root (#42)" [ref=e301]
                      - cell "snapshot-2 (#2)" [ref=e302]
                      - cell "—" [ref=e303]
                      - cell "11/26/2026, 1:00:00 PM" [ref=e304]
                    - row "synthetic/root (#42) snapshot-3 (#3) — 11/26/2026, 1:00:00 PM" [ref=e305]:
                      - cell "synthetic/root (#42)" [ref=e306]
                      - cell "snapshot-3 (#3)" [ref=e307]
                      - cell "—" [ref=e308]
                      - cell "11/26/2026, 1:00:00 PM" [ref=e309]
                    - row "synthetic/root (#42) snapshot-4 (#4) — 11/26/2026, 1:00:00 PM" [ref=e310]:
                      - cell "synthetic/root (#42)" [ref=e311]
                      - cell "snapshot-4 (#4)" [ref=e312]
                      - cell "—" [ref=e313]
                      - cell "11/26/2026, 1:00:00 PM" [ref=e314]
              - generic [ref=e315] [cursor=pointer]:
                - checkbox "I have reviewed the snapshot list." [ref=e316]
                - generic [ref=e318]: I have reviewed the snapshot list.
              - button "Continue to final confirmation" [disabled] [ref=e319]
```

# Test source

```ts
  1   | import { expect, test, type Page, type Locator } from '@playwright/test';
  2   | import { bootstrapVpsAdminWindow, defaultHaveApiDescription, failEnvelope, installHaveApiMock } from '../../fixtures';
  3   | import { setUiSettingsLocalStorage } from '../../fixtures/uiSettings';
  4   | import { expectNoDocumentHorizontalOverflow } from '../../helpers/horizontalOverflow';
  5   | import { snapshotRemovalDescription, snapshotRemovalFixture } from '../../../src/test/snapshotRemoval';
  6   | import { enStorage } from '../../../src/i18n/locales/en/storage';
  7   | import { csStorage } from '../../../src/i18n/locales/cs/storage';
  8   | 
  9   | 
  10  | async function actionGroup(first: Locator, count: number, singleRow: boolean) {
  11  |   const group = first.locator('..');
  12  |   await expect(group.getByRole('button')).toHaveCount(count);
  13  |   expect(await group.evaluate(el => getComputedStyle(el).display)).toBe('flex');
  14  |   const boxes = await group.getByRole('button').evaluateAll(buttons => buttons.map(button => {
  15  |     const rect = button.getBoundingClientRect();
  16  |     return { top: rect.top, bottom: rect.bottom, left: rect.left, right: rect.right,
  17  |       fits: button.scrollWidth <= button.clientWidth && button.scrollHeight <= button.clientHeight };
  18  |   }));
  19  |   expect(boxes.every(box => box.fits)).toBe(true);
  20  |   const bounds = await group.boundingBox();
  21  |   expect(bounds).not.toBeNull();
  22  |   expect(boxes.every(box => box.left >= bounds!.x && box.right <= bounds!.x + bounds!.width)).toBe(true);
  23  |   if (singleRow) expect(new Set(boxes.map(box => box.top)).size).toBe(1);
  24  | }
  25  | 
  26  | async function fixture(page: Page, language: 'en' | 'cs', opts: { level?: number; supported?: boolean; unknown?: boolean } = {}) {
  27  |   const description = { ...defaultHaveApiDescription(), ...snapshotRemovalDescription() };
  28  |   if (opts.supported === false) description.resources = {} as typeof description.resources;
  29  |   await bootstrapVpsAdminWindow(page, { sessionToken: 'TEST', description });
  30  |   await setUiSettingsLocalStorage(page, { language, theme: 'dark' });
  31  |   const previews: unknown[] = [];
  32  |   const removals: unknown[] = [];
  33  |   const mock = await installHaveApiMock(page, { description, user: { id: 1, login: 'synthetic-admin', level: opts.level ?? 90 }, handlers: {
  34  |     'GET datasets/42': () => ({ dataset: { id: 42, name: 'root', full_name: 'synthetic/root', environment: { id: 7, label: 'Synthetic' }, object_state: 'active' } }),
  35  |     'GET datasets/42/plans': () => ({ plans: [] }),
  36  |     'GET environments/7/dataset_plans': () => ({ dataset_plans: [] }),
  37  |     'POST datasets/42/preview_snapshot_removal': ({ json }) => {
  38  |       previews.push(json);
  39  |       const body = json as { dataset: { recursive: boolean; disable_plans: boolean } };
  40  |       return { dataset: snapshotRemovalFixture(body.dataset, 4) };
  41  |     },
  42  |     'POST datasets/42/remove_snapshots': ({ json }) => {
  43  |       removals.push(json);
  44  |       return opts.unknown ? { status: 503, body: 'Unavailable' } : { dataset: {}, _meta: { action_state_id: 71 } };
  45  |     },
  46  |     'GET action_states/71': () => ({ action_state: { id: 71, finished: false, status: true, current: 0, total: 1, label: 'Synthetic snapshot removal' } }),
  47  |   } });
  48  |   return { previews, removals, mock };
  49  | }
  50  | 
  51  | for (const language of ['en', 'cs'] as const) {
  52  |   test(`@pr-smoke @pr-smoke-mobile complete inventory and two separate removal confirmations (${language})`, async ({ page }, testInfo) => {
  53  |     const copy = language === 'cs' ? csStorage : enStorage;
  54  |     const f = await fixture(page, language);
  55  |     await page.goto('/admin/datasets/42/plans?recursive=true');
  56  |     const card = page.getByTestId('dataset.snapshot_removal');
  57  |     await expect(card).toBeVisible();
  58  |     await expect(page.getByTestId('dataset.plans.empty')).toBeVisible();
  59  |     await expect(page.getByTestId('dataset.snapshot_removal.recursive')).not.toBeChecked();
  60  |     await expect(page.getByTestId('dataset.snapshot_removal.disable_plans')).toBeChecked();
  61  |     await page.getByTestId('dataset.snapshot_removal.preview').click();
  62  |     const inventory = page.getByTestId('dataset.snapshot_removal.inventory');
  63  |     await expect(inventory).toBeVisible();
  64  |     const snapshots = page.getByTestId('dataset.snapshot_removal.snapshots');
  65  |     await expect(inventory.getByRole('table')).toHaveCount(1);
> 66  |     await expect(snapshots.getByRole('columnheader')).toHaveText(
      |                                                       ^ Error: expect(locator).toHaveText(expected) failed
  67  |       ['dataset', 'snapshot', 'label'].map(key => copy[`dataset.snapshot_removal.${key}` as keyof typeof copy]),
  68  |     );
  69  |     await expect(snapshots.locator('tbody tr')).toHaveCount(4);
  70  |     const timestamp = await page.evaluate(() => new Date('2026-11-26T12:00:00Z').toLocaleString());
  71  |     await expect(snapshots.locator('[title="ID: 4"]')).toHaveText(timestamp);
  72  |     await expect(snapshots.locator('[title="ID: 42"]')).toHaveText(['synthetic/root', 'synthetic/root', 'synthetic/root', 'synthetic/root']);
  73  |     await expect(snapshots).not.toContainText('snapshot-4');
  74  |     await expect(inventory).not.toContainText('(#');
  75  |     await expect(inventory.getByTestId('dataset.snapshot_removal.totals').locator('dd')).toHaveText(['4', '1']);
  76  |     await actionGroup(page.getByTestId('dataset.snapshot_removal.change_options'), 2, testInfo.project.name === 'chromium');
  77  |     await expect(inventory).toContainText(copy['dataset.snapshot_removal.plans_disabled']);
  78  |     await expect(page.getByTestId('dataset.snapshot_removal.continue')).toBeDisabled();
  79  |     expect(f.removals).toEqual([]);
  80  |     await page.getByTestId('dataset.snapshot_removal.acknowledgement').check();
  81  |     await page.getByTestId('dataset.snapshot_removal.continue').focus();
  82  |     await page.keyboard.press('Enter');
  83  |     const final = page.getByTestId('dataset.snapshot_removal.final');
  84  |     await expect(final).toBeVisible();
  85  |     expect(f.removals).toEqual([]);
  86  |     await expect(final.locator('[title="ID: 42"]')).toHaveText('synthetic/root');
  87  |     await expect(final).not.toContainText('(#');
  88  |     await actionGroup(page.getByTestId('dataset.snapshot_removal.final.secondary'), 3, testInfo.project.name === 'chromium');
  89  |     await expect(final).toContainText(copy['dataset.snapshot_removal.scope_root']);
  90  |     await expect(final).toContainText(copy['dataset.snapshot_removal.plans_disabled']);
  91  |     expect(await final.locator('dt').evaluateAll(labels => labels.every(label => label.scrollWidth <= label.clientWidth))).toBe(true);
  92  |     await expectNoDocumentHorizontalOverflow(page);
  93  |     await testInfo.attach(`snapshot-removal-final-${language}-${testInfo.project.name}`, { body: await page.screenshot(), contentType: 'image/png' });
  94  |     await page.keyboard.press('Escape');
  95  |     await expect(final).toHaveCount(0);
  96  |     await expect(inventory).toBeVisible();
  97  |     await page.getByTestId('dataset.snapshot_removal').scrollIntoViewIfNeeded();
  98  |     await expectNoDocumentHorizontalOverflow(page);
  99  |     await testInfo.attach(`snapshot-removal-review-${language}-${testInfo.project.name}`, { body: await page.screenshot(), contentType: 'image/png' });
  100 |     await expect(page.getByTestId('dataset.snapshot_removal.acknowledgement')).not.toBeChecked();
  101 |     await expect(page.getByTestId('dataset.snapshot_removal.continue')).toBeDisabled();
  102 |     await page.getByTestId('dataset.snapshot_removal.change_options').click();
  103 |     await expect(inventory).toHaveCount(0);
  104 |     expect(f.removals).toEqual([]);
  105 |     await expect(page.getByTestId('dataset.snapshot_removal.recursive')).not.toBeChecked();
  106 |     await expect(page.getByTestId('dataset.snapshot_removal.disable_plans')).toBeChecked();
  107 |     await page.getByTestId('dataset.snapshot_removal.preview').click();
  108 |     await page.getByTestId('dataset.snapshot_removal.acknowledgement').check();
  109 |     await page.getByTestId('dataset.snapshot_removal.continue').click();
  110 |     await page.getByTestId('dataset.snapshot_removal.final.confirm').dblclick();
  111 |     await expect.poll(() => f.removals).toEqual([{ dataset: { recursive: false, disable_plans: true, manifest_digest: `v2:${'a'.repeat(64)}` } }]);
  112 |     expect(f.previews).toEqual(Array(2).fill({ dataset: { recursive: false, disable_plans: true } }));
  113 |     await expect(page.getByTestId('modal.action_progress')).toBeVisible();
  114 |   });
  115 | 
  116 |   test(`option edits and stale review require a new complete preview (${language})`, async ({ page }, testInfo) => {
  117 |     const copy = language === 'cs' ? csStorage : enStorage;
  118 |     const f = await fixture(page, language);
  119 |     f.mock.addHandler('POST datasets/42/remove_snapshots', ({ json }) => {
  120 |       f.removals.push(json); return failEnvelope('Review again', { manifest_digest: ['stale_preview'] });
  121 |     });
  122 |     await page.goto('/admin/datasets/42/plans');
  123 |     await page.getByTestId('dataset.snapshot_removal.disable_plans').uncheck();
  124 |     await page.getByTestId('dataset.snapshot_removal.preview').click();
  125 |     await expect(page.getByTestId('dataset.snapshot_removal.inventory')).toContainText(copy['dataset.snapshot_removal.plans_retained']);
  126 |     await page.getByTestId('dataset.snapshot_removal.acknowledgement').check();
  127 |     await page.getByTestId('dataset.snapshot_removal.recursive').check();
  128 |     await expect(page.getByTestId('dataset.snapshot_removal.inventory')).toHaveCount(0);
  129 |     await page.getByTestId('dataset.snapshot_removal.preview').click();
  130 |     await expect(page.getByTestId('dataset.snapshot_removal.acknowledgement')).not.toBeChecked();
  131 |     await expect(page.getByTestId('dataset.snapshot_removal.snapshots').locator('tbody tr')).toHaveCount(4);
  132 |     await expect(page.getByTestId('dataset.snapshot_removal.snapshots').locator('[title="ID: 43"]')).toHaveText('synthetic/root/data');
  133 |     await expect(page.getByTestId('dataset.snapshot_removal.snapshots').locator('[title="ID: 4"]')).toBeVisible();
  134 |     await actionGroup(page.getByTestId('dataset.snapshot_removal.change_options'), 2, testInfo.project.name === 'chromium');
  135 |     await expect(page.getByTestId('dataset.snapshot_removal.dataset.44')).toContainText('synthetic/root/empty');
  136 |     await page.getByTestId('dataset.snapshot_removal').scrollIntoViewIfNeeded();
  137 |     await expectNoDocumentHorizontalOverflow(page);
  138 |     await testInfo.attach(`snapshot-removal-recursive-review-${language}-${testInfo.project.name}`, { body: await page.screenshot(), contentType: 'image/png' });
  139 |     await page.getByTestId('dataset.snapshot_removal.acknowledgement').check();
  140 |     await page.getByTestId('dataset.snapshot_removal.continue').click();
  141 |     await expect(page.getByTestId('dataset.snapshot_removal.final')).toContainText(copy['dataset.snapshot_removal.plans_retained']);
  142 |     await actionGroup(page.getByTestId('dataset.snapshot_removal.final.secondary'), 3, testInfo.project.name === 'chromium');
  143 |     await expectNoDocumentHorizontalOverflow(page);
  144 |     await testInfo.attach(`snapshot-removal-recursive-final-${language}-${testInfo.project.name}`, { body: await page.screenshot(), contentType: 'image/png' });
  145 |     await page.getByTestId('dataset.snapshot_removal.final.secondary').click();
  146 |     await expect(page.getByTestId('dataset.snapshot_removal.inventory')).toHaveCount(0);
  147 |     await expect(page.getByTestId('dataset.snapshot_removal.final')).toHaveCount(0);
  148 |     await expect(page.getByTestId('dataset.snapshot_removal.recursive')).toBeChecked();
  149 |     await expect(page.getByTestId('dataset.snapshot_removal.disable_plans')).not.toBeChecked();
  150 |     expect(f.removals).toEqual([]);
  151 |     await page.getByTestId('dataset.snapshot_removal.preview').click();
  152 |     await expect(page.getByTestId('dataset.snapshot_removal.acknowledgement')).not.toBeChecked();
  153 |     await page.getByTestId('dataset.snapshot_removal.acknowledgement').check();
  154 |     await page.getByTestId('dataset.snapshot_removal.continue').click();
  155 |     await page.getByTestId('dataset.snapshot_removal.final.confirm').click();
  156 |     await expect(page.getByTestId('dataset.snapshot_removal.error')).toContainText(copy['dataset.snapshot_removal.stale']);
  157 |     await expect(page.getByTestId('dataset.snapshot_removal.inventory')).toHaveCount(0);
  158 |     await expect(page.getByTestId('dataset.snapshot_removal.disable_plans')).not.toBeChecked();
  159 |     expect(f.previews).toHaveLength(3); expect(f.removals).toHaveLength(1);
  160 |     await page.getByTestId('dataset.snapshot_removal.preview').click();
  161 |     await expect(page.getByTestId('dataset.snapshot_removal.acknowledgement')).not.toBeChecked();
  162 |     expect(f.removals).toHaveLength(1);
  163 |   });
  164 | }
  165 | 
  166 | test('unknown removal outcome blocks a fresh preview and replay', async ({ page }) => {
```