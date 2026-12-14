# Master-driven mosaic and source-timestamp validation (2026-10-23)

Tested functional commit: `c7da1d7ccb0617ffee59d059e513e1e750fe3f8e`.
The documentation commit changes no functional code. Timestamp-only commit
`0fc3072` was independently validated for 1805 seconds and merged into devel.

## Board and configuration

Native ROS 2 Humble and colcon on a Jetson AGX Orin; four SHW5G CSI sources
0/1/4/5 at 2560x1984, configured 30 fps; 3840x2160 mosaic; 1920x1080 recording.
Master slot 0, nearest selection, history 2, global lookahead at most 16 ms,
capture conversion pool 8. Factory defaults remain latest and zero lookahead.
Tests use isolated domain 88. No robot motion commands, hardware unplugging,
whole-board reboot or system-clock changes were performed.

## Completed checks

- Native builds passed. Both C++ behavior tests and timestamp ASan/UBSan passed.
- A complete committed factory-layout snapshot passed all 139 pytest cases.
  On the board's custom four-CSI YAML, the normal CTest invocation has four
  existing assertions expecting the factory two-CSI/two-D405 preset; these
  fail while the other 135 Python cases and both C++ tests pass. The deployed
  wiring was not changed to satisfy preset assertions.
- Three recording cycles, invalid path/GOP/duplicate-start rejection,
  idempotent stop, 2-second bag splitting, master/nonmaster component reload
  while recording and receiving WebRTC, SIGINT during recording, and recording
  again after restart passed. All seven recording cases fully decoded and
  passed frame-provenance audits.
- During software outages, the browser continued at approximately 29.8 fps.
  Actual new source frames were verified after reloading each component.
  Master loss is absent from recording rather than filled with duplicate frames.
- The genuine long recording ran for 3605.085767 seconds
  on an independent steady timer. It contains 102379 video frames across
  7 MCAP files; source-time span 3604.974832 seconds.
  Span minus steady duration is -0.110935 seconds.
- Every source/AU/header/MCAP binding and four-source provenance record passed.
  MCAP logTime equals publishTime; header equals both. Submitted/written counts
  are 102379/102379; encoder drops,
  undelivered frames, mapping overflow, unmatched AU, push failures and clock
  clamps are zero. EOS drained successfully; fallback ticks skipped:
  1157. Recorder pool drops and VIC failures: zero.
- All 102379 frames were decoded, with zero decoder errors.
  The complete transferred elementary stream matched the native audit SHA-256:
  `6eb662af6eb30849befdb298a8239995a9fc953f2054501251c3bcdbba6f51c1` (8519117740 bytes).
- Timestamp CSV export and all raw MCAP log/publish fields were checked across
  every split. The source-stamp residual versus the observed steady clock ended
  at 14.419 ms; source-age jitter remains visible.

## Measured limitations; acceptance remains partial

| Load | Recorded fps | Median interval ms | All four within half a frame |
| --- | ---: | ---: | ---: |
| Before load | 29.000 | 34.259 | 60.38% |
| Six ROS compressed subscriptions plus three on-board browser receivers | 21.696 | 42.975 | 28.99% |
| After load | 29.013 | 34.241 | 61.92% |

The pressure phase lasted five minutes inside the continuous hour. The three
WebRTC rooms share one encoded mosaic; receiving/decoding them on the board adds
CPU load. Packet loss and brief browser freezes occurred. This is not evidence
of stable 30 fps or guaranteed four-camera synchronization.

Input stamps are pipeline-PTS/arrival estimates, not verified exposure times.
The ROS/GStreamer sampling separation and fallback frequency need further
instrumentation. Matching-policy comparisons were a single cold-start sequence,
not randomized repeated trials. Hardware fsync, driver/Argus automatic recovery
after a physical fault, whole-board reboot, external clock calibration, and
production frontend arm-data/video joint recording remain unverified.
Read-only SSH timing found roughly a 1.1-second board/workstation clock offset;
this must not be equated with a camera/robot offset. Duplicate IPv4 ownership was
observed, so test transport pinned the original board identity over IPv6.

MCAP provides no autonomous capture clock. A fixed-30fps MP4 export can retime
saved frames; saved frame count is not the old mosaic counter, which may retain
holes when an encoder drops frames. QuickView InputFrame cannot accept an
external timestamp, so upstream PTS agreement does not prove absolute RTP-time
alignment. The NVMM path avoids ROS raw-image transfer, but VIC scaling into
recorder-owned buffers and compressed-message serialization still copy data.

## Reproduction

Use the deployed four-CSI YAML, not the factory mixed-camera preset, on this
board. Build and launch natively from the gmsl workspace. Do not start a second
capture process while an existing instance owns these cameras.

```bash
source /opt/ros/humble/setup.bash
cd /home/nvidia/gmsl_ws
colcon build --packages-select gmsl_quadcam --cmake-args -DBUILD_TESTING=ON
source install/setup.bash
ros2 launch gmsl_quadcam quad_csi_quickview.launch.py
# After recording and closing its writer:
python3 src/gmsl_quadcam/scripts/export_bag_timestamps.py BAG -o timestamps.csv
```

Record with `/recorder/set_recording` (`marvin_msgs/srv/VideoCapture`), using a
new test directory. Audit video messages by topic: the added frame/session
metadata topics make total MCAP message count different from video frame count.
Full test records, per-frame source CSV, hashes, decoder output, runtime library
mapping, configs and the Chinese report are retained in the task evidence
directory and `/home/nvidia/BAG_STORAGE/sync_master_validation_20261023`.
