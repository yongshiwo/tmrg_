FROM registry.cern.ch/docker.io/library/python:3.8-slim-buster

MAINTAINER Pedro Leitao <pedro.leitao@cern.ch>

RUN apt-get update -y
RUN DEBIAN_FRONTEND="noninteractive" apt-get --no-install-recommends install -y git subversion tcsh wget make
