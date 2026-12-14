#!/usr/bin/env python3
from __future__ import annotations

import sys
from pathlib import Path


source_root = Path(__file__).resolve().parents[1]
if (source_root / "apex_backend").is_dir():
    sys.path.insert(0, str(source_root))
    from apex_backend.module_lifecycle import cli_main
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    from module_lifecycle import cli_main


if __name__ == "__main__":
    raise SystemExit(cli_main())
