#!/usr/bin/env python3
"""Decode Apex.Interaction bindings (TeleopInteractionConfigSO / TeleopInteractionDispatcher)
from raw MonoBehaviour bytes in a Unity bundle whose type trees are stripped.

usage: unity_interaction.py <data.unity3d>
Field order and types come from the IL2CPP dump; serialization follows Unity's rules
(4-byte alignment after bool/byte/string, int32 counts, PPtr = int32 fileID + int64 pathID).
"""
import struct
import sys

import UnityPy

TRIGGER = {0: 'SingleClick', 1: 'DoubleClick', 2: 'LongPress'}
CALL_MODE = {0: 'EventDefined', 1: 'Void', 2: 'Object', 3: 'Int', 4: 'Float', 5: 'String', 6: 'Bool'}


class R:
    def __init__(self, b):
        self.b, self.p = b, 0

    def i32(self):
        v = struct.unpack_from('<i', self.b, self.p)[0]
        self.p += 4
        return v

    def f32(self):
        v = struct.unpack_from('<f', self.b, self.p)[0]
        self.p += 4
        return v

    def align(self):
        self.p = (self.p + 3) & ~3

    def boolean(self):
        v = self.b[self.p]
        self.p += 1
        self.align()
        return bool(v)

    def string(self):
        n = self.i32()
        s = self.b[self.p:self.p + n].decode('utf-8', 'replace')
        self.p += n
        self.align()
        return s

    def pptr(self):
        fid = self.i32()
        pid = struct.unpack_from('<q', self.b, self.p)[0]
        self.p += 8
        return fid, pid

    def header(self):
        self.pptr()
        self.boolean()
        self.pptr()
        return self.string()


def main():
    env = UnityPy.load(sys.argv[1])
    objs, scripts = {}, {}
    for o in env.objects:
        objs[(o.assets_file.name, o.path_id)] = o
        if o.type.name == 'MonoScript':
            scripts[(o.assets_file.name, o.path_id)] = o.read().m_ClassName
    names = {}

    def target(f, ptr):
        fid, pid = ptr
        if pid == 0:
            return None
        fname = f.name if fid == 0 else f.externals[fid - 1].path.split('/')[-1]
        return fname, pid

    def cls_of(o):
        if o.type.name != 'MonoBehaviour':
            return o.type.name
        r = R(o.get_raw_data())
        r.pptr()
        r.boolean()
        return scripts.get(target(o.assets_file, r.pptr()), '?')

    def name_of(f, ptr):
        key = target(f, ptr)
        if key is None:
            return None
        if key not in names:
            o = objs.get(key)
            if o is None:
                names[key] = f'<external {key}>'
            elif o.type.name == 'MonoBehaviour':
                r = R(o.get_raw_data())
                go = r.pptr()
                r.boolean()
                r.pptr()
                n = r.string()
                if not n and go[1]:
                    g = objs.get(target(o.assets_file, go))
                    n = g.read().m_Name if g is not None else ''
                names[key] = f'{cls_of(o)}:{n}'
            else:
                try:
                    names[key] = f'{o.type.name}:{o.read().m_Name}'
                except Exception:
                    names[key] = o.type.name
        return names[key]

    def unity_event(f, r):
        calls = []
        for _ in range(r.i32()):
            target_ptr = r.pptr()
            r.string()
            method = r.string()
            mode = r.i32()
            obj_arg = r.pptr()
            obj_tn = r.string()
            iarg, farg = r.i32(), r.f32()
            sarg = r.string()
            barg = r.boolean()
            state = r.i32()
            arg = {2: name_of(f, obj_arg), 3: iarg, 4: farg, 5: sarg, 6: barg}.get(mode)
            calls.append(f'{name_of(f, target_ptr)}.{method}({"" if arg is None else repr(arg)}) [{CALL_MODE.get(mode, mode)}, state={state}]')
        return calls

    mbs = [o for o in objs.values() if o.type.name == 'MonoBehaviour']
    for o in mbs:
        if cls_of(o) == 'TeleopInteractionConfigSO':
            r = R(o.get_raw_data())
            n = r.header()
            acts = [name_of(o.assets_file, r.pptr()) for _ in range(r.i32())]
            print(f'config {n!r}: {TRIGGER.get(r.i32())} {acts}')
    for o in mbs:
        if cls_of(o) == 'TeleopInteractionDispatcher':
            f = o.assets_file
            r = R(o.get_raw_data())
            r.header()
            print('dispatcher inputActionTrigger =', name_of(f, r.pptr()))
            for _ in range(r.i32()):
                fname = r.string()
                print(f'  function {fname!r}:')
                for c in unity_event(f, r):
                    print('     ', c)
            for _ in range(r.i32()):
                cfg = name_of(f, r.pptr())
                print(f'  binding {cfg} -> {r.string()!r}')
            print('  trailing bytes:', len(r.b) - r.p)


if __name__ == '__main__':
    main()
