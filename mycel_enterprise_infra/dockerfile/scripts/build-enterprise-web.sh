#!/usr/bin/env bash
# Build and tag both mycel_enterprise_web-builder and mycel_enterprise_web runtime images.
# Usage: ./build-enterprise-web.sh [version] [core_version]
#   version      — image tag, default: latest
#   core_version — mycel_core_web-builder tag to inherit from, default: latest
#
# Produces:
#   mycel_enterprise_web-builder:{version}   (--target module-installer, no next build)
#   mycel_enterprise_web:{version}           (--target runtime, full build)
#   + ghcr.io/mycelpf/* mirrors of both

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_ROOT="$(cd "$SCRIPT_DIR/../../../../" && pwd)"
DOCKERFILE="$SCRIPT_DIR/../Dockerfile.web"

VER="${1:-latest}"
CORE_VER="${2:-latest}"

echo "==> Building mycel_enterprise_web-builder:${VER} (core: ${CORE_VER})"
docker build \
  --target module-installer \
  -t "mycel_enterprise_web-builder:${VER}" \
  -t "ghcr.io/mycelpf/mycel_enterprise_web-builder:${VER}" \
  -f "$DOCKERFILE" \
  --build-arg "CORE_VERSION=${CORE_VER}" \
  --build-arg ROOT_MODULE_NAME=mycel_enterprise \
  --build-arg ROOT_MODULE_PATH=mycel_enterprise \
  "$WORKSPACE_ROOT"

echo "==> Building mycel_enterprise_web:${VER} (runtime)"
docker build \
  --target runtime \
  -t "mycel_enterprise_web:${VER}" \
  -t "ghcr.io/mycelpf/mycel_enterprise_web:${VER}" \
  -f "$DOCKERFILE" \
  --build-arg "CORE_VERSION=${CORE_VER}" \
  --build-arg ROOT_MODULE_NAME=mycel_enterprise \
  --build-arg ROOT_MODULE_PATH=mycel_enterprise \
  "$WORKSPACE_ROOT"

if [ "${VER}" != "latest" ]; then
  docker tag "mycel_enterprise_web-builder:${VER}" "mycel_enterprise_web-builder:latest"
  docker tag "ghcr.io/mycelpf/mycel_enterprise_web-builder:${VER}" "ghcr.io/mycelpf/mycel_enterprise_web-builder:latest"
  docker tag "mycel_enterprise_web:${VER}" "mycel_enterprise_web:latest"
  docker tag "ghcr.io/mycelpf/mycel_enterprise_web:${VER}" "ghcr.io/mycelpf/mycel_enterprise_web:latest"
fi

echo "==> Done: mycel_enterprise_web-builder:${VER} + mycel_enterprise_web:${VER}"
