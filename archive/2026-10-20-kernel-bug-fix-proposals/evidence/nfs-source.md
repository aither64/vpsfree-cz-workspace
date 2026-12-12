# NFS read-only source evidence

Captured 2026-10-20T20:19:27.636099+00:00. Every Git child inherited `GIT_NO_LAZY_FETCH=1`. No source/ref mutation, builds or runtime/fault-injection tests.

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/nfs4proc.c`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/nfs4proc.c` exit 0; selected numbered excerpts.

```text
10557: struct nfs_free_stateid_data {
10558: 	struct nfs_server *server;
10559: 	struct nfs41_free_stateid_args args;
10560: 	struct nfs41_free_stateid_res res;
10561: };
10562:
10563: static void nfs41_free_stateid_prepare(struct rpc_task *task, void *calldata)
10564: {
10565: 	struct nfs_free_stateid_data *data = calldata;
10566: 	nfs4_setup_sequence(data->server->nfs_client,
10567: 			&data->args.seq_args,
10568: 			&data->res.seq_res,
10569: 			task);
10570: }
10571:
10572: static void nfs41_free_stateid_done(struct rpc_task *task, void *calldata)
10573: {
10574: 	struct nfs_free_stateid_data *data = calldata;
10575:
10576: 	nfs41_sequence_done(task, &data->res.seq_res);
10577:
10578: 	switch (task->tk_status) {
10579: 	case -NFS4ERR_DELAY:
10580: 		if (nfs4_async_handle_error(task, data->server, NULL, NULL) == -EAGAIN)
10581: 			rpc_restart_call_prepare(task);
10582: 	}
10583: }
10584:
10585: static void nfs41_free_stateid_release(void *calldata)
10586: {
10587: 	struct nfs_free_stateid_data *data = calldata;
10588: 	struct nfs_client *clp = data->server->nfs_client;
10589:
10590: 	nfs_sb_deactive(data->server->super);
10591: 	nfs_put_client(clp);
10592: 	kfree(calldata);
10593: }
10594:
10595: static const struct rpc_call_ops nfs41_free_stateid_ops = {
10596: 	.rpc_call_prepare = nfs41_free_stateid_prepare,
10597: 	.rpc_call_done = nfs41_free_stateid_done,
10598: 	.rpc_release = nfs41_free_stateid_release,
10599: };
10600:
10601: /**
10602:  * nfs41_free_stateid - perform a FREE_STATEID operation
10603:  *
10604:  * @server: server / transport on which to perform the operation
10605:  * @stateid: state ID to release
10606:  * @cred: credential
10607:  * @privileged: set to true if this call needs to be privileged
10608:  *
10609:  * Note: this function is always asynchronous.
10610:  */
10611: static int nfs41_free_stateid(struct nfs_server *server,
10612: 		const nfs4_stateid *stateid,
10613: 		const struct cred *cred,
10614: 		bool privileged)
10615: {
10616: 	struct rpc_message msg = {
10617: 		.rpc_proc = &nfs4_procedures[NFSPROC4_CLNT_FREE_STATEID],
10618: 		.rpc_cred = cred,
10619: 	};
10620: 	struct rpc_task_setup task_setup = {
10621: 		.rpc_client = server->client,
10622: 		.rpc_message = &msg,
10623: 		.callback_ops = &nfs41_free_stateid_ops,
10624: 		.flags = RPC_TASK_ASYNC | RPC_TASK_MOVEABLE,
10625: 	};
10626: 	struct nfs_free_stateid_data *data;
10627: 	struct rpc_task *task;
10628: 	struct nfs_client *clp = server->nfs_client;
10629:
10630: 	if (!refcount_inc_not_zero(&clp->cl_count))
10631: 		return -EIO;
10632: 	if (!nfs_sb_active(server->super)) {
10633: 		nfs_put_client(clp);
10634: 		return -EIO;
10635: 	}
10636:
10637: 	nfs4_state_protect(server->nfs_client, NFS_SP4_MACH_CRED_STATEID,
10638: 		&task_setup.rpc_client, &msg);
10639:
10640: 	dprintk("NFS call  free_stateid %p\n", stateid);
10641: 	data = kmalloc(sizeof(*data), GFP_KERNEL);
10642: 	if (!data)
10643: 		return -ENOMEM;
10644: 	data->server = server;
10645: 	nfs4_stateid_copy(&data->args.stateid, stateid);
10646:
10647: 	task_setup.callback_data = data;
10648:
10649: 	msg.rpc_argp = &data->args;
10650: 	msg.rpc_resp = &data->res;
10651: 	nfs4_init_sequence(&data->args.seq_args, &data->res.seq_res, 1, privileged);
10652: 	task = rpc_run_task(&task_setup);
10653: 	if (IS_ERR(task))
10654: 		return PTR_ERR(task);
10655: 	rpc_put_task(task);
10656: 	return 0;
10657: }
10658:
10659: static void
10660: nfs41_free_lock_state(struct nfs_server *server, struct nfs4_lock_state *lsp)
10661: {
10662: 	const struct cred *cred = lsp->ls_state->owner->so_cred;
10663:
10664: 	nfs41_free_stateid(server, &lsp->ls_stateid, cred, false);
10665: 	nfs4_free_lock_state(server, lsp);
10666: }
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/super.c`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/super.c` exit 0; selected numbered excerpts.

```text
193: bool nfs_sb_active(struct super_block *sb)
194: {
195: 	struct nfs_server *server = NFS_SB(sb);
196:
197: 	if (!atomic_inc_not_zero(&sb->s_active))
198: 		return false;
199: 	if (atomic_inc_return(&server->active) != 1)
200: 		atomic_dec(&sb->s_active);
201: 	return true;
202: }
203: EXPORT_SYMBOL_GPL(nfs_sb_active);
204:
205: void nfs_sb_deactive(struct super_block *sb)
206: {
207: 	struct nfs_server *server = NFS_SB(sb);
208:
209: 	if (atomic_dec_and_test(&server->active))
210: 		deactivate_super(sb);
211: }
212: EXPORT_SYMBOL_GPL(nfs_sb_deactive);
213:
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/client.c`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/client.c` exit 0; selected numbered excerpts.

