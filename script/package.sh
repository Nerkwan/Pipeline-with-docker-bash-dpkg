#!/bin/env bash
RUN_ID=$(date +"%Y%m%d-%H%M%S")
REVISION=local-${RUN_ID}
BUILD_TYPE=$1
PACKAGE_NAME=package_${REVISION}_${BUILD_TYPE}

#создание директории и control-файла с метаданными пакета
mkdir -p pkg/DEBIAN
cat > pkg/DEBIAN/control << EOF
Package: nginx-custom
Version: 1.0-${REVISION}
Architecture: amd64
Maintainer: Me
Description: Custom nginx build (${BUILD_TYPE})
EOF

mkdir -p pkg/usr/sbin
cp objs/nginx pkg/usr/sbin/nginx

#создание deb-пакета и сохранение в директории с артефактами
dpkg-deb --build pkg ../artifacts/deb/${PACKAGE_NAME}.deb

#удаление временной директории
rm -rf pkg

