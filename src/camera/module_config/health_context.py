#!/usr/bin/env python3
import os
import sys
from runtime_context import environment
os.environ.update(environment())
os.environ['APEX_CAMERA_HEALTH_CONTEXT'] = '1'
os.execvp(sys.argv[1], sys.argv[1:])
