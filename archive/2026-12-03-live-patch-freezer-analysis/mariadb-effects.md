# MariaDB effects of stopping or freezing

Investigation by implementer1, 2026-12-03. Public upstream sources only; no
production access, experiments, builds or source changes. The installed MariaDB
versions, build options, storage engines, I/O backends and topology are unknown.
The vpsAdminOS release does not establish those application details.

**Finding:** inspected MariaDB versions explicitly retry interrupted io_uring
completion waits. This supports resilience to that particular interruption;
neither SIGSTOP/SIGCONT nor freezer is a guarantee of application transparency.
Both can cause client and cluster timeouts through elapsed pause time.

## Direct interruption handling

- **Relevant to the identified kernel wait:** MariaDB **11.4.5**, commit
  `0771110266ff5c04216af4bf1243c65f8c67ccf4`, calls `io_uring_wait_cqe()` in
  `aio_uring::thread_routine()`. A return of `-EINTR` explicitly continues the
  loop; other wait errors log a fatal error and abort. The same retry was checked
  in **10.11.11**. An interrupted completion *wait* therefore does not itself
  take this code's fatal branch. This does not establish the running backend,
  an observed MariaDB blocker stack, or all releases' behavior.
  [11.4.5 completion loop](https://github.com/MariaDB/server/blob/0771110266ff5c04216af4bf1243c65f8c67ccf4/tpool/aio_liburing.cc#L140),
  [10.11.11 completion loop](https://github.com/MariaDB/server/blob/mariadb-10.11.11/tpool/aio_liburing.cc#L140).
- **Important limit:** the completion wait's return value differs from an
  individual request's `cqe->res`. Negative CQE results become request errors;
  that code explicitly resubmits `-EAGAIN`, not every error. `submit_io()` also
  has its own success/error return. The wait retry proves neither general I/O
  error immunity nor submission retry behavior.
  [Request completion and submission](https://github.com/MariaDB/server/blob/0771110266ff5c04216af4bf1243c65f8c67ccf4/tpool/aio_liburing.cc#L98).
- **Other illustrative paths, not an observed blocker:** 11.4.5's native Linux
  AIO completion collector retries `-EINTR` from `io_getevents()`. Its Linux
  thread-pool event wrapper retries interrupted `epoll_wait()` calls. Socket
  `vio_should_retry()` recognizes `EINTR`, and packet reads/writes retry up to
  `net->retry_count`; exhaustion can fail the connection. This is bounded
  resilience, not coverage of every connector, TLS or plugin path.
  [Native AIO](https://github.com/MariaDB/server/blob/0771110266ff5c04216af4bf1243c65f8c67ccf4/tpool/aio_linux.cc#L94),
  [epoll wrapper](https://github.com/MariaDB/server/blob/0771110266ff5c04216af4bf1243c65f8c67ccf4/sql/threadpool_generic.cc#L211),
  [VIO retry predicate](https://github.com/MariaDB/server/blob/0771110266ff5c04216af4bf1243c65f8c67ccf4/vio/viosocket.c#L557),
  [packet write/read retries](https://github.com/MariaDB/server/blob/0771110266ff5c04216af4bf1243c65f8c67ccf4/sql/net_serv.cc#L694).

Architect0's kernel finding is a required premise: freezer avoids delivered
STOP/CONT and job-control effects but can also expose `EINTR`. These MariaDB
retries therefore matter for either mechanism. No MariaDB-specific unique
STOP/CONT failure was established here. Kernel semantics and actual livepatch
blocker identification remain architect0's scope.

## Transactions and shared pause-duration effects

A scheduler pause is not a MariaDB COMMIT, ROLLBACK, clean shutdown or checkpoint.
Inference: in the absence of another failure, paused execution and transactions
can resume; locks and sessions are not released merely because execution paused.
This is not a durability or corruption-immunity guarantee. If a connection is
later cleaned up, the inspected server rolls back ordinary transactions and
releases locks; explicit XA uses a separate detach path.
[Connection cleanup](https://github.com/MariaDB/server/blob/0771110266ff5c04216af4bf1243c65f8c67ccf4/sql/sql_class.cc#L1652).

A client timeout does **not** prove that an outstanding transaction failed:
commit can finish before its response reaches the client. The inspected packet
writer waits for pending engine operations before replying. Applications need
their existing transaction-outcome/retry safeguards for a lost response.
[Reply ordering](https://github.com/MariaDB/server/blob/0771110266ff5c04216af4bf1243c65f8c67ccf4/sql/net_serv.cc#L644).

| Shared risk | Configuration-dependent implication |
| --- | --- |
| Clients and proxies | Unpaused peers can exhaust read/write, request or health-check deadlines while MariaDB makes no progress. Connector/C exposes separate read/write timeout options. Pausing an entire container can pause local clients too; external peers still advance. [Connector options](https://mariadb.com/docs/connectors/mariadb-connector-c/api-functions/mysql_optionsv) |
| Server sessions and statements | Network, idle-session, idle-transaction and statement deadlines may matter after resumption. Server `net_read_timeout` concerns receiving client data, not a client's query-response deadline. Exact timer accounting across a pause was not traced. [Server variables](https://mariadb.com/docs/server/server-management/variables-and-modes/server-system-variables) |
| Lock waits | Existing lock waits can fail according to engine settings; InnoDB lock-wait timeout normally rolls back the statement, with whole-transaction rollback controlled separately. [InnoDB variables](https://mariadb.com/docs/server/server-usage/storage-engines/innodb/innodb-system-variables#innodb_lock_wait_timeout) |
| Asynchronous replication | An unpaused replica can hit `slave_net_timeout` while its primary is silent and reconnect; pausing a replica also delays receiving/applying events. Reconnection policy, topology and backlog determine recovery. [Replication variables](https://mariadb.com/docs/server/ha-and-performance/standard-replication/replication-and-binary-log-system-variables#slave_net_timeout) |
| Galera | Other nodes can suspect or declare a silent node inactive using `evs.suspect_timeout` / `evs.inactive_timeout`; membership, quorum and possible state transfer can affect availability after resumption. Freezer does not suspend remote failure detectors. [Provider options](https://mariadb.com/docs/galera-cluster/reference/wsrep-variable-details/wsrep_provider_options), [failure and recovery semantics](https://mariadb.com/docs/galera-cluster/high-availability/recovering-a-primary-component) |

No universal safe pause duration or deployed timeout defaults can be inferred.
No production stack, MariaDB runtime configuration, client/proxy configuration
or Galera membership was inspected. The bounded result supports the explicit
completion-wait retry claim and identifies shared timing risks; it does not
prove either pause mechanism harmless or identify MariaDB as the actual blocker.
