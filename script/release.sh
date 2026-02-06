#!/bin/env bash

set -e
#выход из скрипта в случае ошибки

cd nginx


#выполнение скрипта конфигурации с набором модулей для работы nginx
./auto/configure --with-http_ssl_module
#сборка с помощью make с использованием всех доступных процессоров
make -j$(nproc)
#удаление отладочной информации
strip objs/nginx

../script/package.sh release