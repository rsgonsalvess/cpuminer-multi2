# Usage: docker build .
# Usage: docker run rsgonsalvess/cpuminer-multi2 -a xevan --url=stratum+tcp://yiimp.ccminer.org:3739 --user=1N1GbghnmMAshkyAxtoiPH3XqSVi9AD5HU --pass=x

FROM		ubuntu:14.04
MAINTAINER	Tanguy Pruvot <rsgonsalvess@live.com>

RUN		apt-get update -qq

RUN		apt-get install -qy automake autoconf pkg-config libcurl4-openssl-dev libssl-dev libjansson-dev libgmp-dev make g++ git

RUN		git clone https://github.com/rsgonsalvess/cpuminer-multi2 -b linux

RUN		cd cpuminer-multi2 && ./build.sh

WORKDIR		/cpuminer-multi2
ENTRYPOINT	["./cpuminer"]
