#!/usr/bin/env sh
# Builds the example workspace in a new folder: examples/setup.sh /tmp/shop-workspace
set -eu
here="$(cd "$(dirname "$0")" && pwd)"
target="${1:?usage: setup.sh <new folder>}"
mkdir -p "$target/workspace"
cp -R "$here/shop/web" "$here/shop/api" "$here/shop/db" "$target/"
cd "$target/workspace"
brok init --yes --isolated --no-llm --no-integrations
for member in web api db; do brok workspace add "../$member" --yes; done
brok workspace relate web consumes_api api
brok workspace relate api depends_on db
brok shard install "$here/.." --yes
brok skill export --agent claude
echo "Ready: open $target/workspace in your coding agent and run /fde"
