# Master synchronization follow-up: 2026-10-24

This supplements `master_sync_validation_20261023.md` and does not replace its
one-hour recording evidence. Testing used the original serial-verified Jetson,
native ROS 2 Humble and `/home/nvidia/gmsl_ws`. No robot, teleoperation or replay
stack was started, and no robot motion commands were sent. Only camera recording,
passive subscriptions and the camera module configuration API were exercised.

## Runtime provenance

The native camera launch PID remained **156991**, component PID **157998**, from
2026-10-23 22:42:24 CST. Loaded workspace library hashes remained equal to the
previously tested `c7da1d7` implementation. Commit `53d7e37` adds managed parameter
definitions, an explicit guarded installer and tests; it does not change C++
capture, encoding or timestamp behavior. Board wiring remains four SHW5G cameras
at CSI IDs 0/1/4/5. The deployment YAML is not a factory-default change.

## Additional recording results

All three dedicated video MCAPs passed source/AU/header/bag correspondence,
strict monotonicity, source preservation and complete decode. Each had submitted
frames equal to written frames, zero encoder drops, unmatched outputs or clock
clamps, and successful EOS draining. Rates use `(frames - 1) / timestamp_span`.

| Case | Frames | Source span | Video FPS | Median interval | All tiles within half a period |
| --- | ---: | ---: | ---: | ---: | ---: |
| Same process after approximately 11.5 hours, camera recording | 3588 | 119.971566 s | 29.8988 | 33.915 ms | 75.22% |
| Frontend record start/stop, ordinary load | 1799 | 59.997892 s | 29.9677 | 33.542 ms | 76.43% |
| Frontend record start/stop, six camera ROS outputs subscribed | 1507 | 59.990765 s | 25.1039 | 37.061 ms | 36.30% |

Only 41.37%, 40.60% and 37.25% of intervals respectively were 30–40 ms. Therefore
an average close to 30 FPS does not establish stable 33 ms cadence. The last case
did not include browser decoding on the board; its throughput loss cannot be
attributed solely to the three browser receivers in the previous stress test.
Fallback-skipped recording ticks numbered 2, 2 and 32 respectively. The recorder
does not invent fresh recording frames for preview-only fallback ticks.

The hot recording's video-versus-observed monotonic residual ended at 18.397 ms,
with range -15.754 to 21.014 ms. Together with the earlier 3605 s recording, this
supports removal of the frame-counter time axis under the tested conditions; it
does not certify physical exposure time or eliminate source timestamp jitter.

## Frontend integration and data time semantics

The existing frontend backend initially returned HTTP 503 because no recorder
control server was running. An isolated installed `data_bag_recorder` was started
for recording tests only, after auditing that it publishes recorder status and
does not send robot commands. It used a temporary topic whitelist. Both sessions
used real camera messages, not synthetic joint states:

- `/home/nvidia/BAG_STORAGE/recorded_bags/my_bag-26-10-24-02-20-31`
- `/home/nvidia/BAG_STORAGE/recorded_bags/my_bag-26-10-24-02-53-24`

These names reflect the board's UTC timezone. Start and stop API calls succeeded,
and both data/video directories retained mode 2770. No live joint-state publisher
was present: both recordings contain **zero joint-state messages**. Consequently
this verifies the frontend recording path with camera data, not physical robot
state/video alignment.

The generic data recorder writes bag time as receipt `now()` while preserving the
serialized message header. The median data bag receipt minus image header was
47.267 ms at ordinary load and 65.484 ms with six outputs subscribed. Video bag
time represents the source capture estimate. Alignment must use documented event
headers and source metadata rather than treating both bag receipt axes as the
same event time. Preview timestamps matched video metadata's preview PTS for
99.944% and 99.934% of video frames respectively; preview monotonic correction can
make a preview header differ from the raw source timestamp.

The optional live H.264 preview topic joins an already-running encoder mid-GOP.
Its first 57 / 46 access units preceded the first independently decodable IDR;
1744 / 1493 suffix frames decoded. This limitation concerns the additional live
preview topic inside the data bag. The dedicated video recorder decoded **all
1799 / 1507 frames**. A production preview export should start at an IDR with
parameter sets or request a keyframe, rather than promise independent decoding
from an arbitrary first AU.

The temporary data recorder was stopped only after the frontend reported idle
and its processes had no open MCAP. The original camera launch was left running.
The production recorder/Core was not started as part of this test.

## Managed configuration repair

The installed camera module provider was version 1.2.2-config1, whose schema did
not recognize the native runtime's synchronization parameters. `53d7e37` adds
definitions and cross-field checks for master slot, policy, queue depth and the
half-master-period wait limit. The explicit workspace installer only patches a
known provider fingerprint, checks native library capability markers, saves a
backup, and refuses an unknown provider. It does not edit generated revision
files or restart services. This is an engineering registration overlay for this
known installation, not a replacement camera Debian package.

Board validation passed 16 new pytest cases, the registered CTest target, and
155 tests against a committed factory fixture. Native build completed in 5.81 s.
The four pre-existing fixture assertions that expect factory USB D405 cameras
still differ from the board's deployed four-CSI YAML; the physical wiring was
not changed to satisfy factory assertions.

Camera source configuration was saved and applied through the authorized camera
module API as revision **25**, digest
`2b7754b97f654e80d924f13b3006cd9efd49686ec226d7bcfdd666aafe105f81`.
The effective test choices are master 0, nearest, depth 2, wait 16 ms, diagnostics
every 5 s and recorder root `/home/nvidia/BAG_STORAGE/recorded_bags`. The camera
service was already inactive because the camera was owned by native `ros2 launch`;
the apply result explicitly skipped restarting that inactive service. The long
running camera was therefore not interrupted. Do not start a second service
camera concurrently with this native launch.

## Remaining acceptance gaps

Stable full-load 30 FPS and all four tiles always within half a frame period
remain unmet. Physical unplug/replug, full board reboot, verified hardware fsync,
exposure-ground-truth measurement and real robot-state alignment remain untested.
They must not be marked passed based on the software unload/reload tests.

Read-only inspection found SHW5G and MAX9296 devices but no usable fsync/trigger
sysfs attribute or V4L2 control. This does not prove fsync is disabled. The current
`nvarguscamerasrc` has `do-timestamp=true` and no `enable-meta` property. Source
timestamps remain input PTS/arrival estimates, not verified sensor exposure times.
NVIDIA's [Argus metadata documentation](https://docs.nvidia.com/jetson/l4t-multimedia/classArgus_1_1ICaptureMetadata.html)
and [timestamp guidance](https://forums.developer.nvidia.com/t/need-help-getting-timestamp-from-imx390-camera-using-nvarguscamerasrc/210226)
describe sensor metadata access; acquiring and calibrating that metadata would be
separate driver/plugin work.

The board reported NTP enabled but not synchronized. A read-only SSH comparison
estimated board minus workstation time at -1760.5 ms with approximately 84.5 ms
round-trip uncertainty. Neither host was treated as a clock standard and no time
or network settings were changed. Multi-host alignment therefore still requires
an independently verified clock relationship.

Do not merge the complete synchronization feature into `devel` on the claim that
all acceptance criteria passed. The separately accepted timestamp-only change
remains the `devel` merge; subsequent work remains on the feature branch.
