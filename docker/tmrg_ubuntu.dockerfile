ARG UBUNTU_VERSION=22.04
FROM ubuntu:${UBUNTU_VERSION}

LABEL maintainer="Szymon Kulis <szymon.kulis@cern.ch>"

RUN apt-get update -y
RUN DEBIAN_FRONTEND="noninteractive" apt-get -y install \
    make git python3 python3-pip python3-venv \
    autoconf g++ gperf flex bison build-essential

RUN git clone https://github.com/steveicarus/iverilog.git && \
    cd iverilog && \
    sh autoconf.sh && \
    sh ./configure && \
    make -j8 && \
    make install

# Ubuntu 24.04+ requires --break-system-packages (PEP 668), but the flag is
# unknown to the older pip shipped with Ubuntu 18.04/20.04. Try with the flag
# first and fall back to plain install for older versions.
RUN pip3 --no-cache-dir install --break-system-packages python-gitlab 2>/dev/null || \
    pip3 --no-cache-dir install python-gitlab

ADD verible/bin/verible-verilog-format /usr/sbin/verible-verilog-format
ADD verible/bin/verible-verilog-lint /usr/sbin/verible-verilog-lint
ADD verible/bin/verible-verilog-syntax /usr/sbin/verible-verilog-syntax
