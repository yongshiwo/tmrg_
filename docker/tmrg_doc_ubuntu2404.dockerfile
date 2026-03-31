FROM ubuntu:24.04

LABEL maintainer="Szymon Kulis <szymon.kulis@cern.ch>"

RUN apt-get update -y
RUN DEBIAN_FRONTEND="noninteractive" apt-get -y install python3 python3-sphinx python3-pyparsing make texlive-latex-base texlive-latex-recommended texlive-fonts-recommended texlive-latex-extra git inkscape latexmk