```text
269: /*
270:  * Release a reference to a shared client record
271:  */
272: void nfs_put_client(struct nfs_client *clp)
273: {
274: 	struct nfs_net *nn;
275:
276: 	if (!clp)
277: 		return;
278:
279: 	nn = net_generic(clp->cl_net, nfs_net_id);
280:
281: 	if (refcount_dec_and_lock(&clp->cl_count, &nn->nfs_client_lock)) {
282: 		list_del(&clp->cl_share_link);
283: 		nfs_cb_idr_remove_locked(clp);
284: 		spin_unlock(&nn->nfs_client_lock);
285:
286: 		WARN_ON_ONCE(!list_empty(&clp->cl_superblocks));
287:
288: 		clp->rpc_ops->free_client(clp);
289: 	}
290: }
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:net/sunrpc/clnt.c`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:net/sunrpc/clnt.c` exit 0; selected numbered excerpts.

```text
1239: /**
1240:  * rpc_run_task - Allocate a new RPC task, then run rpc_execute against it
1241:  * @task_setup_data: pointer to task initialisation data
1242:  */
1243: struct rpc_task *rpc_run_task(const struct rpc_task_setup *task_setup_data)
1244: {
1245: 	struct rpc_task *task;
1246:
1247: 	task = rpc_new_task(task_setup_data);
1248: 	if (IS_ERR(task))
1249: 		return task;
1250:
1251: 	if (!RPC_IS_ASYNC(task))
1252: 		task->tk_flags |= RPC_TASK_CRED_NOREF;
1253:
1254: 	rpc_task_set_client(task, task_setup_data->rpc_client);
1255: 	rpc_task_set_rpc_message(task, task_setup_data->rpc_message);
1256:
1257: 	if (task->tk_action == NULL)
1258: 		rpc_call_start(task);
1259:
1260: 	atomic_inc(&task->tk_count);
1261: 	rpc_execute(task);
1262: 	return task;
1263: }
1264: EXPORT_SYMBOL_GPL(rpc_run_task);
1265:
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:net/sunrpc/sched.c`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:net/sunrpc/sched.c` exit 0; selected numbered excerpts.

```text
891: void rpc_release_calldata(const struct rpc_call_ops *ops, void *calldata)
892: {
893: 	if (ops->rpc_release != NULL)
894: 		ops->rpc_release(calldata);
895: }
```

```text
1129: static struct rpc_task *rpc_alloc_task(void)
1130: {
1131: 	struct rpc_task *task;
1132:
1133: 	task = kmem_cache_alloc(rpc_task_slabp, rpc_task_gfp_mask());
1134: 	if (task)
1135: 		return task;
1136: 	return mempool_alloc(rpc_task_mempool, GFP_NOWAIT);
1137: }
1138:
1139: /*
1140:  * Create a new task for the specified client.
1141:  */
1142: struct rpc_task *rpc_new_task(const struct rpc_task_setup *setup_data)
1143: {
1144: 	struct rpc_task	*task = setup_data->task;
1145: 	unsigned short flags = 0;
1146:
1147: 	if (task == NULL) {
1148: 		task = rpc_alloc_task();
1149: 		if (task == NULL) {
1150: 			rpc_release_calldata(setup_data->callback_ops,
1151: 					     setup_data->callback_data);
1152: 			return ERR_PTR(-ENOMEM);
1153: 		}
1154: 		flags = RPC_TASK_DYNAMIC;
1155: 	}
1156:
1157: 	rpc_init_task(task, setup_data);
1158: 	task->tk_flags |= flags;
1159: 	return task;
```

