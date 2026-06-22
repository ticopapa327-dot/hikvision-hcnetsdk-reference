# Qt/C++ Integration Notes

These notes summarize engineering lessons from integrating Hikvision HCNetSDK
into a Qt Widgets video surveillance client.

## Direct Preview Path

For the first usable client version, direct SDK preview is practical:

1. create a Qt widget for each video tile;
2. force creation of a native platform window;
3. pass the native window id to `NET_DVR_PREVIEWINFO.hPlayWnd`;
4. start preview with `NET_DVR_RealPlay_V40`;
5. stop preview before destroying or reparenting the widget.

This avoids building a full decoder and renderer early, but it also limits what
the application can do with individual frames.

## Typical Lifecycle

```text
process start
  NET_DVR_Init
  configure connect/reconnect timeout
  load devices from sanitized config
  login devices on demand or at startup
  create native video widgets
  start preview handles
  run UI
  stop PTZ
  stop preview
  stop playback
  logout devices
  NET_DVR_Cleanup
process exit
```

## Preview Versus NVR

For a camera-first monitoring client:

- live preview should use direct camera connections;
- NVR should remain available for recording and playback;
- NVR logical or digital channels should not automatically occupy live preview
  slots unless the product explicitly chooses an NVR-forwarded architecture.

This separation reduces ambiguity in UI and avoids treating NVR channel numbers
as camera identities.

## Stream Policy

Recommended baseline:

- multi-view layouts use sub stream;
- single-view focus or fullscreen uses main stream;
- the UI must show current stream state;
- leaving fullscreen should release main stream pressure and return to sub
  stream where appropriate.

## PTZ Control

PTZ movement should use press-start and release-stop semantics. On any channel
switch, widget hide, application exit, or backend error, the client should send
stop commands for active continuous PTZ actions.

## Thermal Overlay

Thermal devices may provide video and measurement data. If the product requires
thermal data without consuming a visible tile, model the thermal channel as a
non-display channel and route measurements to a target display channel.

Required fields:

- thermal source channel id;
- target video channel id;
- measurement timestamp;
- stale timeout;
- clear visual indication when data is synthetic, stale, or unavailable.

## Diagnostics

Diagnostics should include:

- platform and SDK version;
- sanitized device list;
- channel status;
- preview/playback handles without credentials;
- recent redacted logs;
- CPU, memory, frame, and stream statistics where available.

Never include passwords, tokens, full authenticated URLs, or customer-specific
private notes in diagnostic archives.

