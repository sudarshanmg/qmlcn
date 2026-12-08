#!/bin/sh
# Install every component into tests/ui (git-ignored), then run the QML tests.
set -e
cd "$(dirname "$0")"
QMLCN_REGISTRY=.. ../bin/qmlcn init --overwrite >/dev/null
QMLCN_REGISTRY=.. ../bin/qmlcn add --all --overwrite >/dev/null
# Plain `qmltestrunner` is often Qt 5 on Linux distros; prefer Qt 6's.
for t in qmltestrunner6 /usr/lib/qt6/bin/qmltestrunner qmltestrunner; do
    command -v "$t" >/dev/null && break
done
exec "$t" \
    -input tst_controls.qml "$@"
