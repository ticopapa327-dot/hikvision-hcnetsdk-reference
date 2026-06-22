# Local SDK Placement

Place officially downloaded Hikvision HCNetSDK files here when working locally.

Example:

```text
sdk/
  arm64/
    include/HCNetSDK.h
    lib/libhcnetsdk.so
    lib/libPlayCtrl.so
    lib/HCNetSDKCom/
  x86_64/
    include/HCNetSDK.h
    lib/libhcnetsdk.so
    lib/libPlayCtrl.so
    lib/HCNetSDKCom/
```

The SDK payload is ignored by Git and must not be committed.
