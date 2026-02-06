#!/bin/env bash

IMAGE_NAME=my-image
#переменная для принятия аргумента при запуске скрипта
BUILD_TYPE=$1

#если не указан вид сборки, то выход с ошибкой
if [[ -z "$BUILD_TYPE" ]]; then
    echo "Выберите тип сборки: release, debug or coverage"
    exit 1
fi

# -z length of string = 0 проверка существования образа с заданным именем
# поиск Docker-образа и его сборка
if [[ -z "$(docker images -q $IMAGE_NAME)" ]]; then
    echo "$IMAGE_NAME не найден";
    docker build -t $IMAGE_NAME .
else
    echo "$IMAGE_NAME найден"
fi
#запуск контейнера с подключёнными рабочей директорией и ccache. --rm удаление контейнера при выходе из него. -e передача типа сборки через переменную окружения
docker run --rm -it -v $(pwd):/whereis -v $(pwd)/ccache:/root/.ccache -e BUILD_TYPE=$BUILD_TYPE $IMAGE_NAME bash build_type.sh  #2>&1 > ./artifacts/logs/123.txt



