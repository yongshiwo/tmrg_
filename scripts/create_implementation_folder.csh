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
#  2023/07/05 Pedro Leitao    : Created                                        #
#                                                                              #
# **************************************************************************** #

set CURRENT_FOLDER=`basename $PWD`
set DATETIME=`date +%Y%m%d_%H%M%S`
set GIT_BRANCH_CMD=`git symbolic-ref --short HEAD`
set SCRATCH_FOLDER=/cephfs/micscr02/scratch/${USER}/MOSAIX/${DATETIME}-${GIT_BRANCH_CMD}/${CURRENT_FOLDER}/implementation

if ( -d implementation ) then
  echo "'implementation'" folder already exists. Do nothing.
  exit 1
endif

mkdir -p ${SCRATCH_FOLDER}
ln -s ${SCRATCH_FOLDER} implementation
ln -s $PWD ${SCRATCH_FOLDER}/hookback_folder
