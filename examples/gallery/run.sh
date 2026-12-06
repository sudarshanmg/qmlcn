#!/bin/sh
# Install every component into ./ui with the CLI (the same way you would),
# then open the gallery. Re-run after editing anything in registry/.
set -e
cd "$(dirname "$0")"
../../bin/qmlcn init --overwrite >/dev/null
../../bin/qmlcn add --all --overwrite >/dev/null
exec qs -p .
