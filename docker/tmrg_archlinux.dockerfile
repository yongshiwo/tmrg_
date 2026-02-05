FROM archlinux:latest

LABEL maintainer="Szymon Kulis <szymon.kulis@cern.ch>"

RUN pacman-key --init && \
    pacman-key --populate archlinux && \
    pacman -Sy --noconfirm archlinux-keyring && \
    pacman -Syu --noconfirm

RUN pacman -Syu --noconfirm
RUN pacman -S --noconfirm make git python python-pip python-virtualenv autoconf gcc gperf flex bison base-devel

RUN git clone https://github.com/steveicarus/iverilog.git
RUN cd iverilog &&\
    sh autoconf.sh &&\
    sh ./configure &&\
    make -j8 &&\
    make install

RUN pip install --no-cache-dir --break-system-packages python-gitlab

ADD verible/bin/verible-verilog-format /usr/sbin/verible-verilog-format
ADD verible/bin/verible-verilog-lint /usr/sbin/verible-verilog-lint
ADD verible/bin/verible-verilog-syntax /usr/sbin/verible-verilog-syntax
