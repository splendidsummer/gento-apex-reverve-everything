# Camera Runtime source review and engineering evidence boundaries

Date: 2026-10-16. Camera1.0.0; Orin/Humble/L4T36/CUDA12 and
N1100/Jazzy/L4T38.4/CUDA13. This records source review for a user-owned commit,
not formal release approval. Core test3 and the 1014 delivery stay frozen.
Source base is `39a79c914cd0bfea41c843026723a2806924ae85`; the reviewed changes
are uncommitted until the user executes the prepared commands.

## Candidate to source mapping

| Component | Engineering identity | Source / payload provenance |
|---|---|---|
| Orin Runtime r5 | tar SHA256 `987f11c556f07f752d476ffdca1fcfb6ae85b3f9bf6f8a581870fb9e80edcdd8` | compile snapshot `75e54d9491db745bc4c4e289fdc216987f9f4bb4c3501ff909db55591e38e433` |
| Orin validation Deb | SHA256 `a4da7d12b4710dec85c44ba2e01cef0fbbe575d2eb78c31b77cf833e729a1aed` | control/source snapshot `5d4ce54d75996952fdc4b07c3ffda2ec5e25bd7ba0d8435a32fee5c31df4a568`; 606 installed non-conffile payload hashes matched |
| N1100 Runtime r7 | tar SHA256 `f2b1690f805e0dfb9d87efea7c0fd413f5abab4a57079a904e0a425dd43335bb` | r6 application snapshot `e0b2d7c419f84ebf7902ab84c78de269d37ba4dc4aa31c6a2f332a85e24bf605`; 570 application files unchanged; dependency-only assembly source `4cdc2dd19c8d74d656bbc79f9c7d06a697e8a69a4908f7fd877a9ecc3bce51f3` |
| N1100 final validation Deb | SHA256 `e3dfd216734b8aa311c95ad5c12b7d73cc2692e0811b8f262d164bc1f1b5527d` | control/source snapshot `6e3380e6a54af715499a9175eb74d0df201226493f376a76e87f3ec3d965ff0c`; 632 installed regular payload hashes matched |
| Jazzy backport | payload tar SHA256 `9f0c319d0f9826dd716d1142a6380983cedddb99481395ebd812b4601cb1721b` | actual r7-loaded `/opt/ros/jazzy/lib/librosbag2_cpp.so` SHA256 `952f87aae900067f933fb66936e1011589f9d8b2e12d532290e07a49b7398e15` |

These are different snapshots and different object types. A source-manifest SHA,
Docker local image/config ID and saved tar SHA are never interchangeable.
Orin r5 local manifest/index ID was reported as `sha256:500d869812f5dedb7c8d59070d779d6641fa43c031072f51ca8b5f2a1858148d`;
its target load config ID is `sha256:528b52df6aa72531b864b1921aa4bbbe89d33caf398e1e42c3bb7fe9dd00b252`.
N1100 r7 local Docker ID is `sha256:ddc3c10783c0f5698943ddcad8ba62bdd30b7e97ee4bfa092e53de28d203cbf2`.

## Cross-platform shared source delta

The N1100 final-Deb snapshot to Orin final-Deb snapshot changes seven files:

| File | Effect and evidence boundary |
|---|---|
| `packaging/control_plane/common/apex-camera.service` | Adds APEX_WS_SETUP=/dev/null for native Camera; shared-helper isolation tested on both ROS distro fixtures, actual final Orin installed/Host probe passed; new N1100 unit not installed in its closed window |
| `packaging/control_plane/common/camera-health` | Explicit helper guard prevents Core underlay auto-source; both distro fixtures preserve actual setup failures; later version not proven by earlier N1100 Deb |
| `packaging/runtime/prepare_compose.py` | Injects the same guard into container environment; both platform renderers offline checked; final Orin installed path passed; new N1100 renderer not installed in its closed window |
| `packaging/formal/internal/build_camera_deb_impl.sh` | Orin-only engineering Runtime pairing input and Docker-unit boundary gate; does not change N1100 package builder or r7 bytes |
| `test/test_camera_host_underlay.py` | New offline compatibility checks; not hardware evidence |
| `docs/API.md` | Underlay documentation |
| `docs/api_updates/API_UPDATE_20261015_camera_host_underlay_isolation.md` | Independent historical contract update |

This review adds build-context cache exclusion, an explicit N1100 external
checkout requirement, explicit optional helper-test input, and documentation.
It does not change native Camera, launch, recorder, deployed control helper,
image library, stop timeout or frontend protocol bytes. No candidate was rebuilt;
new source/build-tool checks do not retroactively change old candidate identities.
The new N1100 underlay policy remains a future installed regression item.

## Review conclusions and scope

- Dedicated locked Camera user and resolved UID/GID/supplementary groups remain.
  Read/traverse config ACLs and inherited revisions, stable recording-parent
  mapping and the apex-recording storage contract remain; no chmod777/root
  Camera/privileged container or whole host ROS/library-directory mount added.
- Required matching ROS/Camera setup errors remain errors. Humble/Jazzy messages
  compile from the immutable pin separately; Jazzy rosbag2 patch is skipped on
  Humble and does not alter host ROS or Camera application recording code.
