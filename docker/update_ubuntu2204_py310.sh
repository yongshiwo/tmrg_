#!/bin/bash
docker build --no-cache -t gitlab-registry.cern.ch/tmrg/tmrg/tmrg_ubuntu2204_py310 -f tmrg_ubuntu2204_py310.dockerfile . && docker push gitlab-registry.cern.ch/tmrg/tmrg/tmrg_ubuntu2204_py310
