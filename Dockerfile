FROM debian:12.15
WORKDIR /work/

RUN apt -y update && apt -y upgrade
RUN apt -y install build-essential kmod flex less vim bison sudo

RUN useradd devel
RUN usermod -aG sudo devel
USER devel

CMD ["tail", "-f", "/dev/null"]
