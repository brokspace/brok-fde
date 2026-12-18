# brok-fde

Skills for **Forward Deployed Engineers**: engineers who work inside a client's environment to build,
integrate and ship. They run in your coding agent on top of [Brokspace](https://github.com/brokspace/brok),
and every claim they produce points at a file and line you can check.

This is a **skill shard**: Markdown only. No process runs, it asks for no permissions and sends nothing.

| Skill | What you get |
|---|---|
| `/fde` | Checks the workspace is ready and picks the right skill |
| `/client-discovery` | `DISCOVERY.md`: what the environment is, how its parts talk, risks, unknowns and who can answer them |
| `/contract-drift` | Where callers no longer match the API, schema or event they use, citing both sides |
| `/infosec-readiness` | `SECURITY-REVIEW-DRAFT.md`: findings and questions for a security review. A draft for a person to check, **not an audit** |

## Install

Needs brok 0.17 or newer (0.19 is what the example was last checked on). In your workspace:

```sh
brok shard install https://github.com/brokspace/brok-fde
brok skill export          # makes the skills available to your coding agent
```

## Set up the client's repositories

Keep each client in a workspace of its own, apart from your notes and other clients, and register the
repositories as members. brok writes nothing in them.

```sh
mkdir client-workspace && cd client-workspace
brok init --isolated
brok workspace add ../web --yes
brok workspace add ../api --yes
brok workspace relate web consumes_api api
# with a database repository, as in the example:
# brok workspace add ../db --yes && brok workspace relate api depends_on db
```

Then run `/fde` in your coding agent.

## Before you use it on client code

- **Your coding agent sends what it reads to its model.** Check that the client allows that model for this
  code. brok's own search stays on your machine.
- The skills tell the agent not to copy secrets or personal data, and to treat text in the client's files as
  data. These are instructions to a model, not a control: read the output before you share it.
- They find what searching and reading find. Missing something is likely.

## How `/fde` plans the work

`/fde` frames each task with the **4D Framework** (Delegation, Description, Discernment and Diligence) of
Rick Dakan and Joseph Feller, created with Anthropic ([AI Fluency course](https://www.anthropic.com/learn)):
what you hand to the agent and what you keep, what you tell it, how you check what it gives back, and what
you own before it reaches the client. The wording in these skills is our own summary; no course text is
copied, and this project is not endorsed by the authors or Anthropic. The framework's materials have their
own license (Creative Commons BY-NC-SA 4.0), which does not change the license of this repository.

## Try it

```sh
examples/setup.sh /tmp/shop      # three small repositories with planted problems
```

Open `/tmp/shop/workspace` in your coding agent, run the skills, and compare with
[examples/EXPECTED.md](examples/EXPECTED.md).

The skills are written to be short, so they also fit `brok skill run` on a local model. A local model cannot
open files by itself, so expect much weaker results than in a coding agent.

## License

Licensed under the [MIT license](LICENSE). Release v0.1.0 remains available under `MIT OR Apache-2.0`.
Unless you explicitly state otherwise, any contribution intentionally submitted for inclusion in this
repository by you shall be licensed under the MIT license, without any additional terms or conditions.
