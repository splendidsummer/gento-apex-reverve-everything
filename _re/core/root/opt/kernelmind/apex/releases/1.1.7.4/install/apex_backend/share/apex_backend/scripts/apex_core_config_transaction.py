#!/usr/bin/env python3
"""Preserve the Core configuration store across a failed package upgrade."""
import argparse
import fcntl
import json
from pathlib import Path
import shutil
import subprocess


def backup_config(root, directory):
    root, directory = Path(root).resolve(), Path(directory)
    if root == Path('/') or directory.resolve().is_relative_to(root):
        raise ValueError('Configuration backup must be outside a non-root configuration directory')
    if root.exists():
        with (root / 'config.lock').open('a+') as lock:
            fcntl.flock(lock, fcntl.LOCK_EX)
            # cp -a preserves ownership, ACLs and relative current links. A root
            # installer must not turn the restored store into root-owned data.
            subprocess.run(['cp', '-a', '--', str(root) + '/.', str(directory / 'store')], check=True)
    (directory / 'snapshot.json').write_text(json.dumps({'root': str(root) if root.exists() else None}))


def restore_config(directory):
    directory = Path(directory)
    metadata = directory / 'snapshot.json'
    if not metadata.exists():
        return  # Backup failed before the installer could mutate configuration.
    root = json.loads(metadata.read_text())['root']
    if root is None:
        return
    root = Path(root)
    root.mkdir(parents=True, exist_ok=True)
    with (root / 'config.lock').open('a+') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        # Keep the mounted root and its lock inode stable while removing the
        # candidate's revisions, state and migration files before restoring.
        for path in root.iterdir():
            if path.name == 'config.lock':
                continue
            if path.is_dir() and not path.is_symlink():
                shutil.rmtree(path)
            else:
                path.unlink()
        subprocess.run(['cp', '-a', '--', str(directory / 'store') + '/.', str(root)], check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    actions = parser.add_subparsers(dest='action', required=True)
    backup = actions.add_parser('backup')
    backup.add_argument('root', type=Path)
    backup.add_argument('directory', type=Path)
    restore = actions.add_parser('restore')
    restore.add_argument('directory', type=Path)
    args = parser.parse_args()
    if args.action == 'backup':
        backup_config(args.root, args.directory)
    else:
        restore_config(args.directory)


if __name__ == '__main__':
    main()
