FROM registry.cern.ch/docker.io/library/python:3.8-slim-buster

MAINTAINER Pedro Leitao <pedro.leitao@cern.ch>

RUN apt-get update -y
RUN DEBIAN_FRONTEND="noninteractive" apt-get --no-install-recommends install -y kinit krb5-user libkrb5-dev krb5-config gcc git subversion rsync ssh
RUN pip install --upgrade pip setuptools wheel
RUN pip install mkdocs==1.3.1 mkdocs-material==8.5.3 mkdocs-static-i18n=='0.47' mkdocs-kroki-plugin mkdocs-glightbox
