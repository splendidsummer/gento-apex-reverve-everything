#!/usr/bin/env python3
"""Rename the historical Core configuration store during package installation."""
import argparse
from pathlib import Path
import shutil


def migrate(home, target):
    home, target = Path(home), Path(target)
    if target != home / '.tj_config/apex-core':
        return  # Explicit custom configuration directories retain their location.
    source = home / '.tj_config/apex-beta'
    if source.is_symlink():
        if source.resolve() != target.resolve():
            raise RuntimeError(f'Legacy Core configuration points elsewhere: {source}')
        return
    if not source.exists():
        return
    if target.exists():
        if any(target.iterdir()):
            raise RuntimeError(f'Both Core configuration stores contain data: {source}, {target}')
        target.rmdir()
    shutil.move(str(source), str(target))
    source.symlink_to('apex-core', target_is_directory=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('home', type=Path)
    parser.add_argument('target', type=Path)
    args = parser.parse_args()
    migrate(args.home, args.target)


if __name__ == '__main__':
    main()