```text
1181: static void rpc_free_task(struct rpc_task *task)
1182: {
1183: 	unsigned short tk_flags = task->tk_flags;
1184:
1185: 	put_rpccred(task->tk_op_cred);
1186: 	rpc_release_calldata(task->tk_ops, task->tk_calldata);
1187:
1188: 	if (tk_flags & RPC_TASK_DYNAMIC)
1189: 		mempool_free(task, rpc_task_mempool);
1190: }
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/nfs4_fs.h`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/nfs4_fs.h` exit 0; selected numbered excerpts.

```text
365: static inline bool
366: _nfs4_state_protect(struct nfs_client *clp, unsigned long sp4_mode,
367: 		    struct rpc_clnt **clntp, struct rpc_message *msg)
368: {
369: 	rpc_authflavor_t flavor;
370:
371: 	if (sp4_mode == NFS_SP4_MACH_CRED_CLEANUP ||
372: 	    sp4_mode == NFS_SP4_MACH_CRED_PNFS_CLEANUP) {
373: 		/* Using machine creds for cleanup operations
374: 		 * is only relevent if the client credentials
375: 		 * might expire. So don't bother for
376: 		 * RPC_AUTH_UNIX.  If file was only exported to
377: 		 * sec=sys, the PUTFH would fail anyway.
378: 		 */
379: 		if ((*clntp)->cl_auth->au_flavor == RPC_AUTH_UNIX)
380: 			return false;
381: 	}
382: 	if (test_bit(sp4_mode, &clp->cl_sp4_flags)) {
383: 		msg->rpc_cred = rpc_machine_cred();
384:
385: 		flavor = clp->cl_rpcclient->cl_auth->au_flavor;
386: 		WARN_ON_ONCE(flavor != RPC_AUTH_GSS_KRB5I &&
387: 			     flavor != RPC_AUTH_GSS_KRB5P);
388: 		*clntp = clp->cl_rpcclient;
389:
390: 		return true;
391: 	}
392: 	return false;
393: }
394:
395: /*
396:  * Function responsible for determining if an rpc_message should use the
397:  * machine cred under SP4_MACH_CRED and if so switching the credential and
398:  * authflavor (using the nfs_client's rpc_clnt which will be krb5i/p).
399:  * Should be called before rpc_call_sync/rpc_call_async.
400:  */
401: static inline void
402: nfs4_state_protect(struct nfs_client *clp, unsigned long sp4_mode,
403: 		   struct rpc_clnt **clntp, struct rpc_message *msg)
404: {
405: 	_nfs4_state_protect(clp, sp4_mode, clntp, msg);
406: }
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/Makefile`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/Makefile` exit 0; selected numbered excerpts.

```text
25: obj-$(CONFIG_NFS_V4) += nfsv4.o
26: CFLAGS_nfs4trace.o += -I$(src)
27: nfsv4-y := nfs4proc.o nfs4xdr.o nfs4state.o nfs4renewd.o nfs4super.o nfs4file.o \
28: 	  delegation.o nfs4idmap.o callback.o callback_xdr.o callback_proc.o \
29: 	  nfs4namespace.o nfs4getroot.o nfs4client.o nfs4session.o \
30: 	  dns_resolve.o nfs4trace.o
31: nfsv4-$(CONFIG_NFS_USE_LEGACY_DNS) += cache_lib.o
32: nfsv4-$(CONFIG_SYSCTL)	+= nfs4sysctl.o
33: nfsv4-$(CONFIG_NFS_V4_1)	+= pnfs.o pnfs_dev.o pnfs_nfs.o
34: nfsv4-$(CONFIG_NFS_V4_2)	+= nfs42proc.o nfs42xattr.o
35:
36: obj-$(CONFIG_PNFS_FILE_LAYOUT) += filelayout/
```

## `1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/Kconfig`
`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/Kconfig` exit 0; selected numbered excerpts.

```text
79: 	depends on NFS_FS
80: 	select KEYS
81: 	help
82: 	  This option enables support for version 4 of the NFS protocol
83: 	  (RFC 3530) in the kernel's NFS client.
84:
85: 	  To mount NFS servers using NFSv4, you also need to install user
86: 	  space programs which can be found in the Linux nfs-utils package,
87: 	  available from http://linux-nfs.org/.
88:
89: 	  If unsure, say Y.
90:
91: config NFS_SWAP
92: 	bool "Provide swap over NFS support"
93: 	default n
94: 	depends on NFS_FS && SWAP
95: 	select SUNRPC_SWAP
96: 	help
97: 	  This option enables swapon to work on files located on NFS mounts.
98:
99: config NFS_V4_1
100: 	bool "NFS client support for NFSv4.1"
101: 	depends on NFS_V4
102: 	select SUNRPC_BACKCHANNEL
103: 	help
104: 	  This option enables support for minor version 1 of the NFSv4 protocol
105: 	  (RFC 5661) in the kernel's NFS client.
106:
107: 	  If unsure, say N.
108:
109: config NFS_V4_2
110: 	bool "NFS client support for NFSv4.2"
111: 	depends on NFS_V4_1
112: 	help
113: 	  This option enables support for minor version 2 of the NFSv4 protocol
114: 	  in the kernel's NFS client.
115:
116: 	  If unsure, say N.
117:
118: config PNFS_FILE_LAYOUT
```

