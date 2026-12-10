#!/usr/bin/env bash

set -e

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)

LUX_BIN="$(command -v lux || echo "$SCRIPT_DIR/lux/bin/lux")"

if [[ ! -e "${LUX_BIN}" ]]; then
  echo "no lux binary available"
  exit 1
fi

LUX="$LUX_BIN --multiplier=${TIMEOUT_MULTIPLIER:-1000}"

# On macOS, /bin/sh is bash with readline line editing. Readline wraps long
# echoed commands at the terminal width, so the `??$command` matches in
# wait-for fail. Use dash, as /bin/sh is on Linux CI.
if [[ "$(uname -s)" == "Darwin" && -x /bin/dash ]]; then
  LUX="$LUX --shell_cmd=/bin/dash"
fi

$LUX ${@:-tests/*.lux}
