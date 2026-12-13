#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="excalidraw-smoke-$$"

cleanup() {
  docker rm -f "$CTR" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "==> Starting Excalidraw container (read-only rootfs, non-root UID 1000)"
docker run -d --name "$CTR" \
  --read-only --tmpfs /tmp/nginx:uid=1000,gid=1000 \
  --cap-drop ALL --cap-add NET_BIND_SERVICE \
  "$IMAGE" >/dev/null

echo "==> Waiting for Docker HEALTHCHECK status=healthy"
for _ in $(seq 1 30); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

echo "==> Verifying non-root execution, HTTP 200 index.html, and security headers"
[ "$(docker exec "$CTR" id -u)" = "1000" ]
docker exec "$CTR" curl -fsS http://127.0.0.1:80/ | grep -i "Excalidraw" >/dev/null
docker exec "$CTR" curl -fsSI http://127.0.0.1:80/ | grep -i "X-Content-Type-Options: nosniff" >/dev/null

echo "==> Negative healthcheck test (stopped nginx)"
if docker run --rm --entrypoint /usr/local/bin/excalidraw-healthcheck "$IMAGE"; then
  echo "ERROR: healthcheck passed with nginx stopped!" >&2
  exit 1
fi
echo "==> Excalidraw smoke test PASSED."
