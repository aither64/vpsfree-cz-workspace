# Syslog read-only source evidence

Captured 2026-10-20T20:12:50.656810+00:00. `GIT_NO_LAZY_FETCH=1` inherited by every local Git call. No source/ref mutation or test execution.

`git ls-tree a2384967b90f24d2470c9eb15f0e66d938df7e08 kernel/syslog_namespace.c` (exit 0):
```text
100644 blob e55346ef9a374d12966d4c10ae3d81fb0d9949c1	kernel/syslog_namespace.c

```

`git ls-tree 11058eb4fe1cba30653e8e643546c13bc8bcd792 kernel/syslog_namespace.c` (exit 0):
```text
100644 blob e55346ef9a374d12966d4c10ae3d81fb0d9949c1	kernel/syslog_namespace.c

```

`git ls-tree 1dfea587406b7dd79973831d1677fb2418e5e9aa kernel/syslog_namespace.c` (exit 0):
```text
100644 blob e55346ef9a374d12966d4c10ae3d81fb0d9949c1	kernel/syslog_namespace.c

```

`git ls-tree 296aabce459470a4c1b68ffd0c0c0920e563aaad kernel/syslog_namespace.c` (exit 0):
```text
(path absent)

```

`git ls-tree 7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e kernel/syslog_namespace.c` (exit 0):
```text
(path absent)

```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/syslog_namespace.c`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/syslog_namespace.c` (exit 0); selected numbered excerpts.

