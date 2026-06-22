# SDK Inventory Description

This document summarizes the observed local SDK directory used by the NTJK
project. It describes structure and integration-relevant facts only. It does
not include SDK payload files.

## Observed Version

| Field | Value |
| --- | --- |
| SDK | Hikvision HCNetSDK |
| Version | `V6.1.11.5_build20251204` |
| Linux ARM64 archive size | `41413401` bytes |
| Linux x86_64 archive size | `63381325` bytes |
| Local extracted ARM64 payload size | about `67.06 MB` |
| Local extracted x86_64 payload size | about `71.14 MB` |

## Observed File Categories

The local SDK payload contains the following categories:

| Category | Purpose |
| --- | --- |
| `include/` | C/C++ headers such as `HCNetSDK.h`, `DataType.h`, `DecodeCardSdk.h`, `plaympeg4.h`. |
| `lib/` | Runtime shared libraries such as `libhcnetsdk.so`, `libPlayCtrl.so`, `libHCCore.so`, `libhpr.so`, `libssl.so.3`, `libcrypto.so.3`. |
| `lib/HCNetSDKCom/` | SDK component libraries and local XML resources loaded by HCNetSDK at runtime. |
| `doc/` | Official SDK manuals and open source license notices. Not redistributable from this repository. |
| `samples/cpp/` | Official C++ examples. Not redistributable from this repository. |

## Important Runtime Libraries

The following library names are integration-relevant:

| Library | Role |
| --- | --- |
| `libhcnetsdk.so` | Main HCNetSDK entry library. |
| `libPlayCtrl.so` | Playback/control and direct preview support library. |
| `libHCCore.so` | Core SDK dependency. |
| `libhpr.so` | HPR runtime dependency. |
| `libssl.so.3`, `libcrypto.so.3` | OpenSSL dependencies bundled by the SDK package. |
| `libAudioRender.so`, `libAudioProcess.so` | Audio-related dependencies. |
| `libNPQos.so` | Network QoS-related dependency. |
| `libSuperRender.so`, `libColorSpace.so`, `libHXVA.so` | Rendering, color conversion, or acceleration-related dependencies. |

## Architecture Rules

- ARM64 applications must link and run with ARM64 SDK libraries.
- x86_64 applications must link and run with x86_64 SDK libraries.
- 32-bit Linux SDK packages are out of scope for the NTJK client.
- Do not mix headers or libraries from different SDK versions unless a full
  compatibility check has been completed.

## Placement Rule

Recommended CMake-facing layout:

```text
<sdk-root>/
  include/HCNetSDK.h
  lib/libhcnetsdk.so
  lib/libPlayCtrl.so
  lib/HCNetSDKCom/
```

The application runtime must be able to find both the top-level libraries and
the component libraries under `HCNetSDKCom`.

