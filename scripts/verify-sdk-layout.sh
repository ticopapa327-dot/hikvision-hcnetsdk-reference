#!/usr/bin/env bash
set -euo pipefail

sdk_root="${1:-}"
expected_arch="${2:-}"

if [[ -z "${sdk_root}" || -z "${expected_arch}" ]]; then
  echo "Usage: $0 <sdk-root> <x86_64|arm64>" >&2
  exit 2
fi

case "${expected_arch}" in
  x86_64|amd64) arch_pattern="x86-64|x86_64" ;;
  arm64|aarch64) arch_pattern="ARM aarch64|AArch64|aarch64" ;;
  *)
    echo "Unsupported expected architecture: ${expected_arch}" >&2
    exit 2
    ;;
esac

required=(
  "include/HCNetSDK.h"
  "include/DataType.h"
  "include/DecodeCardSdk.h"
  "include/plaympeg4.h"
  "lib/libhcnetsdk.so"
  "lib/libPlayCtrl.so"
)

missing=0
for relative in "${required[@]}"; do
  if [[ ! -e "${sdk_root}/${relative}" ]]; then
    echo "missing: ${relative}" >&2
    missing=1
  else
    echo "ok: ${relative}"
  fi
done

if [[ ! -d "${sdk_root}/lib/HCNetSDKCom" ]]; then
  echo "missing: lib/HCNetSDKCom" >&2
  missing=1
else
  echo "ok: lib/HCNetSDKCom"
fi

if [[ "${missing}" -ne 0 ]]; then
  exit 1
fi

if command -v file >/dev/null 2>&1; then
  description="$(file "${sdk_root}/lib/libhcnetsdk.so")"
  echo "libhcnetsdk.so: ${description}"
  if ! printf '%s\n' "${description}" | grep -Eiq "${arch_pattern}"; then
    echo "architecture mismatch: expected ${expected_arch}" >&2
    exit 1
  fi
else
  echo "warning: file command not found; architecture check skipped" >&2
fi

echo "sdk layout verified: ${sdk_root} (${expected_arch})"
