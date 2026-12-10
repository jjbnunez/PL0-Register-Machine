#!/bin/sh
set -e

mkdir -p /home/lua/.local/share/nvim
mkdir -p /home/lua/.config/nvim

#chown -R lua:lua /home/lua

#exec su-exec lua "$@"
exec "$@"
