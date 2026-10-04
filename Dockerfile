FROM debian:12.15
WORKDIR /work/
ENV RPI_STG="/work/Linux-Kernel-Development/rpi_work"
RUN apt -y update && apt -y upgrade
RUN apt -y install build-essential kmod flex less vim bison 
RUN apt -y install sudo libncurses-dev libelf-dev bc libssl-dev
RUN apt -y install gcc-aarch64-linux-gnu binutils-aarch64-linux-gnu
RUN apt -y install rsync
RUN useradd devel
RUN usermod -aG sudo devel
USER devel

CMD ["tail", "-f", "/dev/null"]
