FROM ubuntu:24.04
#использование ccache для ускорения компиляции
ENV CC="ccache gcc" DEBIAN_FRONTEND=noninteractive
#apt-get больше подходит для написания Докерфайлов
RUN apt-get update && apt-get install --yes gcc make ccache build-essential gcovr lcov git debhelper fakeroot zlib1g-dev libpcre3 libpcre3-dev libssl-dev && apt-get clean 
WORKDIR /whereis

