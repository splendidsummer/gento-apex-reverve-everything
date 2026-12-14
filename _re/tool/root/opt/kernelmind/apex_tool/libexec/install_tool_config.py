#!/usr/bin/python3
"""Initialize independent data without launching an actuator."""
import os
from pathlib import Path
import pwd
import shutil
from tool_runtime import STACK, CORE_ENV, read_env
from tool_config_provider import ToolConfig, atomic, drop_data_identity
from tool_config_migration import prepare_import


def relocate_config(source, target):
    """Move the complete revision store; retain the old path as a compatibility link."""
    source, target = Path(source), Path(target)
    target.parent.mkdir(parents=True, exist_ok=True)
    if source.is_symlink():
        if source.resolve() != target.resolve():
            raise RuntimeError(f'Configuration link points elsewhere: {source}')
        return
    if source.exists():
        if target.exists():
            # Core may have provisioned an empty directory for its read-only mount.
            generated = target/'generated'
            if generated.is_dir() and not any(generated.iterdir()):
                generated.rmdir()
            if any(target.iterdir()):
                raise RuntimeError(f'Both configuration stores contain data: {source}, {target}')
            target.rmdir()
        shutil.move(str(source), str(target))
    target.mkdir(mode=0o750, exist_ok=True)
    source.parent.mkdir(parents=True, exist_ok=True)
    source.symlink_to(target, target_is_directory=True)


def main():
    stack = read_env(STACK)
    account = pwd.getpwuid(int(stack['APEX_RUN_UID']))
    root = Path(account.pw_dir)/'.tj_config/apex-tool'
    relocate_config(Path('/etc/apex/tool'), root)
    root.mkdir(mode=0o750, parents=True, exist_ok=True)
    for path in (root, *root.rglob('*')):
        os.chown(path, account.pw_uid, account.pw_gid, follow_symlinks=False)
    values = read_env(CORE_ENV, optional=True)
    legacy = Path(stack.get('APEX_CONFIG_DIR') or values.get('APEX_CONFIG_DIR') or str(Path(account.pw_dir)/'.tj_config/apex-core'))
    # The trusted provider retains saved root solely for fixed service actions.
    os.environ['APEX_PROVIDER_UID'] = str(account.pw_uid)
    drop_data_identity()
    manager = ToolConfig(root)
    with manager.locked():
        receipt, document = prepare_import(manager, legacy)
        if document is not None:
            receipt['imported'] = receipt['source'] != 'factory'
            snapshot = {'module': 'tool', 'schema_version': 1, 'revision': 1,
                        'config': document, 'migration_notes': [receipt] if receipt['source'] != 'factory' else []}
            manager.render(snapshot)
            manager.activate(1)
            atomic(root/'state.json', {'applied_revision': 1})
            atomic(root/'migration-receipt.json', receipt)
            atomic(manager.config_file, snapshot)
        else:
            manager.initialize()
    print('Independent Tool configuration initialized; no driver started.')


if __name__ == '__main__':
    main()
