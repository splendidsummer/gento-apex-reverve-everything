"""Managed configuration definitions matching the native master-sync runtime."""
import copy
import math

SLOTS = ('head_left', 'head_right', 'wrist_left', 'wrist_right')
DEFAULTS = dict(master_slot=0, sync_policy='latest', sync_queue_size=2, sync_wait_ms=0.0)


def add_defaults(document):
    result = copy.deepcopy(document)
    mosaic = result['quad_csi_quickview']['ros__parameters'].setdefault('mosaic', {})
    for name, value in DEFAULTS.items():
        mosaic.setdefault(name, value)
    return result


def extend_schema(schema):
    mosaic = schema['properties']['quad_csi_quickview']['properties']['ros__parameters']['properties']['mosaic']['properties']
    mosaic.update({
        'master_slot': dict(type='integer', minimum=0, maximum=3, default=0,
                            description='驱动拼图输出的主相机槽位，0为head_left；修改后重启相机生效。'),
        'sync_policy': dict(type='string', enum=['latest', 'nearest'], default='latest',
                            description='latest取最新帧；nearest按主相机时间就近选择，不代表硬件曝光同步。'),
        'sync_queue_size': dict(type='integer', enum=[2, 3], default=2,
                                description='就近配帧保留的输入历史帧数。'),
        'sync_wait_ms': dict(type='number', minimum=0, default=0.0,
                             description='全组共享等待上限，单位ms；最多半个主相机帧周期。'),
    })
    mosaic['fps']['description'] = '主相机超时后的预览兜底帧率；采集帧率由相机profile决定。'
    return schema


def validate_sync(parameters, configs):
    values = dict(DEFAULTS, **parameters.get('mosaic', {}))
    master = values['master_slot']
    if type(master) is not int or not 0 <= master < 4:
        raise ValueError('mosaic.master_slot must be an enabled slot in 0..3')
    config = configs.get(SLOTS[master], {})
    if not config.get('source_uri'):
        raise ValueError('mosaic.master_slot must select an enabled camera')
    fps = config.get('fps')
    if type(fps) is not int or fps <= 0:
        raise ValueError('master camera fps must be a positive integer')
    if values['sync_policy'] not in ('latest', 'nearest'):
        raise ValueError('mosaic.sync_policy must be latest or nearest')
    depth = values['sync_queue_size']
    if type(depth) is not int or depth not in (2, 3):
        raise ValueError('mosaic.sync_queue_size must be 2 or 3')
    wait = values['sync_wait_ms']
    if type(wait) not in (int, float) or not math.isfinite(wait) or not 0 <= wait <= 500.0 / fps:
        raise ValueError('mosaic.sync_wait_ms must be finite, non-negative and at most half a master frame period')
