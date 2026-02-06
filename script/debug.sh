#!/bin/env bash
#выход в случае ошибки
set -e

cd nginx
#переменная окружения. Флаг -g генерирование отладочной информации, -O0 без оптимизации
CFLAGS="-g -O0" ./auto/configure
make -j$(nproc)

#извлечение отладочной информации из objs/nginx и помещение её в nginx.debug
objcopy --only-keep-debug objs/nginx objs/nginx.debug
#удаление отладочной информации
strip objs/nginx
#ссылка на отладочную информацию в файле objs/nginx
objcopy --add-gnu-debuglink=objs/nginx.debug objs/nginx

../script/package.sh debug