## `a2384967b90f24d2470c9eb15f0e66d938df7e08:fs/nfs/nfs4proc.c`
`git show a2384967b90f24d2470c9eb15f0e66d938df7e08:fs/nfs/nfs4proc.c` exit 0; selected numbered excerpts.

```text
10583: static void nfs41_free_stateid_release(void *calldata)
10584: {
10585: 	struct nfs_free_stateid_data *data = calldata;
10586: 	struct nfs_client *clp = data->server->nfs_client;
10587:
10588: 	nfs_put_client(clp);
10589: 	kfree(calldata);
10590: }
10591:
10592: static const struct rpc_call_ops nfs41_free_stateid_ops = {
10593: 	.rpc_call_prepare = nfs41_free_stateid_prepare,
10594: 	.rpc_call_done = nfs41_free_stateid_done,
10595: 	.rpc_release = nfs41_free_stateid_release,
10596: };
10597:
10598: /**
10599:  * nfs41_free_stateid - perform a FREE_STATEID operation
10600:  *
10601:  * @server: server / transport on which to perform the operation
10602:  * @stateid: state ID to release
10603:  * @cred: credential
10604:  * @privileged: set to true if this call needs to be privileged
10605:  *
10606:  * Note: this function is always asynchronous.
10607:  */
10608: static int nfs41_free_stateid(struct nfs_server *server,
10609: 		const nfs4_stateid *stateid,
10610: 		const struct cred *cred,
10611: 		bool privileged)
10612: {
10613: 	struct rpc_message msg = {
10614: 		.rpc_proc = &nfs4_procedures[NFSPROC4_CLNT_FREE_STATEID],
10615: 		.rpc_cred = cred,
10616: 	};
10617: 	struct rpc_task_setup task_setup = {
10618: 		.rpc_client = server->client,
10619: 		.rpc_message = &msg,
10620: 		.callback_ops = &nfs41_free_stateid_ops,
10621: 		.flags = RPC_TASK_ASYNC | RPC_TASK_MOVEABLE,
10622: 	};
10623: 	struct nfs_free_stateid_data *data;
10624: 	struct rpc_task *task;
10625: 	struct nfs_client *clp = server->nfs_client;
10626:
10627: 	if (!refcount_inc_not_zero(&clp->cl_count))
10628: 		return -EIO;
10629:
10630: 	nfs4_state_protect(server->nfs_client, NFS_SP4_MACH_CRED_STATEID,
10631: 		&task_setup.rpc_client, &msg);
10632:
10633: 	dprintk("NFS call  free_stateid %p\n", stateid);
10634: 	data = kmalloc(sizeof(*data), GFP_KERNEL);
10635: 	if (!data)
10636: 		return -ENOMEM;
10637: 	data->server = server;
10638: 	nfs4_stateid_copy(&data->args.stateid, stateid);
10639:
10640: 	task_setup.callback_data = data;
10641:
10642: 	msg.rpc_argp = &data->args;
10643: 	msg.rpc_resp = &data->res;
10644: 	nfs4_init_sequence(&data->args.seq_args, &data->res.seq_res, 1, privileged);
10645: 	task = rpc_run_task(&task_setup);
10646: 	if (IS_ERR(task))
10647: 		return PTR_ERR(task);
10648: 	rpc_put_task(task);
10649: 	return 0;
```

## `563bbb35e8753e1bb34dad19ebeec8962ee3c1cd:fs/nfs/nfs4proc.c`
`git show 563bbb35e8753e1bb34dad19ebeec8962ee3c1cd:fs/nfs/nfs4proc.c` exit 0; selected numbered excerpts.

