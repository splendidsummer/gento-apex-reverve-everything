# Thor grouped CSI capture with independent H.264 (1.3.2)

On Jetson Thor, the vendor SHW5G launcher places all sources in a single
GstPipeline and enters PLAYING once. Previously shared_argus_pipeline=false
created and started separate capture pipelines. Setting it true avoided the
multi-camera startup failure but omitted the per-camera ROS output nodes.

With false (or the omitted/default false value), launch now recognizes the
tegra264 SoC (or the packaged APEX_COMPUTE_PLATFORM=thor runtime contract
when the container hides the device tree) and groups acquisition when at least two enabled sources are all
CSI. A single SharedArgusCameraComponent owns those sources. Each existing
CameraComponent consumes its own NVMM channel (external_nvmm_input=true),
retaining its independent codec, output dimensions, QoS and topic names.
The shared_argus_pipeline=true compatibility path still emits mosaic streams
without independent CameraComponents. Non-Thor, single-source and mixed
USB/CSI layouts retain the existing capture path.

All layouts now use config/quad_quickview.yaml. Its current Lingjing default
is ZED X Mini plus two ZED X One S Fisheye cameras with staggered capture.
For four SHW5G cameras, select the sh5 profile for all slots, configure
CSI0..3, enable camera.group_csi_capture, and select 1280x720 H.264 output.
The code default for group_csi_capture is true; the active ZED configuration
explicitly disables it. See lingjing_zedx_mini_one_s.md for switching layouts
within this single main file. The original Thor 1.3.2 Deb shipped the four
SHW5G layout as its installed quad_quickview.yaml default. Core-generated
configuration, if supplied as override_params_file, has higher precedence.

Per-camera topics (foxglove_msgs/msg/CompressedVideo):

- /camera/left_eye/image_h264
- /camera/right_eye/image_h264
- /camera/left_wrist/image_h264
- /camera/right_wrist/image_h264

Source stamp_ns is forwarded to encoder PTS and CompressedVideo.timestamp.
The mosaic still consumes the original source channels and keeps the existing
master cadence, nearest-frame selection and monotonic timestamp protection.
Neither master synchronization nor recorder timestamp code was changed.
These software timestamps are not hardware exposure synchronization.
A disabled slot cannot be master; disabling left_eye requires selecting an
enabled master slot, e.g. 1 for right_eye. The fixed four-cell mosaic layout
can retain an empty cell for a disabled source.

Capture and encoding are decoupled by bounded pending-frame queues. Encoded
H.264 output now preserves access-unit order; overload clears the output
queue, requests a fresh IDR, and suppresses dependent access units until a
keyframe arrives. Source frame ownership remains alive until downstream
releases it. Consumers never clear or republish the producer's channel.
AE/AWB locks and delays are forwarded to the capture owner. Both component
libraries use $ORIGIN install RPATH to find the shared NVMM library.

Validation on Thor, 2026-10-28: 30s simultaneous subscriptions received
901/900/900/898 per-camera frames at 29.91..30.03fps. Every received per-camera
message decoded continuously at 1280x720 with its original PTS, without decoder
errors, duplicate or backward timestamps. The wrist streams had 1/3 intervals
above66ms; zero loss is not claimed. Both mosaic streams also decoded. After
one systemd stop/start, another15s test kept approximately30fps with no stamp
interval above66ms. This is short-duration validation, not an endurance test
or exposure alignment calibration. New launch topology tests cover Thor,
non-Thor, legacy true, disabled slots, a single CSI source and mixed USB/CSI.

Do not run the vendor preview or another Argus capture alongside this node.
Production package/image creation does not install, switch executors or start
camera/robot services.
