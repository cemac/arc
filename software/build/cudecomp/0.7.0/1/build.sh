#!/bin/bash

#- cudecomp 0.7.0
#  updated : 2026-10-07

# directory containing this script:
BASE_DIR=$(readlink -f $(dirname ${0}))
# source directory:
SRC_DIR=$(readlink -f ${BASE_DIR}/../src)
# libraries directory:
APPS_DIR="${CEMAC_SOFTWARE}/libraries"
# app information:
APP_NAME='cudecomp'
APP_VERSION='0.7.0'
# build version:
BUILD_VERSION='1'
# top level build dir:
TOP_BUILD_DIR=${BASE_DIR}
# compilers for which we should build:
COMPILER_VERS='nvhpc:23.11 nvhpc:26.9'
# mpi libraries for which we should build:
MPI_VERS='openmpi:4.1.8 openmpi:5.0.11'
# module files directory:
MODULEFILES_DIR="${CEMAC_SOFTWARE}/modulefiles/libraries"

# get_file function:
function get_file() {
  URL=${1}
  OUTFILE=${2}
  if [ -z ${OUTFILE} ] ; then
    OUTFILE=$(echo "${URL}" | awk -F '/' '{print $NF}')
  fi
  if [ ! -e ${SRC_DIR}/${OUTFILE} ] ; then
    echo "downloading file : ${URL}"
    wget --no-cache -N -q -O ${SRC_DIR}/${OUTFILE} "${URL}"
  fi
}

# make src directory:
mkdir -p ${SRC_DIR}

# get sources:
get_file "https://github.com/NVIDIA/cuDecomp/archive/refs/tags/v${APP_VERSION}.tar.gz" cuDecomp-${APP_VERSION}.tar.gz

# set up build environment:
CFLAGS='-O2 -fPIC'
CXXFLAGS='-O2 -fPIC'
CPPFLAGS='-O2 -fPIC'
FFLAGS='-O2 -fPIC'
FCFLAGS='-O2 -fPIC'
export CFLAGS CXXFLAGS CPPFLAGS FFLAGS FCFLAGS

# loop through compilers:
for COMPILER_VER in ${COMPILER_VERS}
do
  for MPI_VER in ${MPI_VERS}
  do
    # get variables:
    CMP=${COMPILER_VER%:*}
    CMP_VER=${COMPILER_VER#*:}
    MP=${MPI_VER%:*}
    MP_VER=${MPI_VER#*:}
    # 'flavour':
    FLAVOUR="${CMP}-${CMP_VER}-${MP}-${MP_VER}"
    # build dir:
    BUILD_DIR="${TOP_BUILD_DIR}/${FLAVOUR}"
    # installation directory:
    INSTALL_DIR="${APPS_DIR}/${APP_NAME}/${APP_VERSION}/${BUILD_VERSION}/${FLAVOUR}"
    # set up modules:
    module purge
    module load ${CMP}/${CMP_VER} ${MP}/${MP_VER} autoconf automake cmake
    if [ "$?" != "0" ] ; then
      continue
    fi
    # make build and install directories:
    mkdir -p ${BUILD_DIR} ${INSTALL_DIR}
    # build cudecomp:
    if [ ! -e ${INSTALL_DIR}/lib/libcudecomp.so ] ; then
      echo "building ${APP_NAME} with ${COMPILER_VER} and ${MPI_VER}"
      # set up build dir:
      cd ${BUILD_DIR} && \
      rm -fr ./cuDecomp-${APP_VERSION} ./build.${APP_NAME}-${APP_VERSION}
      # extract source:
      tar xzf ${SRC_DIR}/cuDecomp-${APP_VERSION}.tar.gz
      mkdir build.${APP_NAME}-${APP_VERSION} && \
      cd build.${APP_NAME}-${APP_VERSION}
      # build and install:
      cmake \
        ../cuDecomp-${APP_VERSION} \
        -DCMAKE_BUILD_TYPE=Release \
        -DCUDECOMP_BUILD_EXTRAS=ON \
        -DCUDECOMP_ENABLE_NVSHMEM=ON \
        -DCMAKE_INSTALL_PREFIX=${INSTALL_DIR} && \
      make -j16 && \
      make -j16 install
    fi
    # module file for this application:
    MODULEFILE=${MODULEFILES_DIR}/${FLAVOUR}/${APP_NAME}/${APP_VERSION}.lua
    # modulefile:
    if [ ! -e ${MODULEFILE} ] ; then
      echo "installing modulefile for ${COMPILER_VER} and ${MPI_VER}"
      mkdir -p ${MODULEFILES_DIR}/${FLAVOUR}/${APP_NAME}
      \cp ${SRC_DIR}/modulefile.lua \
        ${MODULEFILE}
      sed -i "s|XAPP_NAMEX|${APP_NAME}|g" ${MODULEFILE}
      sed -i "s|XAPP_VERSIONX|${APP_VERSION}|g" ${MODULEFILE}
      sed -i "s|XBUILD_VERSIONX|${BUILD_VERSION}|g" ${MODULEFILE}
      sed -i "s|XFLAVOURX|${FLAVOUR}|g" ${MODULEFILE}
      sed -i "s|XPREREQX|${CMP}/${CMP_VER} ${MP}/${MP_VER}|g" ${MODULEFILE}
    fi
  done
done

# complete:
echo " *** build complete. build dir : ${TOP_BUILD_DIR} ***"
