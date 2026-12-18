#/bin/bash

#- nvhpc 26.9
#  updated : 2026-12-16

# directory containing this script:
BASE_DIR=$(readlink -f $(dirname ${0}))
# source directory:
SRC_DIR=$(readlink -f ${BASE_DIR}/../src)
# compilers directory:
APPS_DIR="${CEMAC_SOFTWARE}/compilers"
# app information:
APP_NAME='nvhpc'
APP_VERSION='26.9'
CUDA_NVHPC_VERSION='26.5'
CUDA_VERSION='13.2'
# build version:
BUILD_VERSION='1'
# build dir:
BUILD_DIR=${BASE_DIR}
# 'flavour':
FLAVOUR='default'
# installation directory:
INSTALL_DIR="${APPS_DIR}/${APP_NAME}/${APP_VERSION}/${BUILD_VERSION}/${FLAVOUR}"
# module files directory:
MODULEFILES_DIR="${CEMAC_SOFTWARE}/modulefiles/compilers"
# module file for this application:
MODULEFILE=${MODULEFILES_DIR}/${APP_NAME}/${APP_VERSION}.lua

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

# make build, src and install directories:
mkdir -p ${BUILD_DIR} ${SRC_DIR} ${INSTALL_DIR}

# get sources:
get_file "https://developer.download.nvidia.com/hpc-sdk/${APP_VERSION}/${APP_NAME}_2026_269_Linux_x86_64_cuda_13.3.tar.gz"
get_file "https://developer.download.nvidia.com/hpc-sdk/${CUDA_NVHPC_VERSION}/${APP_NAME}_2026_265_Linux_x86_64_cuda_${CUDA_VERSION}.tar.gz"

# set up build environment:
module purge

# build!:

# nvhpc:

if [ ! -e ${INSTALL_DIR}/compilers/bin/nvfortran ] ; then
  echo "building ${APP_NAME}"
  # set up build dir:
  cd ${BUILD_DIR} && \
  rm -fr ./${APP_NAME}_2026_269_Linux_x86_64_cuda_13.3 && \
  rm -fr ./${APP_NAME}_2026_265_Linux_x86_64_cuda_${CUDA_VERSION}
  # extract version contianing required cudas:
  tar xzf ${SRC_DIR}/${APP_NAME}_2026_265_Linux_x86_64_cuda_${CUDA_VERSION}.tar.gz
  cd  ${APP_NAME}_2026_265_Linux_x86_64_cuda_${CUDA_VERSION}/install_components
  NVHPC_SILENT=true \
  NVHPC_INSTALL_DIR=${INSTALL_DIR}/INSTALL \
  ./install
  # extract and run installer:
  cd ${BUILD_DIR}
  tar xzf ${SRC_DIR}/${APP_NAME}_2026_269_Linux_x86_64_cuda_13.3.tar.gz
  cd ${APP_NAME}_2026_269_Linux_x86_64_cuda_13.3/install_components
  NVHPC_SILENT=true \
  NVHPC_INSTALL_DIR=${INSTALL_DIR}/INSTALL \
  ./install
  # remove REDIST files:
  \rm -fr ${INSTALL_DIR}/INSTALL/Linux_x86_64/${APP_VERSION}/REDIST
  # add alternative cuda version files:
  for i in comm_libs cuda math_libs profilers
  do
    rsync -aS ${INSTALL_DIR}/INSTALL/Linux_x86_64/${CUDA_NVHPC_VERSION}/${i}/${CUDA_VERSION} \
      ${INSTALL_DIR}/INSTALL/Linux_x86_64/${APP_VERSION}/${i}/
  done
  # create symlink for compat dir:
  ln -s ${CUDA_VERSION}/compat \
    ${INSTALL_DIR}/INSTALL/Linux_x86_64/${APP_VERSION}/cuda/
  # move files in to place:
  \mv ${INSTALL_DIR}/INSTALL/Linux_x86_64/${APP_VERSION}/* \
    ${INSTALL_DIR}/
  \rm -fr ${INSTALL_DIR}/INSTALL
  # add siterc:
  cat > ${INSTALL_DIR}/compilers/bin/siterc <<EOF
# Add the contents of CPATH to the include file path.

# get the value of the environment variable CPATH
variable CPATH is environment(CPATH);

# split this value at colons, each is prefixed with "-idir" later
variable cpath is
default(\$if(\$CPATH,\$replace(\$CPATH,":", )));

# add the -idir arguments to the link line
append SITEINC=\$cpath;
EOF
fi

# modulefile:

if [ ! -e ${MODULEFILE} ] ; then
  echo "installing modulefile"
  mkdir -p ${MODULEFILES_DIR}/${APP_NAME}
  \cp ${SRC_DIR}/modulefile.lua \
    ${MODULEFILE}
  sed -i "s|XAPP_NAMEX|${APP_NAME}|g" ${MODULEFILE}
  sed -i "s|XAPP_VERSIONX|${APP_VERSION}|g" ${MODULEFILE}
  sed -i "s|XBUILD_VERSIONX|${BUILD_VERSION}|g" ${MODULEFILE}
  sed -i "s|XFLAVOURX|${FLAVOUR}|g" ${MODULEFILE}
fi

# complete:
echo " *** build complete. build dir : ${BUILD_DIR} ***"