```text
10584: static void nfs41_free_stateid_release(void *calldata)
10585: {
10586: 	struct nfs_free_stateid_data *data = calldata;
10587: 	struct nfs_client *clp = data->server->nfs_client;
10588:
10589: 	nfs_sb_deactive(data->server->super);
10590: 	nfs_put_client(clp);
10591: 	kfree(calldata);
10592: }
10593:
10594: static const struct rpc_call_ops nfs41_free_stateid_ops = {
10595: 	.rpc_call_prepare = nfs41_free_stateid_prepare,
10596: 	.rpc_call_done = nfs41_free_stateid_done,
10597: 	.rpc_release = nfs41_free_stateid_release,
10598: };
10599:
10600: /**
10601:  * nfs41_free_stateid - perform a FREE_STATEID operation
10602:  *
10603:  * @server: server / transport on which to perform the operation
10604:  * @stateid: state ID to release
10605:  * @cred: credential
10606:  * @privileged: set to true if this call needs to be privileged
10607:  *
10608:  * Note: this function is always asynchronous.
10609:  */
10610: static int nfs41_free_stateid(struct nfs_server *server,
10611: 		const nfs4_stateid *stateid,
10612: 		const struct cred *cred,
10613: 		bool privileged)
10614: {
10615: 	struct rpc_message msg = {
10616: 		.rpc_proc = &nfs4_procedures[NFSPROC4_CLNT_FREE_STATEID],
10617: 		.rpc_cred = cred,
10618: 	};
10619: 	struct rpc_task_setup task_setup = {
10620: 		.rpc_client = server->client,
10621: 		.rpc_message = &msg,
10622: 		.callback_ops = &nfs41_free_stateid_ops,
10623: 		.flags = RPC_TASK_ASYNC | RPC_TASK_MOVEABLE,
10624: 	};
10625: 	struct nfs_free_stateid_data *data;
10626: 	struct rpc_task *task;
10627: 	struct nfs_client *clp = server->nfs_client;
10628:
10629: 	if (!refcount_inc_not_zero(&clp->cl_count))
10630: 		return -EIO;
10631: 	if (!nfs_sb_active(server->super)) {
10632: 		nfs_put_client(clp);
10633: 		return -EIO;
10634: 	}
10635:
10636: 	nfs4_state_protect(server->nfs_client, NFS_SP4_MACH_CRED_STATEID,
10637: 		&task_setup.rpc_client, &msg);
10638:
10639: 	dprintk("NFS call  free_stateid %p\n", stateid);
10640: 	data = kmalloc(sizeof(*data), GFP_KERNEL);
10641: 	if (!data) {
10642: 		nfs_sb_deactive(server->super);
10643: 		nfs_put_client(clp);
10644: 		return -ENOMEM;
10645: 	}
10646: 	data->server = server;
10647: 	nfs4_stateid_copy(&data->args.stateid, stateid);
10648:
10649: 	task_setup.callback_data = data;
10650:
10651: 	msg.rpc_argp = &data->args;
10652: 	msg.rpc_resp = &data->res;
10653: 	nfs4_init_sequence(&data->args.seq_args, &data->res.seq_res, 1, privileged);
10654: 	task = rpc_run_task(&task_setup);
10655: 	if (IS_ERR(task))
10656: 		return PTR_ERR(task);
10657: 	rpc_put_task(task);
10658: 	return 0;
```

## `fc37ccc43227ab8eef70b50660a081f2615d0ead:fs/nfs/nfs4proc.c`
`git show fc37ccc43227ab8eef70b50660a081f2615d0ead:fs/nfs/nfs4proc.c` exit 0; selected numbered excerpts.

```text
10649: vpsadminos_nfs_freeid_release(struct nfs_free_stateid_data *data,
10650: 			      struct vpsadminos_nfs_free_stateid_operation *operation)
10651: {
10652: 	struct vpsadminos_nfs_free_stateid_control *control = operation->control;
10653: 	struct rpc_clnt *rpc_client = operation->rpc_client;
10654: 	struct nfs_server *server = operation->server;
10655: 	struct nfs_client *clp = operation->clp;
10656: 	bool wake = false;
10657:
10658: 	spin_lock(&control->lock);
10659: 	if (WARN_ON_ONCE(list_empty(&operation->node))) {
10660: 		spin_unlock(&control->lock);
10661: 	} else {
10662: 		list_del_init(&operation->node);
10663: 		if (WARN_ON_ONCE(!control->inflight))
10664: 			control->inflight = 0;
10665: 		else if (!--control->inflight)
10666: 			wake = true;
10667: 		spin_unlock(&control->lock);
10668: 	}
10669:
10670: 	/* klp_shadow_free() schedules the record for RCU reclamation. */
10671: 	klp_shadow_free(data, VPSADMINOS_NFS_FREE_STATEID_DATA_SHADOW_ID,
10672: 			NULL);
10673: 	rpc_release_client(rpc_client);
10674: 	nfs_sb_deactive(server->super);
10675: 	nfs_put_client(clp);
10676: 	kfree(data);
10677:
10678: 	if (wake) {
10679: 		/* Pairs the zero transition with wait_var_event_timeout(). */
10680: 		smp_mb();
10681: 		wake_up_var(&control->inflight);
10682: 	}
10683: }
10684: #endif
```

## `fc37ccc43227ab8eef70b50660a081f2615d0ead:fs/nfs/nfs4proc.c`
`git show fc37ccc43227ab8eef70b50660a081f2615d0ead:fs/nfs/nfs4proc.c` exit 0; selected numbered excerpts.

