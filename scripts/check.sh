#!/usr/bin/env bash
# What CI checks: the skills are well formed, brok installs them, and the
# example workspace finds both sides of a contract. Needs brok on PATH.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
fail() { echo "error: $*" >&2; exit 1; }

for dir in "$root"/skills/*/; do
  name="$(basename "$dir")"
  head="$(sed -n '2,/^---$/p' "$dir/SKILL.md")"
  grep -qx "name: $name" <<<"$head" || fail "$name: the frontmatter name must match the folder"
  grep -q '^description: .' <<<"$head" || fail "$name: no description"
  grep -qx 'disable-model-invocation: true' <<<"$head" || fail "$name: client work starts only when asked"
  [ -f "$dir/agents/openai.yaml" ] || fail "$name: no agents/openai.yaml"
  [ "$(wc -c <"$dir/SKILL.md")" -lt 4000 ] || fail "$name: keep it short (under 4000 bytes)"
done

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
export BROK_CONFIG_DIR="$work/config" BROK_MODELS_DIR="$work/models" NO_COLOR=1
cp -R "$root"/examples/shop/{web,api,db} "$work/"
mkdir "$work/workspace" && cd "$work/workspace"
brok init --yes --isolated --skip-model --no-agent --no-llm --no-integrations >/dev/null
for member in web api db; do brok workspace add "../$member" --yes >/dev/null; done
brok workspace relate web consumes_api api >/dev/null
brok shard install "$root" --yes >/dev/null
skills="$(brok skill list)"
for dir in "$root"/skills/*/; do
  grep -q "$(basename "$dir") .*shard:brok-fde" <<<"$skills" || fail "brok does not list $(basename "$dir")"
done
found="$(brok search "GET /orders/{id}" --scope workspace -n 5)"
for expected in "api:openapi.yaml" "web:src/orders.ts"; do
  grep -q "$expected" <<<"$found" || fail "search does not find $expected"
done
echo "ok"
