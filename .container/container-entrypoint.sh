#!/bin/sh
set -e

chown -R lua:lua /workspace || true

exec su-exec lua "$@"
