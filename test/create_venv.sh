#!/bin/bash
python3 -m venv venv
. venv/bin/activate
pip install --upgrade pip
pip install pytest pytest-cov pylint
pip install -e .  # install tmake

mkdir utils && cd utils
git clone https://gitlab.cern.ch/tmrg/tmrg.git
pip install -e tmrg
cd ..
