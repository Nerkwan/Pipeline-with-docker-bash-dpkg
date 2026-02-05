#!/bin/env bash
#выход в случае ошибки
set -e

cd nginx
#переменная окружения. Флаг -g генерирование отладочной информации, -O0 без оптимизации
CFLAGS="-g -O0" ./auto/configure
make -j$(nproc)

objcopy --only-keep-debug objs/nginx objs/nginx.debug
strip objs/nginx
objcopy --add-gnu-debuglink=objs/nginx.debug objs/nginx

../script/package.sh debug