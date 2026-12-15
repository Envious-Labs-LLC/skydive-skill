#!/bin/bash
# Installs PyObjC for skydive-send into a private folder (.venv) inside this skill.
# Safe to run again, for example after a Python upgrade.
set -euo pipefail
SKILL="$(cd "$(dirname "$0")/.." && pwd)"
PYTHON="${PYTHON:-python3}"
"$PYTHON" -c 'import sys; sys.exit(0 if sys.version_info >= (3, 9) else "Python 3.9 or newer is needed.")'
"$PYTHON" -m venv --clear "$SKILL/.venv"
VPY="$SKILL/.venv/bin/python3"
"$VPY" -m pip install --upgrade pip
"$VPY" -m pip install --only-binary :all: \
  pyobjc-framework-Cocoa pyobjc-framework-Quartz pyobjc-framework-ApplicationServices
"$VPY" -c 'import AppKit, ApplicationServices, Quartz'
echo "Ready."
