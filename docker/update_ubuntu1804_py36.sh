#!/bin/bash
docker build --no-cache -t gitlab-registry.cern.ch/tmrg/tmrg/tmrg_ubuntu1804_py36 -f tmrg_ubuntu1804_py36.dockerfile . && docker push gitlab-registry.cern.ch/tmrg/tmrg/tmrg_ubuntu1804_py36
