#!/bin/bash
docker build --no-cache -t gitlab-registry.cern.ch/tmrg/tmrg/tmrg_archlinux_py314 -f tmrg_archlinux_py314.dockerfile . && docker push gitlab-registry.cern.ch/tmrg/tmrg/tmrg_archlinux_py314
