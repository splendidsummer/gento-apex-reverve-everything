#!/usr/bin/env python3
"""Read distinct content identities from docker-save (legacy or OCI) archives."""
import hashlib
import gzip
import json
import re
import tarfile
from sdk_payload import sdk_path


def identity(path, image):
    with tarfile.open(path, 'r:*') as bundle:
        def read(name):
            member = bundle.getmember(name)
            if not member.isfile():
                raise ValueError('Archive object must be a regular file: ' + name)
            return bundle.extractfile(member).read()

        def blob(descriptor):
            digest = descriptor['digest']
            if not digest.startswith('sha256:'):
                raise ValueError('Unsupported object digest')
            data = read('blobs/sha256/' + digest[7:])
            if 'sha256:' + hashlib.sha256(data).hexdigest() != digest:
                raise ValueError('OCI object digest mismatch')
            if len(data) != descriptor['size']:
                raise ValueError('OCI object size mismatch')
            return json.loads(data)

        matches = [m for m in json.loads(read('manifest.json')) if image in (m.get('RepoTags') or [])]
        if len(matches) != 1:
            raise ValueError('Archive must have one expected RepoTag')
        item = matches[0]
        config_bytes = read(item['Config'])
        config_digest = 'sha256:' + hashlib.sha256(config_bytes).hexdigest()
        if item['Config'].split('/')[-1].removesuffix('.json') != config_digest[7:]:
            raise ValueError('Config content digest mismatch')
        config = json.loads(config_bytes)
        if config.get('architecture') != 'arm64' or config.get('os') != 'linux':
            raise ValueError('Expected linux/arm64 Runtime')
        if not item.get('Layers'):
            raise ValueError('Archive missing layers')
        diff_ids = config.get('rootfs', {}).get('diff_ids', [])
        if config.get('rootfs', {}).get('type') != 'layers' or len(diff_ids) != len(item['Layers']):
            raise ValueError('Runtime RootFS/layer count mismatch')
        for layer, diff_id in zip(item['Layers'], diff_ids):
            if not bundle.getmember(layer).isfile():
                raise ValueError('Layer missing or not regular')
            if not re.fullmatch(r'sha256:[0-9a-f]{64}', diff_id):
                raise ValueError('Invalid RootFS diff_id')
            stream = bundle.extractfile(layer)
            compressed = stream.read(2) == b'\x1f\x8b'
            stream.seek(0)
            if compressed:
                stream = gzip.GzipFile(fileobj=stream)
            digest = hashlib.sha256()
            for chunk in iter(lambda: stream.read(1024 * 1024), b''):
                digest.update(chunk)
            if 'sha256:' + digest.hexdigest() != diff_id:
                raise ValueError('Runtime layer content/order mismatch')
        if (config.get('config', {}).get('Labels') or {}).get('com.kernelmind.apex.gento-sdk-payload') == 'absent':
            for layer in item['Layers']:
                with tarfile.open(fileobj=bundle.extractfile(layer), mode='r|*') as content:
                    for member in content:
                        if sdk_path(member.name):
                            raise ValueError('SDK-free Runtime contains SDK payload in layer: '+member.name)
        result = {'image_config_digest': config_digest, 'manifest_digest': None,
                  'oci_index_digest': None, 'archive_format': 'docker-save', 'config': config}
        if 'index.json' in bundle.getnames():
            index = json.loads(read('index.json'))
            descriptors = [d for d in index['manifests'] if
                d.get('annotations', {}).get('io.containerd.image.name') in (image, 'docker.io/library/' + image)]
            if len(descriptors) != 1:
                raise ValueError('OCI archive must have one tagged descriptor')
            descriptor = descriptors[0]
            manifest = blob(descriptor)
            result['archive_format'] = 'docker-save+oci'
            if descriptor['mediaType'] == 'application/vnd.oci.image.index.v1+json':
                result['oci_index_digest'] = descriptor['digest']
                platforms = [d for d in manifest['manifests'] if d.get('platform', {}).get('architecture') == 'arm64'
                             and d.get('platform', {}).get('os') == 'linux']
                if len(platforms) != 1:
                    raise ValueError('Expected one linux/arm64 manifest')
                descriptor = platforms[0]
                manifest = blob(descriptor)
            if descriptor['mediaType'] not in ('application/vnd.oci.image.manifest.v1+json', 'application/vnd.docker.distribution.manifest.v2+json'):
                raise ValueError('Unsupported manifest type')
            result['manifest_digest'] = descriptor['digest']
            if manifest['config']['digest'] != config_digest or blob(manifest['config']) != config:
                raise ValueError('OCI and docker-save config identities disagree')
            if ['blobs/sha256/' + d['digest'][7:] for d in manifest['layers']] != item['Layers']:
                raise ValueError('OCI and docker-save layer identities disagree')
        return result


