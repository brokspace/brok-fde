---
name: contract-drift
description: Find where callers no longer match the API, schema or event they use, with both sides cited.
license: MIT
disable-model-invocation: true
---

# Contract drift

Compare what a provider offers with what its consumers use. Report
disagreements you can show on both sides. Read only.

## Scope

1. `brok workspace list`: take each `consumes_api`, `publishes_api`,
   `shares_contract_with` and `depends_on` relationship (a service and its database). With none, ask which member calls
   which, and suggest recording it (`brok workspace relate`).
2. If the user names a change or an endpoint, check only that.

## For each pair

1. **Offered.** Find the contract: an OpenAPI operation or schema, a SQL table,
   an event type. brok indexes each operation and table on its own, so search
   by name: `brok search "GET /orders/{id}" --scope workspace`. Then find the
   code that implements it. The specification and the code can disagree too:
   list every route in the code that the specification lacks, and every
   operation the code lacks.
2. **Used.** Find every call or query in the consumer: paths, methods, field
   names, column names, message keys.
3. **Compare**, one item at a time: method and path; required request fields;
   response fields read; names and types; status codes handled; required
   headers and authentication; columns that exist.
4. Read both files at the cited lines before reporting. A search that finds
   nothing proves nothing: say "not found", not "does not exist".

## Output

```markdown
## <consumer> -> <provider>
| # | Severity | What disagrees | Offered (member:path:line) | Used (member:path:line) |
```

Severity: **breaks** (a call or query fails or reads nothing), **risk** (works
until something changes), **note**. After the tables list **Checked and
matching** (one line each) and **Could not check**, with the reason. Do not
propose code changes unless asked.