```text
10740: static void nfs41_free_stateid_release(void *calldata)
10741: {
10742: 	struct nfs_free_stateid_data *data = calldata;
10743: 	struct nfs_client *clp;
10744:
10745: #ifdef CONFIG_LIVEPATCH
10746: 	if (vpsadminos_nfs_free_stateid_control_get()) {
10747: 		struct vpsadminos_nfs_free_stateid_operation *operation;
10748:
10749: 		operation = vpsadminos_nfs_free_stateid_operation_get(data);
10750: 		if (operation)
10751: 			vpsadminos_nfs_freeid_release(data, operation);
10752: 		else
10753: 			/*
10754: 			 * Legacy calldata has no server pin, so even reading server
10755: 			 * here can race its RCU free.  Accept the one client reference
10756: 			 * as a bounded activation-time leak and free only calldata.
10757: 			 */
10758: 			kfree(data);
10759: 		return;
10760: 	}
10761: #endif
10762: 	clp = data->server->nfs_client;
10763: 	nfs_sb_deactive(data->server->super);
10764: 	nfs_put_client(clp);
10765: 	kfree(calldata);
```

```text
10774: #ifdef CONFIG_LIVEPATCH
10775: static int
10776: vpsadminos_nfs_freeid(struct vpsadminos_nfs_free_stateid_control *control,
10777: 		      struct nfs_server *server,
10778: 		      const nfs4_stateid *stateid,
10779: 		      const struct cred *cred, bool privileged)
10780: {
10781: 	struct rpc_message msg = {
10782: 		.rpc_proc = &nfs4_procedures[NFSPROC4_CLNT_FREE_STATEID],
10783: 		.rpc_cred = cred,
10784: 	};
10785: 	struct rpc_task_setup task_setup = {
10786: 		.rpc_client = server->client,
10787: 		.rpc_message = &msg,
10788: 		.callback_ops = &nfs41_free_stateid_ops,
10789: 		.flags = RPC_TASK_ASYNC | RPC_TASK_MOVEABLE,
10790: 	};
10791: 	struct vpsadminos_nfs_free_stateid_operation_init operation_init = {
10792: 		.control = control,
10793: 		.server = server,
10794: 	};
10795: 	struct vpsadminos_nfs_free_stateid_operation *operation;
10796: 	struct nfs_free_stateid_data *data;
10797: 	struct nfs_client *clp = server->nfs_client;
10798: 	struct rpc_task *task;
10799: 	int ret;
10800:
10801: 	mutex_lock(&control->gate);
10802: 	if (!control->active) {
10803: 		ret = -EAGAIN;
10804: 		goto out_unlock;
10805: 	}
10806: 	if (!refcount_inc_not_zero(&clp->cl_count)) {
10807: 		ret = -EIO;
10808: 		goto out_unlock;
10809: 	}
10810: 	if (!nfs_sb_active(server->super)) {
10811: 		ret = -EIO;
10812: 		goto out_put_client;
10813: 	}
10814:
10815: 	nfs4_state_protect(clp, NFS_SP4_MACH_CRED_STATEID,
10816: 			   &task_setup.rpc_client, &msg);
10817:
10818: 	data = kmalloc(sizeof(*data), GFP_KERNEL);
10819: 	if (!data) {
10820: 		ret = -ENOMEM;
10821: 		goto out_deactive;
10822: 	}
10823: 	data->server = server;
10824: 	nfs4_stateid_copy(&data->args.stateid, stateid);
10825:
10826: 	task_setup.callback_data = data;
10827: 	msg.rpc_argp = &data->args;
10828: 	msg.rpc_resp = &data->res;
10829: 	nfs4_init_sequence(&data->args.seq_args, &data->res.seq_res, 1,
10830: 			   privileged);
10831:
10832: 	refcount_inc(&task_setup.rpc_client->cl_count);
10833: 	operation_init.clp = clp;
10834: 	operation_init.rpc_client = task_setup.rpc_client;
10835: 	operation = klp_shadow_alloc(data,
10836: 				     VPSADMINOS_NFS_FREE_STATEID_DATA_SHADOW_ID,
10837: 				     sizeof(*operation), GFP_KERNEL,
10838: 				     vpsadminos_nfs_free_stateid_operation_ctor,
10839: 				     &operation_init);
10840: 	if (!operation) {
10841: 		ret = -ENOMEM;
10842: 		goto out_release_rpc_client;
10843: 	}
10844:
10845: 	spin_lock(&control->lock);
10846: 	list_add_tail(&operation->node, &control->operations);
10847: 	control->inflight++;
10848: 	spin_unlock(&control->lock);
10849:
10850: 	dprintk("NFS call  free_stateid %p\n", stateid);
10851: 	task = rpc_run_task(&task_setup);
10852: 	if (IS_ERR(task)) {
10853: 		ret = PTR_ERR(task);
10854: 	} else {
10855: 		rpc_put_task(task);
10856: 		ret = 0;
10857: 	}
10858: 	mutex_unlock(&control->gate);
10859: 	return ret;
10860:
10861: out_release_rpc_client:
10862: 	rpc_release_client(task_setup.rpc_client);
10863: 	kfree(data);
10864: out_deactive:
10865: 	nfs_sb_deactive(server->super);
10866: out_put_client:
10867: 	nfs_put_client(clp);
10868: out_unlock:
10869: 	mutex_unlock(&control->gate);
10870: 	return ret;
```

