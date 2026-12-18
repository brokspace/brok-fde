---
name: fde
description: Start here in a client environment, to check the workspace is ready, pick the right skill and plan the work with the agent using the 4D Framework.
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

## Plan the work (4D)

Shape the answer with the 4D Framework (Delegation, Description, Discernment,
Diligence) by Rick Dakan and Joseph Feller with Anthropic. Here it is our own
short reading of it, not their text:

- Delegation: say what the skill does and what stays with the engineer
  (decisions, client conversations, anything the client has not allowed the
  model to read).
- Description: say what to give the skill: the goal, which members matter,
  and what done looks like.
- Discernment: say how to check the result: open the cited files and lines,
  and treat uncited claims as unknown.
- Diligence: say what to do before sharing: read it, remove secrets and
  personal data, and own what is sent to the client.

Answer with the one skill, one line of why, anything to fix first, and one
line for each of the four.
