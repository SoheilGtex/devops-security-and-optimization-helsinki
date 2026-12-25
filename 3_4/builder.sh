#!/usr/bin/env bash

set -euo pipefail

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <github-repo> <dockerhub-repo>" >&2
    exit 1
fi

github_repo="$1"
dockerhub_repo="$2"

workdir=$(mktemp -d)
trap 'rm -rf "$workdir"' EXIT

git clone --depth 1 "https://github.com/${github_repo}.git" "$workdir/repo"

docker build -t "$dockerhub_repo" "$workdir/repo"

printf '%s\n' "$DOCKER_PWD" | docker login \
    --username "$DOCKER_USER" \
    --password-stdin

docker push "$dockerhub_repo"
