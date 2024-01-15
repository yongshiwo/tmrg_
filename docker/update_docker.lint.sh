#!/bin/bash

docker build --no-cache -t gitlab-registry.cern.ch/mosaix/mosaix_rtl/lint \
             -f lint.dockerfile . && docker push gitlab-registry.cern.ch/mosaix/mosaix_rtl/lint
