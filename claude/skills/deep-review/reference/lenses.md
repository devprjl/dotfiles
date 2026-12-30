# Review lenses — probing questions, not rules. Apply only what is relevant.

1. **Correctness & invariants** — Empty, null, zero, negative, max, duplicates, unicode? Off-by-one? Can any state transition be illegal?
2. **Data integrity** — Where are the transaction boundaries? Are multi-step writes atomic? Isolation level vs lost updates and read-modify-write races? Dual writes (DB + queue/cache/external API) without an outbox? Are retries, webhooks and consumers idempotent? Constraints enforced in the DB, not only the app? Partial/orphaned records? Cache invalidation? Hidden eventual-consistency assumptions?
3. **Concurrency** — Shared mutable state? Check-then-act? Lock ordering/deadlocks? Async ordering, unawaited work? Multiple instances? Overlapping scheduled jobs?
4. **Failure & resilience** — Can every external call fail, hang, or time out — and is there a timeout? Retries bounded with backoff and jitter? Compensation/cleanup after partial failure? Crash mid-operation then restart? Graceful shutdown?
5. **Security & trust boundaries** — Authn and authz on every path, including object-level (IDOR)? Injection (SQL, NoSQL, command, path, template)? SSRF? Unsafe deserialization? Mass assignment? Secrets/PII in code or logs? Rate limiting? Crypto misuse?
6. **API contracts** — Validation at boundaries? Backward compatible? Error shapes and status codes? Pagination? Nullability consistent across layers?
7. **Performance & scale** — N+1? Unbounded queries or loads into memory? Indexes match query patterns? Blocking calls in async code? Behavior at 100× data?
8. **Resource lifecycle** — Connection/handle/file leaks? Pool exhaustion? Unbounded caches, queues, maps? Cleanup on error paths?
9. **Schema & deploy evolution** — Migration locks and backfills? Old and new code side by side during rolling deploy? Irreversible changes?
10. **Time, numbers, text** — Timezones/DST, clock skew? Money as float? Rounding, overflow? Encoding?
11. **Operability** — Failures logged with context and without secrets? Metrics on critical paths? Config validated at startup?
12. **Tests** — Failure paths covered or only the happy path? Do mocks hide real behavior (e.g. mocked DB hiding transaction bugs)? Flaky or time-dependent?
13. **Simplicity** — Overengineering, dead code, duplication, single-use abstractions?
