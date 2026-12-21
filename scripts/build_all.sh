#!/bin/zsh
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

TOKENBOARD_EDITION=full "$ROOT_DIR/scripts/build_dmg.sh"
TOKENBOARD_EDITION=teambuddy "$ROOT_DIR/scripts/build_dmg.sh"
