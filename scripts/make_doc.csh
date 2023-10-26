#!/bin/tcsh

# **************************************************************************** #
#  MOSAIX                                                                      #
#  Copyright (C) 2023 MOSAIX design team, CERN                                 #
#                                                                              #
#  This IP block is free for HEP experiments and other scientific research     #
#  purposes. Commercial exploitation of a chip containing the IP is not        #
#  permitted.  You can not redistribute the IP without written permission      #
#  from the authors. Any modifications of the IP have to be communicated back  #
#  to the authors. The use of the IP should be acknowledged in publications,   #
#  public presentations, user manual, and other documents.                     #
#                                                                              #
#  This IP is distributed in the hope that it will be useful, but WITHOUT ANY  #
#  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS   #
#  FOR A PARTICULAR PURPOSE.                                                   #
#                                                                              #
#                                                                              #
#  History:                                                                    #
#  2023/10/26 Pedro Leitao    : Created                                        #
#                                                                              #
# **************************************************************************** #

# Check that we are calling this script from the right place
if ($PWD != $MOSAIX_GIT_ROOT) then
  echo "[ERROR] Please run this script from git root ('$MOSAIX_GIT_ROOT')"
  exit 1
endif

# install if necessary
venv/bin/pip install mkdocs mkdocs-material mkdocs-static-i18n

set BRANCH_NAME=`git symbolic-ref --short HEAD`
rm -rf build_doc
mkdir -p build_doc/${BRANCH_NAME}
cp mkdocs.yml mkdocs.yml.bk
sed -i 's/repo_url: https:\/\/gitlab.cern.ch\/mosaix\/mosaix_rtl/repo_url: https:\/\/gitlab.cern.ch\/mosaix\/mosaix_rtl\/${BRANCH_NAME}/g' mkdocs.yml
rm mkdocs.yml
mv mkdocs.yml.bk mkdocs.yml
venv/bin/mkdocs build -d build_doc/${BRANCH_NAME}
firefox  build_doc/${BRANCH_NAME}/index.html &