```text
1: // SPDX-License-Identifier: GPL-2.0
2: #include <linux/err.h>
3: #include <linux/mm.h>
4: #include <linux/kref.h>
5: #include <linux/slab.h>
6: #include <linux/sched/task.h>
7: #include <linux/cred.h>
8: #include <linux/syslog.h>
9: #include <linux/proc_ns.h>
10: #include <linux/printk_ringbuffer.h>
11: #include <linux/user_namespace.h>
12: #include <linux/syslog_namespace.h>
13:
14: int syslog_ns_setup_log_buf(struct syslog_namespace *ns,
15: 			     unsigned long new_log_buf_len);
16: void syslog_ns_log_buf_free(struct syslog_namespace *ns);
17:
18: static struct ucounts *inc_syslog_namespaces(struct user_namespace *ns)
19: {
20: 	return inc_ucount(ns, current_euid(), UCOUNT_SYSLOG_NAMESPACES);
21: }
22:
23: static void dec_syslog_namespaces(struct ucounts *ucounts)
24: {
25: 	dec_ucount(ucounts, UCOUNT_SYSLOG_NAMESPACES);
26: }
27:
28: int syslog_ns_setup_log_buf(struct syslog_namespace *ns,
29: 			     unsigned long new_log_buf_len)
30: {
31: 	struct printk_ringbuffer *ns_prb;
32: 	struct printk_info *infos;
33: 	unsigned int descs_count;
34: 	struct prb_desc *descs;
35: 	size_t descs_size, infos_size;
36: 	char *log_buf;
37:
38: 	descs_count = new_log_buf_len >> PRB_AVGBITS;
39: 	if (descs_count == 0) {
40: 		pr_err("log_buf_len: %lu too small\n", new_log_buf_len);
41: 		return -EINVAL;
42: 	}
43:
44: 	ns_prb = kvzalloc(sizeof(struct printk_ringbuffer), GFP_KERNEL);
45: 	if (unlikely(!ns_prb))
46: 		goto fail_no_mem;
47:
48: 	log_buf = kvzalloc(new_log_buf_len, GFP_KERNEL);
49: 	if (unlikely(!log_buf))
50: 		goto fail_free_prb;
51:
52: 	ns->log_buf = log_buf;
53: 	ns->log_buf_len = new_log_buf_len;
54:
55: 	descs_size = descs_count * sizeof(struct prb_desc);
56: 	descs = kvzalloc(descs_size, GFP_KERNEL);
57: 	if (unlikely(!descs))
58: 		goto fail_free_log_buf;
59:
60: 	infos_size = descs_count * sizeof(struct printk_info);
61: 	infos = kvzalloc(infos_size, GFP_KERNEL);
62: 	if (unlikely(!infos))
63: 		goto fail_free_descs;
64:
65: 	prb_init(ns_prb,
66: 		 log_buf, ilog2(ns->log_buf_len),
67: 		 descs, ilog2(descs_count),
68: 		 infos);
69:
70: 	ns->prb = ns_prb;
71:
72: 	if (ns == &init_syslog_ns)
73: 		prb = ns_prb;
74:
75: 	return 0;
76:
77: fail_free_descs:
78: 	kvfree(descs);
79: fail_free_log_buf:
80: 	kvfree(log_buf);
81: fail_free_prb:
82: 	kvfree(ns_prb);
83: fail_no_mem:
84: 	pr_err("syslog_ns_setup_log_buf: cannot allocate memory\n");
85: 	return -ENOMEM;
86: }
87:
88: void syslog_ns_log_buf_free(struct syslog_namespace *ns)
89: {
90: 	kvfree(ns->prb->desc_ring.descs);
91: 	kvfree(ns->prb->desc_ring.infos);
92: 	kvfree(ns->prb);
93: 	kvfree(ns->log_buf);
94: }
95:
96: void free_syslog_ns(struct kref *kref)
97: {
98: 	struct syslog_namespace *ns;
99:
100: 	ns = container_of(kref, struct syslog_namespace, kref);
101:
102: 	if (ns == &init_syslog_ns) {
103: 		BUG();
104: 		return;
105: 	}
106:
107: 	dec_syslog_namespaces(ns->ucounts);
108: 	put_syslog_ns(ns->parent);
109: 	put_user_ns(ns->user_ns);
110: 	ns_free_inum(&ns->ns);
111: 	syslog_ns_log_buf_free(ns);
112: 	kfree(ns);
113: }
114:
115: struct syslog_namespace *clone_syslog_ns(struct user_namespace *user_ns,
116: 					 struct syslog_namespace *old_ns, char *name)
117: {
118: 	struct syslog_namespace *ns;
119: 	struct ucounts *ucounts;
120: 	int err;
121:
122: 	err = -ENOSPC;
123: 	ucounts = inc_syslog_namespaces(user_ns);
124: 	if (!ucounts)
125: 		goto fail;
126:
127: 	err = -ENOMEM;
128: 	ns = kzalloc(sizeof(*ns), GFP_KERNEL);
129: 	if (!ns)
130: 		goto fail_dec;
131:
132: 	kref_init(&ns->kref);
133:
134: 	err = ns_alloc_inum(&ns->ns);
135: 	if (err)
136: 		goto fail_free_ns;
137:
138: 	ns->ucounts = ucounts;
139: 	ns->ns.ops = &syslogns_operations;
140: 	ns->user_ns = get_user_ns(user_ns);
141: 	ns->parent = get_syslog_ns(old_ns);
142:
143: 	ns->name = kstrdup(name, GFP_KERNEL);
144:
145: 	mutex_init(&ns->syslog_lock);
146: 	init_waitqueue_head(&ns->log_wait);
147: 	spin_lock_init(&ns->dump_list_lock);
148: 	INIT_LIST_HEAD(&ns->dump_list);
149: 	ns->dmesg_restrict = old_ns->dmesg_restrict;
150:
151: 	err = syslog_ns_setup_log_buf(ns, __LOG_BUF_LEN);
152: 	if (err)
153: 		goto fail_free_log_buf;
154:
155: 	return ns;
156:
157: fail_free_log_buf:
158: 	put_syslog_ns(ns->parent);
159: 	put_user_ns(ns->user_ns);
160: 	syslog_ns_log_buf_free(ns);
161: fail_free_ns:
162: 	kfree(ns);
163: fail_dec:
164: 	dec_syslog_namespaces(ucounts);
165: fail:
166: 	return ERR_PTR(err);
167:
168: }
169:
170: struct syslog_namespace *copy_syslog_ns(bool new, char *name,
171: 				  struct user_namespace *user_ns,
172: 				  struct syslog_namespace *old_ns)
173: {
174: 	struct syslog_namespace *new_ns;
175:
176: 	get_syslog_ns(old_ns);
177: 	if (!new)
178: 		return old_ns;
179:
180: 	new_ns = clone_syslog_ns(user_ns, old_ns, name);
181: 	put_syslog_ns(old_ns);
182:
183: 	return new_ns;
184: }
185:
186: static struct ns_common *syslogns_get(struct task_struct *task)
187: {
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:include/linux/syslog_namespace.h`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:include/linux/syslog_namespace.h` (exit 0); selected numbered excerpts.

```text
86: }
87:
88: extern const struct proc_ns_operations syslogns_operations;
89:
90: static inline struct syslog_namespace *to_syslog_ns(struct ns_common *ns)
91: {
92: 	return container_of(ns, struct syslog_namespace, ns);
93: }
94:
95: extern struct printk_ringbuffer *syslog_ns_create_ring_buffer(struct syslog_namespace *ns);
96:
97: #ifdef CONFIG_SYSLOG_NS
98:
99: extern struct syslog_namespace *copy_syslog_ns(bool new, char *name,
100: 					struct user_namespace *user_ns,
101: 					struct syslog_namespace *old_ns);
102:
103: extern int setup_syslog_namespace(struct syslog_namespace *ns);
104:
105: extern void free_syslog_ns(struct kref *kref);
106:
107: static inline struct syslog_namespace *get_syslog_ns(
108: 				struct syslog_namespace *ns)
109: {
110: 	if (ns && (ns != &init_syslog_ns))
111: 		kref_get(&ns->kref);
112: 	return ns;
113: }
114:
115: static inline void put_syslog_ns(struct syslog_namespace *ns)
116: {
117: 	if (ns && (ns != &init_syslog_ns))
118: 		kref_put(&ns->kref, free_syslog_ns);
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/nsproxy.c`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/nsproxy.c` (exit 0); selected numbered excerpts.

```text
124: 	new_nsp->time_ns = get_time_ns(tsk->nsproxy->time_ns);
125:
126: 	new_nsp->syslog_ns = copy_syslog_ns(tsk->syslog_ns_for_child, tsk->syslog_ns_for_child_name,
127: 				            user_ns, tsk->nsproxy->syslog_ns);
128: 	tsk->syslog_ns_for_child = false;
129: 	if (tsk->syslog_ns_for_child_name) {
130: 		kfree(tsk->syslog_ns_for_child_name);
131: 		tsk->syslog_ns_for_child_name = NULL;
132: 	}
133: 	if (IS_ERR(new_nsp->syslog_ns)) {
134: 		err = PTR_ERR(new_nsp->syslog_ns);
135: 		goto out_syslog;
136: 	}
137: 	return new_nsp;
138:
139: out_syslog:
140: 	if (new_nsp->time_ns_for_children)
141: 		put_time_ns(new_nsp->time_ns_for_children);
142: out_time:
143: 	put_net(new_nsp->net_ns);
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/printk/printk.c`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/printk/printk.c` (exit 0); selected numbered excerpts.

```text
1839: 		break;
1840: 	case SYSLOG_ACTION_NEW_NS:
1841: #ifdef CONFIG_SYSLOG_NS
1842: 		if (len > SYSLOG_NS_NAME_MAX_LENGTH) {
1843: 			error = -ENAMETOOLONG;
1844: 			break;
1845: 		}
1846: 		if (!len) {
1847: 			error = -EINVAL;
1848: 			break;
1849: 		}
1850: 		char *tmp;
1851: 		tmp = kmalloc(len+1, GFP_KERNEL);
1852: 		if (!tmp) {
1853: 			error = -ENOMEM;
1854: 			break;
1855: 		}
1856: 		tmp[len] = '\0';
1857: 		if (copy_from_user(tmp, buf, len)) {
1858: 			kfree(tmp);
1859: 			error = -EFAULT;
1860: 			break;
1861: 		}
1862: 		current->syslog_ns_for_child = true;
1863: 		current->syslog_ns_for_child_name = tmp;
1864: 		error = 0;
1865: 		pr_debug("syslog_ns: new syslog ns %s will be created next clone(0)\n", current->syslog_ns_for_child_name);
1866: #else
1867: 		error = -EINVAL;
1868: #endif
1869: 		break;
1870: 	default:
```

```text
2237: 		if (prefix_len) {
2238: 			text_len -= prefix_len;
2239: 			memmove(text, text + prefix_len, text_len);
2240: 		}
2241: 	}
2242:
2243: 	if (tag) {
2244: 		u16 name_len = strnlen(tag->name, SYSLOG_NS_NAME_MAX_LENGTH);
2245: 		u16 tag_len = name_len + 5; // "[ tag ] "
2246:
2247: 		if (text_len + tag_len > size)
2248: 			goto out;
2249:
2250: 		memmove(text + tag_len, text, text_len);
2251: 		memcpy(text, "[ ", 2);
2252: 		memcpy(text + 2, tag->name, name_len);
2253: 		memcpy(text + 2 + name_len, " ] ", 3);
2254: 		text_len += tag_len;
2255: 	}
2256: out:
```

```text
5078: struct syslog_namespace init_syslog_ns = {
5079: 	.user_ns = &init_user_ns,
5080: 	.ucounts = NULL,
5081: 	.kref = KREF_INIT(4),
5082: 	.parent = NULL,
5083: 	.name = "init_ns",
5084: 	.log_wait = __WAIT_QUEUE_HEAD_INITIALIZER(init_syslog_ns.log_wait),
5085: 	.log_buf_len = __LOG_BUF_LEN,
5086: 	.log_buf = __log_buf,
5087: 	.prb = &printk_rb_static,
5088: 	.clear_seq = {
5089: 		.latch		= SEQCNT_LATCH_ZERO(init_syslog_ns.clear_seq.latch),
5090: 		.val[0]		= 0,
5091: 		.val[1]		= 0,
5092: 	},
5093: 	.syslog_lock = __MUTEX_INITIALIZER(init_syslog_ns.syslog_lock),
5094: 	.syslog_seq = 0,
5095: 	.syslog_prev = 0,
5096: 	.syslog_partial = 0,
5097: 	.syslog_time = IS_ENABLED(CONFIG_PRINTK_TIME),
5098: 	.dump_list_lock = __SPIN_LOCK_UNLOCKED(init_syslog_ns.dump_list_lock),
5099: 	.dump_list = LIST_HEAD_INIT(init_syslog_ns.dump_list),
5100: #ifdef CONFIG_SYSLOG_NS
5101: 	.ns.ops = &syslogns_operations,
5102: 	.ns.inum = PROC_SYSLOG_INIT_INO,
5103: #endif
5104: #ifdef CONFIG_SECURITY_DMESG_RESTRICT
5105: 	.dmesg_restrict = 1,
5106: #else
5107: 	.dmesg_restrict = 0,
5108: #endif
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:include/linux/proc_ns.h`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:include/linux/proc_ns.h` (exit 0); selected numbered excerpts.

```text
55: extern int proc_alloc_inum(unsigned int *pino);
56: extern void proc_free_inum(unsigned int inum);
57:
58: #else /* CONFIG_PROC_FS */
59:
60: static inline int proc_alloc_inum(unsigned int *inum)
61: {
62: 	*inum = 1;
63: 	return 0;
64: }
65: static inline void proc_free_inum(unsigned int inum) {}
66:
67: #endif /* CONFIG_PROC_FS */
68:
69: static inline int ns_alloc_inum(struct ns_common *ns)
70: {
71: 	WRITE_ONCE(ns->stashed, NULL);
72: 	return proc_alloc_inum(&ns->inum);
73: }
74:
75: #define ns_free_inum(ns) proc_free_inum((ns)->inum)
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/printk/printk_ringbuffer.c`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/printk/printk_ringbuffer.c` (exit 0); selected numbered excerpts.

```text
2307: void prb_init(struct printk_ringbuffer *rb,
2308: 	      char *text_buf, unsigned int textbits,
2309: 	      struct prb_desc *descs, unsigned int descbits,
2310: 	      struct printk_info *infos)
2311: {
2312: 	memset(descs, 0, _DESCS_COUNT(descbits) * sizeof(descs[0]));
2313: 	memset(infos, 0, _DESCS_COUNT(descbits) * sizeof(infos[0]));
2314:
2315: 	rb->desc_ring.count_bits = descbits;
2316: 	rb->desc_ring.descs = descs;
2317: 	rb->desc_ring.infos = infos;
2318: 	atomic_long_set(&rb->desc_ring.head_id, DESC0_ID(descbits));
2319: 	atomic_long_set(&rb->desc_ring.tail_id, DESC0_ID(descbits));
2320: 	atomic_long_set(&rb->desc_ring.last_finalized_seq, 0);
2321:
2322: 	rb->text_data_ring.size_bits = textbits;
2323: 	rb->text_data_ring.data = text_buf;
2324: 	atomic_long_set(&rb->text_data_ring.head_lpos, BLK0_LPOS(textbits));
2325: 	atomic_long_set(&rb->text_data_ring.tail_lpos, BLK0_LPOS(textbits));
2326:
2327: 	atomic_long_set(&rb->fail, 0);
2328:
2329: 	atomic_long_set(&(descs[_DESCS_COUNT(descbits) - 1].state_var), DESC0_SV(descbits));
2330: 	descs[_DESCS_COUNT(descbits) - 1].text_blk_lpos.begin = FAILED_LPOS;
2331: 	descs[_DESCS_COUNT(descbits) - 1].text_blk_lpos.next = FAILED_LPOS;
2332:
2333: 	infos[0].seq = -(u64)_DESCS_COUNT(descbits);
2334: 	infos[_DESCS_COUNT(descbits) - 1].seq = 0;
2335: }
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:init/Kconfig`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:init/Kconfig` (exit 0); selected numbered excerpts.

```text
1347: config SYSLOG_NS
1348: 	bool "Syslog namespace"
1349: 	depends on USER_NS
1350: 	default n
1351: 	help
1352: 	  Syslog namespace
1353:
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/Makefile`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/Makefile` (exit 0); selected numbered excerpts.

```text
84: obj-$(CONFIG_SYSLOG_NS) += syslog_namespace.o
```

## Bounded official upstream HTTP check

Torvalds master resolved via https://api.github.com/repos/torvalds/linux/commits/master to `f47d223627f80cb7a1eb14c585fe6cb35de5e984` (committer date 2026-10-20T07:03:21Z).

- https://raw.githubusercontent.com/torvalds/linux/f47d223627f80cb7a1eb14c585fe6cb35de5e984/init/Kconfig: HTTP 200; SYSLOG_NS present: False.
- https://raw.githubusercontent.com/torvalds/linux/f47d223627f80cb7a1eb14c585fe6cb35de5e984/kernel/syslog_namespace.c: HTTP 404.

No claim is made about unsearched vendor forks or mailing-list patches. Current and exact Linux trees contain no root/kernel AGENTS.md; current and incident vpsAdminOS AGENTS.md and current docs/os/patch-series-policy.md were read. Exact Linux README/admin-guide README, fault-injection and livepatch documentation informed the proposed verification/delivery constraints. No missing source object was encountered in these reads.

## Accepted name-lifecycle scope and creator audit

Lead/architect accepted the bounded name lifecycle fix. The only exact new=true producer is the custom syscall after successful allocation/copy of a positive-length, terminated name buffer; no legitimate NULL-name creation path was found. An embedded first NUL can create an empty name and remains permitted. new=false bypasses duplication, including when its unused input name is NULL. Dynamic names are allocated by kstrdup or NULL on allocation failure; the static initial name is protected by the destructor guard.

`git grep` exact task-field producer/consumer audit (exit 0):
```text
1dfea587406b7dd79973831d1677fb2418e5e9aa:init/init_task.c:82:	.syslog_ns_for_child = false,
1dfea587406b7dd79973831d1677fb2418e5e9aa:init/init_task.c:83:	.syslog_ns_for_child_name = NULL,
1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/fork.c:187:	if (tsk->syslog_ns_for_child_name)
1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/fork.c:188:		kfree(tsk->syslog_ns_for_child_name);
1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/nsproxy.c:126:	new_nsp->syslog_ns = copy_syslog_ns(tsk->syslog_ns_for_child, tsk->syslog_ns_for_child_name,
1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/nsproxy.c:128:	tsk->syslog_ns_for_child = false;
1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/nsproxy.c:129:	if (tsk->syslog_ns_for_child_name) {
1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/nsproxy.c:130:		kfree(tsk->syslog_ns_for_child_name);
1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/nsproxy.c:131:		tsk->syslog_ns_for_child_name = NULL;
1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/printk/printk.c:1862:		current->syslog_ns_for_child = true;
1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/printk/printk.c:1863:		current->syslog_ns_for_child_name = tmp;
1dfea587406b7dd79973831d1677fb2418e5e9aa:kernel/printk/printk.c:1865:		pr_debug("syslog_ns: new syslog ns %s will be created next clone(0)\n", current->syslog_ns_for_child_name);
```
