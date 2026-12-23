#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
NATIVE=0
EXTRA_ARGS=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --native)
      NATIVE=1
      shift
      ;;
    --only|--pdk)
      EXTRA_ARGS+=("$1" "$2")
      shift 2
      ;;
    --help|-h)
      echo "Usage: $0 [--native] [--only cid1,cid2] [--pdk sky130|gf180mcu|sg13g2]"
      exit 0
      ;;
    *)
      EXTRA_ARGS+=("$1")
      shift
      ;;
  esac
done

PY_ARGS="${EXTRA_ARGS[*]:-}"

if [[ "$NATIVE" -eq 1 ]]; then
  echo "[run_local_xschem_export] Running natively with local xschem..."
  python3 "$REPO_ROOT/scripts/export_native_xschem.py" "$REPO_ROOT" --strict ${EXTRA_ARGS[@]+"${EXTRA_ARGS[@]}"}
  python3 "$REPO_ROOT/scripts/verify_reference_svgs.py" --repo-root "$REPO_ROOT" --strict ${EXTRA_ARGS[@]+"${EXTRA_ARGS[@]}"}
  exit 0
fi

RUNTIME=""
if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
  RUNTIME="docker"
elif command -v podman >/dev/null 2>&1; then
  RUNTIME="podman"
else
  echo "ERROR: neither running docker daemon nor podman found." >&2
  echo "Tip: install/start Docker or Podman, or pass --native if xschem is installed locally." >&2
  exit 1
fi

IMAGE="${IIC_OSIC_IMAGE:-docker.io/hpretl/iic-osic-tools:latest}"
echo "[run_local_xschem_export] Using $RUNTIME with $IMAGE"

if [[ "$RUNTIME" == "podman" ]]; then
  podman run --rm \
    --security-opt label=disable \
    --userns=keep-id \
    -v "$REPO_ROOT:/work" \
    -w /work \
    "$IMAGE" \
    --skip bash -lc "python3 /work/scripts/export_native_xschem.py /work --strict ${PY_ARGS} && python3 /work/scripts/verify_reference_svgs.py --repo-root /work --strict ${PY_ARGS}"
else
  docker run --rm --platform linux/amd64 \
    -v "$REPO_ROOT:/work" \
    -w /work \
    "$IMAGE" \
    --skip bash -lc "python3 /work/scripts/export_native_xschem.py /work --strict ${PY_ARGS} && python3 /work/scripts/verify_reference_svgs.py --repo-root /work --strict ${PY_ARGS}"
fi
