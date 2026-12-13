#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

IMAGE="${1:?Provide Docker image name}"
TRIVY_IMAGE=$(cat .trivy-image)

SCAN_DIR=$(mktemp -d)
trap 'rm -rf -- "$SCAN_DIR"' EXIT

docker save "$IMAGE" -o "$SCAN_DIR/image.tar"

echo "Scanning image: $IMAGE"

STATUS=0

docker run --rm \
  -v "$SCAN_DIR:/scan:ro" \
  -v gateshield-trivy-cache:/root/.cache/trivy \
  "$TRIVY_IMAGE" image \
  --input /scan/image.tar \
  --scanners vuln \
  --severity HIGH,CRITICAL \
  --timeout 15m \
  --no-progress \
  --exit-code 42 \
  || STATUS=$?

case "$STATUS" in
    0)
        echo "SECURITY GATE: PASSED"
        exit 0
        ;;
    42)
        echo "SECURITY GATE: BLOCKED"
        echo "HIGH or CRITICAL vulnerabilities found"
        exit 42
        ;;
    *)
        echo "SECURITY GATE: SCANNER ERROR"
        echo "Release blocked: scan not verified"
        exit "$STATUS"
        ;;
esac
