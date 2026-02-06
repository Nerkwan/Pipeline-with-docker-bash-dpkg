#!/bin/env bash
#выход в случае ошибки
set -e
export CC="gcc --coverage"
export CFLAGS="-O0"
export LDFLAGS="--coverage"

cd nginx
#флаг --coverage сбор данных о покрытии кода, -O0 без оптимизации
./auto/configure
make -j$(nproc)
#
./objs/nginx -v

#флаг --capture сбор данных о покрытии тетами, --directory . текущая директория сбора данных, --output-file название файла выходных данных
lcov --capture --directory . --output-file ../artifacts/coverage/coverage.info
#
#genhtml ../artifacts/coverage/coverage.info --output-directory ../artifacts/coverage

../script/package.sh coverage