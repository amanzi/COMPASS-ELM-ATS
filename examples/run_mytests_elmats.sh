#!/usr/bin/env bash
# E3SM land developer test suites for locally testing ELM-ATS, including:
#   (1) 4 basic tests to make sure any change NOT to break essential ELM codes.
#   (2) 4 short tests of ELM-ATS: oakhorbor_column, oakhorbor_transect, tempest_transect,
#            and, coweeta. 

# the following bash or zsh envs MUST have infos on AMANZI-tpls, and ATS built already,
# according to standard ATS configurations and building procedure.
# the important ENVs (required): AMANZI_TPLS_DIR, ATS_DIR (or AMANZI_DIR). 
##source ~/.zshrc_elmats

# machine name in E3SM/cime_config/machines/config_machines.xml
export MACHINE=mymac

# g: generate test baselines; c: compare to baselines, after new code changes
export BASELINE=g  

cwd=$(pwd)

# source codes directories
export ELM_ATS_ROOT=${HOME}/mygithub/ATS_REPOS/COMPASS-ELM-ATS
export AMANZI_SRC_ROOT=${ELM_ATS_ROOT}/amanzi
export E3SM_SRC_ROOT=${ELM_ATS_ROOT}/E3SM
export DIN_LOC_ROOT=${ELM_ATS_ROOT}/inputdata
# A note here: if it's first time to git downloading 'inputdata', 
# it's a must to run 'unpack.sh' to untar a few tar.gz files (large sized) 
# and make a few soft links.

# tests cases, runs, and baselines root directory
export TESTS_ROOT=${HOME}/project_ww_elmats/cime_outputs/tests
mkdir -p ${TESTS_ROOT}/cases
#mkdir -p ${TESTS_ROOT}/runs # this seems NOt work with following ./creeate_test(?)
mkdir -p ${TESTS_ROOT}/baselines

cd ${E3SM_SRC_ROOT}/cime/scripts

if ./create_test e3sm_land_mytests2 \
  --test-root ${TESTS_ROOT}/cases \
  --baseline-root ${TESTS_ROOT}/baselines \
  -i ${DIN_LOC_ROOT} \
  -m ${MACHINE} --mpilib mpich --compiler gnu --clean -${BASELINE} --save-timing -o \
  -b mytests_elmats -t mytests_elmats --wait &
sleep 10
then
  wait
  echo 'successfully DONE!'

else

  echo "ERROR running mytest locally!"
  exit &?

fi

cd ${cwd}