```text
10902: #ifdef CONFIG_LIVEPATCH
10903: 	struct vpsadminos_nfs_free_stateid_control *control;
10904:
10905: 	control = vpsadminos_nfs_free_stateid_control_get();
10906: 	if (control)
10907: 		return vpsadminos_nfs_freeid(control, server, stateid, cred,
10908: 					       privileged);
10909: #endif
10910:
10911: 	if (!refcount_inc_not_zero(&clp->cl_count))
10912: 		return -EIO;
10913: 	if (!nfs_sb_active(server->super)) {
10914: 		nfs_put_client(clp);
10915: 		return -EIO;
10916: 	}
10917:
10918: 	nfs4_state_protect(server->nfs_client, NFS_SP4_MACH_CRED_STATEID,
10919: 		&task_setup.rpc_client, &msg);
10920:
10921: 	dprintk("NFS call  free_stateid %p\n", stateid);
10922: 	data = kmalloc(sizeof(*data), GFP_KERNEL);
10923: 	if (!data)
10924: 		return -ENOMEM;
10925: 	data->server = server;
10926: 	nfs4_stateid_copy(&data->args.stateid, stateid);
10927:
10928: 	task_setup.callback_data = data;
10929:
10930: 	msg.rpc_argp = &data->args;
10931: 	msg.rpc_resp = &data->res;
10932: 	nfs4_init_sequence(&data->args.seq_args, &data->res.seq_res, 1, privileged);
10933: 	task = rpc_run_task(&task_setup);
10934: 	if (IS_ERR(task))
10935: 		return PTR_ERR(task);
10936: 	rpc_put_task(task);
10937: 	return 0;
```

## Stable/custom function matrix

`git show 296aabce459470a4c1b68ffd0c0c0920e563aaad:fs/nfs/nfs4proc.c` exit 0.
```text
10623: 	struct nfs_free_stateid_data *data;
10624: 	struct rpc_task *task;
10625: 	struct nfs_client *clp = server->nfs_client;
10626:
10627: 	if (!refcount_inc_not_zero(&clp->cl_count))
10628: 		return -EIO;
10629:
10630: 	nfs4_state_protect(server->nfs_client, NFS_SP4_MACH_CRED_STATEID,
10631: 		&task_setup.rpc_client, &msg);
10632:
10633: 	dprintk("NFS call  free_stateid %p\n", stateid);
10634: 	data = kmalloc(sizeof(*data), GFP_KERNEL);
10635: 	if (!data)
10636: 		return -ENOMEM;
10637: 	data->server = server;
10638: 	nfs4_stateid_copy(&data->args.stateid, stateid);
10639:
10640: 	task_setup.callback_data = data;
10641:
10642: 	msg.rpc_argp = &data->args;
10643: 	msg.rpc_resp = &data->res;
10644: 	nfs4_init_sequence(&data->args.seq_args, &data->res.seq_res, 1, privileged);
10645: 	task = rpc_run_task(&task_setup);
10646: 	if (IS_ERR(task))
10647: 		return PTR_ERR(task);
10648: 	rpc_put_task(task);
10649: 	return 0;
10650: }
```

`git show 7fdb7c1824a1f9979d648d7ae28ac446bcee9c6e:fs/nfs/nfs4proc.c` exit 0.
```text
10626: 	struct nfs_free_stateid_data *data;
10627: 	struct rpc_task *task;
10628: 	struct nfs_client *clp = server->nfs_client;
10629:
10630: 	if (!refcount_inc_not_zero(&clp->cl_count))
10631: 		return -EIO;
10632: 	if (!nfs_sb_active(server->super)) {
10633: 		nfs_put_client(clp);
10634: 		return -EIO;
10635: 	}
10636:
10637: 	nfs4_state_protect(server->nfs_client, NFS_SP4_MACH_CRED_STATEID,
10638: 		&task_setup.rpc_client, &msg);
10639:
10640: 	dprintk("NFS call  free_stateid %p\n", stateid);
10641: 	data = kmalloc(sizeof(*data), GFP_KERNEL);
10642: 	if (!data)
10643: 		return -ENOMEM;
10644: 	data->server = server;
10645: 	nfs4_stateid_copy(&data->args.stateid, stateid);
10646:
10647: 	task_setup.callback_data = data;
10648:
10649: 	msg.rpc_argp = &data->args;
10650: 	msg.rpc_resp = &data->res;
10651: 	nfs4_init_sequence(&data->args.seq_args, &data->res.seq_res, 1, privileged);
10652: 	task = rpc_run_task(&task_setup);
10653: 	if (IS_ERR(task))
10654: 		return PTR_ERR(task);
10655: 	rpc_put_task(task);
10656: 	return 0;
10657: }
```

