# Camera recorder per-file metadata counts

Document version: 1.0. Date: 2026-10-15. Applicable software: Camera 1.0.0
engineering source, Jazzy rosbag2_cpp 0.26.11, MCAP/rosbag metadata version 9;
Core 1.1.7.1/API v1 remains unchanged. Base: [docs/API.md](../API.md).

## Change, compatibility and migration

The zero-cache writer increments files[].message_count twice per storage write.
Only the Camera Runtime Jazzy dependency is backported from upstream
ros2/rosbag2 commit 45cba9d2fe96425063419d41e6af53d578882749 onto source
cb8fa198b93bfed90e2417b52b8645fb9ef89c2b (0.26.11). Count updates follow actual
storage writes, including the existing batch/snapshot path. No ROS/rosbag2
upgrade, format, topic, codec, timestamp, cache setting or recorder change.
Humble is not patched. The image build records the original/patched library
hashes in /etc/apex-camera-rosbag2-backport.json; this is provenance, not a new
start-time identity gate. The host ROS and host-native Camera Deb remain unchanged.

This is implemented engineering source; existing r6/test3 do not acquire it.
Historical YAML and MCAP are preserved as evidence and are not rewritten.
Publishing/installing a fixed image requires subsequent authorized release work.
No new Frontend requirement or automatic migration is introduced.

## Existing Camera recording service (unchanged)

Method/transport: ROS 2 service call, not HTTP. Relative path:
recorder/set_recording (resolved under the existing node namespace).
Type: marvin_msgs/srv/VideoCapture. Purpose: start/stop Camera video recorder.
Authentication: existing ROS domain/DDS access policy; no new credential.
Content type: ROS 2 CDR service transport; no HTTP headers/status or path/query
parameters. Request schema: start_stop boolean, save_dir string (output parent).
Example start: {start_stop: true, save_dir: /supported/root/session/video}.
Example stop: {start_stop: false, save_dir: /supported/root/session/video}.
An empty save_dir on start retains the existing recorder.directory parameter fallback.
Response schema: success boolean, message string. Both successful start and stop
currently return {success: true, message: ""}; no new success text is introduced.
Errors use success=false and an actual diagnostic string, for example
{success: false, message: 'create output directory: errno=30 (Read-only file system): filesystem error: ...'}.
Already-recording start returns {success: false, message: already}. Diagnostic
filesystem paths/strerror remain platform supplied; the ellipsis abbreviates that text.
No new numeric error code/HTTP status is added. Permission/storage/encoder errors
must remain failures. Invalid ROS field types fail ROS deserialization.

Calls are synchronous. Stop retains encoder shutdown, writer close and MCAP
finalize; no early success, shortened timeout or asynchronous job is introduced.
Existing caller timeout applies unchanged; on timeout inspect actual recorder
state before retrying. No WebSocket reconnect/heartbeat change is required.
The Core recording HTTP routes and UI request/response behavior are unaffected;
this Camera-only update adds/removes no HTTP endpoint.

## Finalized output schema

Each recording creates record_<epoch_ms>/metadata.yaml and one or more *.mcap.
YAML root rosbag2_bagfile_information retains version/storage_identifier,
starting_time.nanoseconds_since_epoch, duration.nanoseconds, message_count,
topics_with_message_count, relative_file_paths, files, compression fields,
custom_data and ros_distro. No field is added or renamed.
- message_count: unsigned aggregate message count across all files/topics.
- topics_with_message_count: list of {topic_metadata, message_count}; topic_metadata
  retains name, type, serialization_format, offered_qos_profiles, type_description_hash.
- relative_file_paths: unique file names in the same bag.
- files: list of {path, starting_time: {nanoseconds_since_epoch},
  duration: {nanoseconds}, message_count}; message_count counts only that file.
Example counters for two topics over three files: total=11, per-topic={a:6,b:5},
files=[{path:record_0.mcap,message_count:4},{path:record_1.mcap,message_count:5},
{path:record_2.mcap,message_count:2}]. Timing fields remain the original integers.
These are serialized message counts, not a promise of one decoded video frame
per ROS message. Empty snapshot tail files may legitimately have count zero.

## Verification

Preserved real samples are enumerated via MCAP Message records independently
of YAML and compared separately with MCAP Statistics records. Deterministic
real-writer tests cover single file, forced splits, same writer close/open twice,
idempotent close, buffered writes and snapshot finalize. They compare raw
serialized topic/timestamp/payload hashes, file/topic/total counts and internal
statistics. See test/recording_metadata_counts.py (write inside isolated ROS
image; verify with an isolated MCAP Python reader). Actual executions and
remaining hardware/installed integration gates are in the task evidence; source
review or a historical r6 hardware PASS is not fixed-image validation.
