#!/bin/bash
docker build --no-cache -t gitlab-registry.cern.ch/tmrg/tmrg/tmrg_ubuntu2004_py38 -f tmrg_ubuntu2004_py38.dockerfile . && docker push gitlab-registry.cern.ch/tmrg/tmrg/tmrg_ubuntu2004_py38
