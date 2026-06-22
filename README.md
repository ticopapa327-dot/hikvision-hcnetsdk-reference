# Hikvision HCNetSDK Reference for Qt/C++ Linux Clients

This public repository describes a representative Hikvision HCNetSDK layout used
by the NTJK Qt/C++ video surveillance client.

The repository intentionally does not contain Hikvision SDK binaries, headers,
official documents, official samples, credentials, logs, or screenshots.

## Why This Repository Exists

The NTJK project integrates Hikvision HCNetSDK on domestic Linux platforms,
including x86_64 Zhaoxin clients and ARM64 Phytium-style clients. The local SDK
directory in that project is representative because it contains both Linux
ARM64 and Linux x86_64 SDK packages with the same HCNetSDK version and a
consistent layout.

This repository publishes only reusable engineering information:

- expected directory layout;
- architecture separation rules;
- integration notes for Qt Widgets clients;
- SDK payload validation scripts;
- public metadata and checksums for traceability;
- security and redistribution boundaries.

## Observed SDK Baseline

| Item | Value |
| --- | --- |
| SDK family | Hikvision HCNetSDK |
| Observed version | `V6.1.11.5_build20251204` |
| Target operating system | Linux |
| Observed architectures | ARM64/AArch64 and x86_64 |
| Main header | `include/HCNetSDK.h` |
| Main runtime library | `lib/libhcnetsdk.so` |
| Playback/control library | `lib/libPlayCtrl.so` |
| Qt/C++ use case | live preview, PTZ, NVR recording/playback, diagnostics |

## Recommended Local Layout

Place official SDK files locally, outside Git history, using this structure:

```text
sdk/
  arm64/
    include/
      HCNetSDK.h
      DataType.h
      DecodeCardSdk.h
      plaympeg4.h
    lib/
      libhcnetsdk.so
      libPlayCtrl.so
      HCNetSDKCom/
      ...
  x86_64/
    include/
      HCNetSDK.h
      DataType.h
      DecodeCardSdk.h
      plaympeg4.h
    lib/
      libhcnetsdk.so
      libPlayCtrl.so
      HCNetSDKCom/
      ...
```

The `sdk/` directory is ignored by Git in this repository. It is provided only
as a local placement convention.

## Validation

Linux:

```bash
scripts/verify-sdk-layout.sh sdk/x86_64 x86_64
scripts/verify-sdk-layout.sh sdk/arm64 arm64
```

Windows PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-sdk-layout.ps1 -SdkRoot .\sdk\x86_64 -ExpectedArch x86_64
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-sdk-layout.ps1 -SdkRoot .\sdk\arm64 -ExpectedArch arm64
```

## Integration Boundary

For Qt/C++ clients, the recommended first production path is SDK window-handle
preview:

1. create a native Qt video surface;
2. pass the platform window id to `NET_DVR_PREVIEWINFO.hPlayWnd`;
3. start preview with `NET_DVR_RealPlay_V40`;
4. stop preview before destroying the widget;
5. release SDK sessions in deterministic order.

This is different from a custom frame decoding pipeline. SDK direct preview is
usually faster to integrate, but it does not provide per-frame access for custom
OSD, computer vision, screenshots, thermal alignment, or full performance
instrumentation.

## What Is Not Included

- Hikvision SDK archives.
- Hikvision headers.
- Hikvision shared libraries.
- Hikvision official documentation.
- Hikvision official samples.
- Device credentials.
- Customer or field deployment logs.
- Screenshots from customer or lab systems.

## Related Documents

- `docs/sdk-inventory.md`
- `docs/qt-cpp-integration-notes.md`
- `docs/redistribution-boundary.md`
- `manifests/hcnetsdk-v6.1.11.5-build20251204.json`

