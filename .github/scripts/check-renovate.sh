#!/usr/bin/env bash
set -euo pipefail
# Keep this pin out of mise.toml: Renovate passes every update it finds there to `mise lock`, which rejects a Docker image.
# renovate: datasource=docker depName=ghcr.io/renovatebot/renovate
RENOVATE_IMAGE=ghcr.io/renovatebot/renovate:44.181.1@sha256:823dc5036b911696c27faacf7664219b28e6e15826405720df29aad208d19f25

docker run --rm -e RENOVATE_TOKEN \
  -v "$PWD:/work:ro" -w /work \
  --entrypoint renovate-config-validator "$RENOVATE_IMAGE" --strict --no-global default.json renovate.json
