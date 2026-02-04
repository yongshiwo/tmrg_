FROM ubuntu:24.04

LABEL maintainer="Szymon Kulis <szymon.kulis@cern.ch>"

RUN apt-get update -y
RUN DEBIAN_FRONTEND="noninteractive" apt-get -y install make git python3 python3-pip python3-venv autoconf g++ gperf flex bison build-essential

RUN DEBIAN_FRONTEND="noninteractive" git clone https://github.com/steveicarus/iverilog.git
RUN DEBIAN_FRONTEND="noninteractive" cd iverilog &&\
                                      sh autoconf.sh &&\
                                      sh ./configure &&\
                                      make -j8 &&\
                                      make install

RUN DEBIAN_FRONTEND="noninteractive" cd /usr/local/bin &&\
                                      ln -s /usr/bin/python3 python

RUN DEBIAN_FRONTEND="noninteractive" mkdir -p /root/.config/pip && \
                                      echo "[global]" > /root/.config/pip/pip.conf && \
                                      echo "break-system-packages = true" >> /root/.config/pip/pip.conf

RUN DEBIAN_FRONTEND="noninteractive" pip3 --no-cache-dir install python-gitlab

ADD verible/bin/verible-verilog-format /usr/sbin/verible-verilog-format
ADD verible/bin/verible-verilog-lint /usr/sbin/verible-verilog-lint
ADD verible/bin/verible-verilog-syntax /usr/sbin/verible-verilog-syntax