`git show 11058eb4fe1cba30653e8e643546c13bc8bcd792:fs/nfs/nfs4proc.c` exit 0.
```text
10626: 	struct nfs_free_stateid_data *data;
10627: 	struct rpc_task *task;
10628: 	struct nfs_client *clp = server->nfs_client;
10629:
10630: 	if (!refcount_inc_not_zero(&clp->cl_count))
10631: 		return -EIO;
10632: 	if (!nfs_sb_active(server->super)) {
10633: 		nfs_put_client(clp);
10634: 		return -EIO;
10635: 	}
10636:
10637: 	nfs4_state_protect(server->nfs_client, NFS_SP4_MACH_CRED_STATEID,
10638: 		&task_setup.rpc_client, &msg);
10639:
10640: 	dprintk("NFS call  free_stateid %p\n", stateid);
10641: 	data = kmalloc(sizeof(*data), GFP_KERNEL);
10642: 	if (!data)
10643: 		return -ENOMEM;
10644: 	data->server = server;
10645: 	nfs4_stateid_copy(&data->args.stateid, stateid);
10646:
10647: 	task_setup.callback_data = data;
10648:
10649: 	msg.rpc_argp = &data->args;
10650: 	msg.rpc_resp = &data->res;
10651: 	nfs4_init_sequence(&data->args.seq_args, &data->res.seq_res, 1, privileged);
10652: 	task = rpc_run_task(&task_setup);
10653: 	if (IS_ERR(task))
10654: 		return PTR_ERR(task);
10655: 	rpc_put_task(task);
10656: 	return 0;
10657: }
```

`git show 1dfea587406b7dd79973831d1677fb2418e5e9aa:fs/nfs/nfs4proc.c` exit 0.
```text
10626: 	struct nfs_free_stateid_data *data;
10627: 	struct rpc_task *task;
10628: 	struct nfs_client *clp = server->nfs_client;
10629:
10630: 	if (!refcount_inc_not_zero(&clp->cl_count))
10631: 		return -EIO;
10632: 	if (!nfs_sb_active(server->super)) {
10633: 		nfs_put_client(clp);
10634: 		return -EIO;
10635: 	}
10636:
10637: 	nfs4_state_protect(server->nfs_client, NFS_SP4_MACH_CRED_STATEID,
10638: 		&task_setup.rpc_client, &msg);
10639:
10640: 	dprintk("NFS call  free_stateid %p\n", stateid);
10641: 	data = kmalloc(sizeof(*data), GFP_KERNEL);
10642: 	if (!data)
10643: 		return -ENOMEM;
10644: 	data->server = server;
10645: 	nfs4_stateid_copy(&data->args.stateid, stateid);
10646:
10647: 	task_setup.callback_data = data;
10648:
10649: 	msg.rpc_argp = &data->args;
10650: 	msg.rpc_resp = &data->res;
10651: 	nfs4_init_sequence(&data->args.seq_args, &data->res.seq_res, 1, privileged);
10652: 	task = rpc_run_task(&task_setup);
10653: 	if (IS_ERR(task))
10654: 		return PTR_ERR(task);
10655: 	rpc_put_task(task);
10656: 	return 0;
10657: }
```

## Locally available stable server-pin commit
```text
commit ed1161ab6239761958b38d5667225634fc2be894
Author:     Anna Schumaker <anna.schumaker@hammerspace.com>
AuthorDate: Tue Jun 30 14:31:00 2026 -0400
Commit:     Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CommitDate: Wed Aug 19 18:14:08 2026 +0200

    NFS: Pin the 'struct nfs_server' during a FREE_STATEID call

    [ Upstream commit cf616096a0f3a2b60f7d68b6b39674a6867ded9c ]

    Dan Aloni reports that he was able to hit a use-after-free bug if a
    FREE_STATEID operation gets delayed for whatever reason. Fix this by
    bumping the refcount of the 'struct nfs_server' object for the duration
    of the FREE_STATEID so it doesn't get cleaned up from underneath us
    while operations are still in flight.

    Reported-by: Dan Aloni <dan.aloni@vastdata.com>
    Fixes: 7c1d5fae4a87 ("NFSv4: Convert nfs41_free_stateid to use an asynchronous RPC call")
    Tested-by: Dan Aloni <dan.aloni@vastdata.com>
    Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
    Signed-off-by: Sasha Levin <sashal@kernel.org>
```

The exact current and incident Linux trees have no root/fs/fs-nfs AGENTS.md. Exact Linux NFS index, allocator fault-injection/livepatch docs and stable-kernel-rules were read; current and incident vpsAdminOS AGENTS.md/current patch-series policy were read. The architect owns the custom a770 newer-line comparison; no unavailable local object was fetched.