def verify_loaded(metadata, loaded, image):
    if metadata.get('schema_version') != 4 or metadata.get('image') != image:
        raise ValueError('Runtime metadata schema/image mismatch; rebuild legacy Core metadata')
    for key in ('archive_sha256', 'image_config_digest'):
        pattern = r'[0-9a-f]{64}' if key == 'archive_sha256' else r'sha256:[0-9a-f]{64}'
        if not re.fullmatch(pattern, metadata.get(key) or ''):
            raise ValueError('Runtime metadata missing/invalid: ' + key)
    if metadata.get('image_id') != metadata['image_config_digest']:
        raise ValueError('Legacy config alias disagrees')
    # Docker stores can regenerate the OCI envelope; config and RootFS content are portable.
    if metadata['image_config_digest'] != loaded['image_config_digest']:
        raise ValueError('Loaded Runtime content mismatch: image_config_digest')
    labels = loaded['config'].get('config', {}).get('Labels') or {}
    if labels.get('com.kernelmind.apex.runtime-version') != image.rsplit(':', 1)[-1]:
        raise ValueError('Loaded Runtime compatibility mismatch: runtime_version')
    if labels.get('com.kernelmind.apex.gento-sdk-version') != metadata.get('gento_sdk_built_with'):
        raise ValueError('Loaded Runtime compatibility mismatch: gento_sdk_version')
    for field, label in [('runtime_abi','runtime-abi'), ('ros_distro','ros-distro'),
                         ('gento_sdk_built_with','gento-sdk-built-with'), ('gento_sdk_abi','gento-sdk-abi'),
                         ('python_version','python-version'), ('gento_sdk_compatible','gento-sdk-compatible')]:
        if not metadata.get(field) or labels.get('com.kernelmind.apex.' + label) != metadata[field]:
            raise ValueError('Loaded Runtime compatibility mismatch: ' + field)
    if metadata.get('gento_sdk_owner') == 'core':
        if (labels.get('com.kernelmind.apex.gento-sdk-owner') != 'core' or
                labels.get('com.kernelmind.apex.gento-sdk-payload') != 'absent'):
            raise ValueError('Loaded Runtime SDK ownership/payload mismatch')
    if metadata.get('runtime_role') != 'base' or labels.get('com.kernelmind.apex.role') != 'base':
        raise ValueError('Expected base Runtime')
    if metadata.get('architecture') != 'arm64' or metadata.get('supported_platforms') != labels.get('com.kernelmind.apex.supported-platforms', '').split(','):
        raise ValueError('Loaded Runtime platform mismatch')


if __name__ == '__main__':
    import sys
    try:
        metadata = json.load(open(sys.argv[2]))
        loaded = identity(sys.argv[1], sys.argv[3])
        verify_loaded(metadata, loaded, sys.argv[3])
        print(json.dumps({k:v for k,v in loaded.items() if k != 'config'}, sort_keys=True))
    except (ValueError, KeyError, TypeError, OSError, EOFError, tarfile.TarError) as error:
        sys.exit('ERROR: ' + str(error))
