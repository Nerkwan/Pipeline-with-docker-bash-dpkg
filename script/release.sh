#!/bin/env bash
set -e

cd nginx

#tl;dr
git config --global --add safe.directory /whereis/nginx

./auto/configure --with-http_ssl_module
make -j$(nproc)
strip objs/nginx

../script/package.sh release