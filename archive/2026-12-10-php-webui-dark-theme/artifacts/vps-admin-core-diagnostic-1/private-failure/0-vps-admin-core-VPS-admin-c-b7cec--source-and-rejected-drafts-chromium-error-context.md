# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: vps-admin-core.spec.cjs >> VPS admin core browser coverage >> list maintenance, migration and deletion preserve source and rejected drafts
- Location: specs/vps-admin-core.spec.cjs:287:3

# Error details

```
Error: expect(locator).toContainText(expected) failed

Locator: locator('#perex')
Timeout: 20000ms
- Expected substring  - 1
+ Received string     + 6

- Delete VPS #401
+
+
+                 Access forbidden
+                 You have to log in to be able to access vpsAdmin's functions
+
+             

Call log:
  - Expect "toContainText" with timeout 20000ms
  - waiting for locator('#perex')
    23 × locator resolved to <div id="perex" class="box">…</div>
       - unexpected value "

                Access forbidden
                You have to log in to be able to access vpsAdmin's functions

            "

```

```
AggregateError: Mock journey verification/cleanup failed: {"failures":[{"phase":"verify","errorClass":"Error","missing":[{"id":"detail.stop","min":1,"max":1,"count":0},{"id":"detail.start","min":1,"max":1,"count":0},{"id":"detail.restart","min":1,"max":1,"count":0},{"id":"detail.reset","min":1,"max":1,"count":0},{"id":"detail.poweroff","min":1,"max":1,"count":0},{"id":"detail.final-start","min":1,"max":1,"count":0},{"id":"delete","min":1,"max":1,"count":0},{"id":"resources","min":1,"max":1,"count":0},{"id":"interface","min":1,"max":1,"count":0},{"id":"network.disable","min":1,"max":1,"count":0}],"omittedMissing":4,"rejected":0,"rejectionDetails":[],"omittedRejections":0}],"omittedFailures":0}
```

# Test source