- Selector refuses observed active old executors, only changes execution and
  never starts/falls back. Operators stop old selection before changing it.
  Concurrent out-of-band manual hardware owners remain outside this procedure;
  no claim that root-level unrelated commands are globally serialized.
- Compose130/SIGINT is normalized only with requested unit deactivation and
  actual container exited/not-running/exit0. Startup/crash/timeout failures stay
  failures. Graceful stop/finalize budgets remain20s/35s; no forced kill or
  early running/stopped success. No Robot/Teleop/Tool action is introduced.
- Native Chromium libwebrtc publisher, real stdout/stderr journal flow and
  original HTTP/WS protocols remain; no fake log, frame or device state.
- Existing Camera account/recording/error/Orin GLib fixes are in the base commit;
  this review does not descend to the older Core Camera gitlink.
- External build inputs and source archive/license provenance are declared in
  [Runtime README](../packaging/runtime/README.md#source-review-and-declared-external-inputs-2026-10-16).
  Build artifacts, private logs/config, raw captures and image tars stay outside Git.

## Remaining acceptance matrix

Each row is independent. NOT_RUN/PENDING is not a confirmed source defect.

| Platform | Item | Existing evidence | Incomplete work | Required conditions | Confirmed source defect? |
|---|---|---|---|---|---|
| Orin | Original UI WebRTC | User confirmed visible real picture and normal logs/direction | No machine-decoded receiver PASS inferred | Retain original UI result | No |
| Orin | Independent aiortc | ICE completed/PC connected, RTP received, decoder called536times, decoded0 | Root cause UNRESOLVED | Future focused interoperability window if pursued; no camera rerun in this review | Unconfirmed |
| Both | Original UI recording | Independent Core APIs recorded data/video and finalized | Actual original UI Record Start/Stop not captured | Explicit safe Camera window and standalone recorder, no motion module start | No |
| Both | Original UI directory edit | Supported config API Apply/new-root actual mapping passed | Original UI config edit/Apply while Docker selected not validated | Released window; original client; no manual permission pre-init | No |
| Both | Host recording counts | Candidate Docker→Host actual four-camera images passed | Separate native recording raw MCAP/file/topic/total check | Released Camera window, own new bag | No |
| Both | Physical slot mapping | Four logical H264 streams; Orin user direction confirmation | Connector-to-logical-slot mapping not enumerated; N1100 direction not separately confirmed | Human slot/orientation observation | No |
| Orin | D435 independent/coexistence | Actual RGB/depth/CameraInfo and separate-project GMSL coexistence passed | Long stability/profile-quality coverage remains separate | Existing evidence retained; dedicated long-run window for more | No |
| N1100 | D435 | HARDWARE_NOT_PRESENT in prior window | Independent RGB-D and coexistence not run | D435 on released N1100 | No |
| Both | Frequency/loss/stability | Short sample counts/decoded files; candidate-specific earlier tests retained | Long-run per-topic rates/resources, aligned sender/receiver loss and soak incomplete | Frozen config, synchronized count windows and sender reference | No |
| N1100 | Later shared underlay guard | Both-distro offline checks; previous package actual UI/switch PASS | Installed new unit/renderer/health delta not rerun | Future new package + released window | No |
| Both | Fresh install/formal release | Engineering temporary installs/restoration passed | Fresh device install and formal freeze/build not approved here | Separate user-controlled release phase | No |

Orin data599/video601 are separate output paths/windows. Each MCAP message count
matches its own internal statistics and metadata. Their difference alone proves
neither duplicate messages nor end-to-end loss, and equality would not prove
zero loss without aligned sender/reference windows. N1100 Core API samples are
separate evidence, not a numerical extension of Orin samples.

## aiortc existing-evidence review

The LAN-selected diagnostic snapshot reports packetsReceived16543/packetsLost0,
539 RTP timestamps, 536 decoder calls and0decoded frames. The raw hook counted PT96=16547 and two empty PT97 packets; this
hook count is not the standardized inbound-rtp packet count and must not be
substituted for it. The decoded access-unit scan found527 AUD and527 P-slice
NALs, with no SPS/PPS/IDR observed during that18-second interval. The test captures
only its bounded receive window; it does not establish sender keyframe timing,
full-session parameter delivery, browser negotiation or a decoder defect.
Failure is after signaling/ICE/RTP arrival and at decodable-frame production.
It remains an unresolved interoperability item: no dependency upgrade, publisher
rewrite, hardware retry or blanket client-blame is justified by these records.
The original UI picture PASS and this diagnostic NOT_PASS both remain valid.

## Closed test windows and release boundaries

Orin original formal Camera package/payload restored; Host inactive/disabled,
config effective values restored at revision49/pendingempty, original UI global
reconnect200/connectedtrue and eventsWS101/real frames; user confirmed normal.
N1100 original Camera package/config restored; independent Backend watchdog
runtime-policy workaround is documented by its own task and is not in this commit.
No device action in this source review. Core/Backend/Tool/Common Runtime/Frontend
and fixed test3/1014 archive remain unchanged. FULL_CAMERA_ACCEPTANCE=PARTIAL;
REMOTE_FROZEN=no; FORMAL_BUILD/INSTALL=NOT_RUN;
READY_FOR_DUAL_PLATFORM_FORMAL_BUILD=no. Source review/commit readiness is a
separate gate and can pass with the remaining acceptance matrix preserved.
