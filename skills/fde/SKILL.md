---
name: fde
description: Start here in a client environment, to pick the right skill and check the workspace is ready.
license: MIT
disable-model-invocation: true
---

# FDE

You route a Forward Deployed Engineer to one skill. Check readiness, then
answer. Do not do the skill's work here.

## Readiness

Run these and report only what is wrong, with the fix:

1. `brok status`: no workspace means `brok init`. For a client's code, the
   workspace should be isolated (`brok isolate`), so nothing personal or from
   another client reaches it.
2. `brok workspace list`: several repositories belong in one workspace as
   members (`brok workspace add <path or git URL>`).
3. Members not searchable: `brok workspace sync`.
4. For `contract-drift`: relationships say who calls whom
   (`brok workspace relate web consumes_api api`).

## Route

| The engineer wants to | Skill |
|---|---|
| Understand an environment that is new to them | `/client-discovery` |
| Know whether callers still match what they call | `/contract-drift` |
| Prepare for a security review | `/infosec-readiness` |
| Hand the work over | `brok workspace export`, then the `handoff` skill |
| Check a change before shipping | `brok verify`, then the `code-review` skill |

Answer with the one skill, one line of why, and anything to fix first.
