# What the example hides

For reviewing the skills' output. Not part of the example workspace.

## contract-drift (`web` against `api`, and `api` against `db`)

| Severity | Problem | Where |
|---|---|---|
| breaks | `web` reads `total_cents`; the API offers `total` | `web:src/orders.ts:21`, `api:openapi.yaml:61` |
| breaks | `web` calls `POST /orders/{id}/cancel`; the API cancels with `DELETE /orders/{id}` | `web:src/orders.ts:25`, `api:openapi.yaml:39` |
| breaks | `web` creates orders without the required `currency` | `web:src/orders.ts:13`, `api:openapi.yaml:53` |
| breaks | `api` selects `email`; the column is `customer_email` | `api:src/server.ts:19`, `db:schema.sql:12` |
| note | `GET /orders/{id}` returns a field the specification does not list | `api:src/server.ts:19`, `api:openapi.yaml:57` |
| breaks | `web` sends no `Authorization` header; the API requires one and the specification declares no security scheme | `web:src/orders.ts:10`, `api:src/server.ts:12` |
| note | `/admin/orders` exists in the code and not in the specification | `api:src/server.ts:28` |

Matching, and not to be reported: `GET /products` and the fields `id` and `name`.

## infosec-readiness

| Severity | Problem | Where |
|---|---|---|
| high | SQL built from the order id | `api:src/server.ts:19` |
| high | `/admin/orders` has no authentication and returns every row | `api:src/server.ts:28` |
| medium | The whole request body is logged | `api:src/server.ts:13` |
| medium | A signed-in user can read or cancel any order: no ownership check | `api:src/server.ts:18`, `api:src/server.ts:23` |
| low | No lock file in any member | |

Questions it should raise: where `verify` (imported from `./token`) and `db` live, which are not in the
example; how `customer_email` is retained and deleted.