```ts
  1   | const fs = require('node:fs');
  2   | const path = require('node:path');
  3   | const crypto = require('node:crypto');
  4   | const { verificationSummary } = require('./mock-api.cjs');
  5   | 
  6   | const privateByteLimit = 1024 * 1024;
  7   | const privateEventLimit = 256;
  8   | 
  9   | // Diagnostic formatting only: these descriptors never participate in dispatch.
  10  | function descriptorPaths() {
  11  |   const paths = [];
  12  |   const visit = (description) => {
  13  |     for (const resource of Object.values(description.resources || {})) {
  14  |       for (const action of Object.values(resource.actions || {})) {
  15  |         if (typeof action.path === 'string' && /^\/v\d+\.\d+(?:\/(?:[a-z_][a-z0-9_]*|\{[a-z_]+\}))*$/.test(action.path)) {
  16  |           paths.push(action.path.slice(1).split('/'));
  17  |         }
  18  |       }
  19  |       visit(resource);
  20  |     }
  21  |   };
  22  |   for (const role of ['anonymous', 'user', 'admin']) {
  23  |     visit(JSON.parse(fs.readFileSync(path.join(__dirname, 'mock', 'metadata', `${role}.en.json`), 'utf8')).response);
  24  |   }
  25  |   return paths;
  26  | }
  27  | 
  28  | function privatePathname(value, templates) {
  29  |   if (typeof value !== 'string' || Buffer.byteLength(value) > 512 || !/^\/v\d+\.\d+(?:\/[^/?#\s\\]*)*$/.test(value)) {
  30  |     return { pathname: null, redacted: true };
  31  |   }
  32  |   const parts = value.slice(1).split('/');
  33  |   if (!templates.some((template) => template[0] === parts[0])) return { pathname: null, redacted: true };
  34  |   // Authentication endpoints carry opaque values even when a descriptor exists.
  35  |   if (parts.some((part) => /auth|token|password|secret|credential/i.test(part))) return { pathname: null, redacted: true };
  36  |   // Align complete descriptor shapes so a literal from another endpoint cannot
  37  |   // disguise a nonnumeric parameter. This never accepts or dispatches a call.
  38  |   let candidates = templates.filter((template) => template.length === parts.length
  39  |     && template.every((part, index) => /^\{[a-z_]+\}$/.test(part) || part === parts[index]));
  40  |   if (!candidates.length) return { pathname: null, redacted: true };
  41  |   const literals = (template) => template.filter((part) => !part.startsWith('{')).length;
  42  |   const mostLiteral = Math.max(...candidates.map(literals));
  43  |   candidates = candidates.filter((template) => literals(template) === mostLiteral);
  44  |   let redacted = false;
  45  |   const safe = parts.map((part, index) => {
  46  |     if (candidates.every((template) => template[index] === part) || /^\d+$/.test(part)) return part;
  47  |     redacted = true;
  48  |     return '[redacted]';
  49  |   }).join('/');
  50  |   return Buffer.byteLength(safe) < 512 ? { pathname: `/${safe}`, redacted } : { pathname: null, redacted: true };
  51  | }
  52  | 
  53  | function pathnameFingerprint(value, beginId) {
  54  |   const format = 'vpsadmin-fixture-path-v1';
  55  |   if (typeof value !== 'string' || !value.length || !value.isWellFormed()) return { format, unavailable: 'invalid' };
  56  |   if (Buffer.byteLength(value, 'utf8') > 16384) return { format, unavailable: 'oversize' };
  57  |   // Exact parsed pathname, before display formatting; the existing UUID salts
  58  |   // only this begin. NUL separators are bytes, not the two characters "\\0".
  59  |   const sha256 = crypto.createHash('sha256').update(`${format}\0${beginId}\0${value}`, 'utf8').digest('hex');
  60  |   return { format, sha256 };
  61  | }
  62  | 
  63  | // Keep original errors for callers, separately from the small display payload.
  64  | const teardownDetails = new WeakMap();
  65  | function teardownError(failures) {
  66  |   const details = failures.flatMap(({ phase, error }) => teardownDetails.get(error) || [{
  67  |     phase,
  68  |     errorClass: ['Error', 'AssertionError', 'TypeError', 'RangeError', 'SyntaxError', 'ReferenceError', 'AggregateError'].includes(error?.name) ? error.name : 'Error',
  69  |   }]);
  70  |   const diagnostic = { failures: details.slice(0, 3), omittedFailures: Math.max(0, details.length - 3) };
> 71  |   const error = new AggregateError(failures.map((failure) => failure.error), `Mock journey verification/cleanup failed: ${JSON.stringify(diagnostic)}`);
      |                 ^ AggregateError: Mock journey verification/cleanup failed: {"failures":[{"phase":"verify","errorClass":"Error","missing":[{"id":"detail.stop","min":1,"max":1,"count":0},{"id":"detail.start","min":1,"max":1,"count":0},{"id":"detail.restart","min":1,"max":1,"count":0},{"id":"detail.reset","min":1,"max":1,"count":0},{"id":"detail.poweroff","min":1,"max":1,"count":0},{"id":"detail.final-start","min":1,"max":1,"count":0},{"id":"delete","min":1,"max":1,"count":0},{"id":"resources","min":1,"max":1,"count":0},{"id":"interface","min":1,"max":1,"count":0},{"id":"network.disable","min":1,"max":1,"count":0}],"omittedMissing":4,"rejected":0,"rejectionDetails":[],"omittedRejections":0}],"omittedFailures":0}
  72  |   error.diagnostic = diagnostic;
  73  |   teardownDetails.set(error, details);
  74  |   return error;
  75  | }
  76  | 
  77  | class MockController {
  78  |   constructor(request) {
  79  |     this.request = request;
  80  |     this.origin = process.env.VPSADMIN_FIXTURE_CONTROL_URL || 'http://127.0.0.1:18990';
  81  |     this.headers = {
  82  |       'x-fixture-control': fs.readFileSync(process.env.VPSADMIN_FIXTURE_TOKEN_FILE, 'utf8').trim(),
  83  |     };
  84  |     this.privateReceipt = process.env.VPSADMIN_FIXTURE_PRIVATE_RECEIPT;
  85  |     this.privateBegin = null;
  86  |     this.captureFailed = false;
  87  |     if (this.privateReceipt !== undefined) {
  88  |       try {
  89  |         this.privateSuite = fs.realpathSync(path.join(__dirname, '..'));
  90  |         this.privateTemplates = descriptorPaths();
  91  |         this.privateScenarios = Object.keys(require('./mock/scenarios/index.cjs'));
  92  |       } catch (_) { this.captureFailed = true; }
  93  |     }
  94  |   }
  95  | 
  96  |   appendPrivate(record) {
  97  |     if (this.privateReceipt === undefined) return;
  98  |     let fd;
  99  |     try {
  100 |       if (!path.isAbsolute(this.privateReceipt) || !this.privateSuite || !this.privateTemplates) throw new Error();
  101 |       const directory = fs.lstatSync(path.dirname(this.privateReceipt));
  102 |       if (!directory.isDirectory() || directory.uid !== process.getuid() || (directory.mode & 0o777) !== 0o700) throw new Error();
  103 |       fd = fs.openSync(this.privateReceipt, fs.constants.O_RDWR | fs.constants.O_APPEND | fs.constants.O_CREAT | fs.constants.O_NOFOLLOW, 0o600);
  104 |       const stat = fs.fstatSync(fd);
  105 |       if (!stat.isFile() || stat.nlink !== 1 || stat.uid !== process.getuid() || (stat.mode & 0o777) !== 0o600 || stat.size > privateByteLimit) throw new Error();
  106 |       const previous = fs.readFileSync(fd, 'utf8');
  107 |       const line = `${JSON.stringify({ format: 1, ...record })}\n`;
  108 |       if (previous.split('\n').length - 1 >= privateEventLimit - 1 || stat.size + Buffer.byteLength(line) > privateByteLimit - 256) {
  109 |         const limit = '{"format":1,"kind":"capture-limit","complete":false,"omittedEvents":1}\n';
  110 |         if (!previous.includes('"kind":"capture-limit"') && stat.size + Buffer.byteLength(limit) <= privateByteLimit) fs.writeSync(fd, limit);
  111 |         throw new Error();
  112 |       }
  113 |       if (previous.includes('"kind":"capture-limit"')) throw new Error();
  114 |       fs.writeFileSync(fd, line);
  115 |       fs.fsyncSync(fd);
  116 |     } catch (_) { this.captureFailed = true; } finally {
  117 |       if (fd !== undefined) { try { fs.closeSync(fd); } catch (_) { this.captureFailed = true; } }
  118 |     }
  119 |   }
  120 | 
  121 |   captureVerification(result) {
  122 |     if (this.privateReceipt === undefined) return;
  123 |     this.privateVerified = true;
  124 |     const begun = this.privateBegin;
  125 |     const valid = begun && result?.scenario === begun.scenario && Number.isSafeInteger(result.rejected) && result.rejected >= 0
  126 |       && Array.isArray(result.rejectionDetails) && result.rejectionDetails.length === result.rejected;
  127 |     if (!valid) {
  128 |       this.captureFailed = true;
  129 |       this.appendPrivate({ kind: 'verify', ...begun, suite: this.privateSuite, complete: false, status: 'unavailable' });
  130 |       return;
  131 |     }
  132 |     let redactedPathnames = 0;
  133 |     const details = result.rejectionDetails.slice(0, 100).flatMap((row, index) => {
  134 |       const safe = verificationSummary({ rejectionDetails: [row] }).rejectionDetails[0];
  135 |       if (!safe || safe.ordinal !== index + 1) return [];
  136 |       const fingerprint = pathnameFingerprint(row.pathname, begun.begin_id);
  137 |       const formatted = privatePathname(row.pathname, this.privateTemplates || []);
  138 |       if (formatted.redacted) redactedPathnames += 1;
  139 |       return [{ ordinal: safe.ordinal, stage: safe.stage, category: safe.category, method: safe.method,
  140 |         pathname: formatted.pathname, pathname_fingerprint: fingerprint }];
  141 |     });
  142 |     const omittedRejections = result.rejected - details.length;
  143 |     const complete = !this.captureFailed && omittedRejections === 0 && redactedPathnames === 0;
  144 |     this.appendPrivate({ kind: 'verify', ...begun, suite: this.privateSuite, rejected: result.rejected,
  145 |       rejectionDetails: details, omittedRejections, redactedPathnames, complete });
  146 |     if (!complete) this.captureFailed = true;
  147 |   }
  148 | 
  149 |   async command(path, data) {
  150 |     const response = await this.request.post(`${this.origin}/__fixture/${path}`, { headers: this.headers, data });
  151 |     const result = await response.json();
  152 |     if (path === 'verify') {
  153 |       try { this.captureVerification(result); } catch (_) {
  154 |         this.captureFailed = true;
  155 |         this.appendPrivate({ kind: 'verify', ...this.privateBegin, suite: this.privateSuite, complete: false, status: 'unavailable' });
  156 |       }
  157 |     }
  158 |     if (!response.ok()) {
  159 |       if (path === 'verify' || path === 'reset') {
  160 |         const error = new Error(`Fixture ${path} failed`);
  161 |         if (typeof response.status === 'function') error.status = response.status();
  162 |         teardownDetails.set(error, [{ phase: path, errorClass: 'Error', ...(path === 'verify' ? verificationSummary(result) : {}) }]);
  163 |         throw error;
  164 |       }
  165 |       throw new Error(`Fixture ${path}: ${JSON.stringify(result)}`);
  166 |     }
  167 |     return result;
  168 |   }
  169 | 
  170 |   async begin(name) {
  171 |     const result = await this.command('begin', { scenario: name });
```