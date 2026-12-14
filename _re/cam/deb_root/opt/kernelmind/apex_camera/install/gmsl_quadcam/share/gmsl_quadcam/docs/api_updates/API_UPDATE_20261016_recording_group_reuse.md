# Camera account setup: reuse the host recording GID

Document version1.0; date2026-10-16. Applicable: next Camera host-package companion to Core1.1.7.2;
source base25460819de588b2ff68a0cdbc94e7d9b38e9d0d5; Runtime/HTTP/ROS schemas unchanged.
Base: [API.md](../API.md). Implemented source patch; only isolated validation, no formal build/install or hardware acceptance.

## Interface / compatibility

Transport/method: privileged local CLI `/opt/kernelmind/apex_camera/bin/camera-account-setup`. HTTP path/method/query/header/Content-Type: not applicable.
Authentication: existing root-only Camera package configuration flow. Request: no arguments; reads actual NSS group/account data.
Example: `/opt/kernelmind/apex_camera/bin/camera-account-setup` executed by the package's existing postinst.
Success: exit0, no new stdout/JSON response schema, user/group remains available with required video/render/recording memberships.
Failure: nonzero (existing fail uses1), diagnostic `Camera account contract: ...`; e.g. non-root, conflicting Camera user or zero recording GID.
Example diagnostic: `Camera account contract: apex-recording must have a nonzero numeric GID`.
Synchronous; no new timeout, asynchronous job, retry or reconnect contract.

Previously an existing recording GID>=1000 failed solely on range. Now an existing nonzero GID is reused unchanged;
missing group still uses existing groupadd --system allocation, no fixed number. Core may create this shared group before Camera installation.
Camera own UID/primary GID must still be valid system identities; nologin/home/locked-password and membership allowlists are unchanged.
Core does not create apex-camera. No new users, broad membership, storage fallback or runtime rebuild.
No data migration; existing bags and user config are preserved. Fixed Camera1016 checkpoint/artifacts remain unchanged.

## Verification

Baseline2179 rejection reproduced with original1016 helper in an isolated NSS/rootfs.
Patched real sysusers/account/tmpfiles setup joins existing2179, remains idempotent, and actual host/Docker low-privilege identities
can write/finalize selected storage while unrelated private-home fixture remains unreadable.
Exact results and commands belong to APEX_FIRST_INSTALL_RECORDING_GROUP_AND_HOME_STORAGE_DEFAULT_FIX evidence.
This host-helper companion is a separate source patch; the Core Camera gitlink is not silently relabeled as1016 or updated to it.
