#!/bin/bash

docker build --no-cache -t gitlab-registry.cern.ch/mosaix/mosaix_rtl/build_doc \
             -f build_doc.dockerfile . && docker push gitlab-registry.cern.ch/mosaix/mosaix_rtl/build_doc
