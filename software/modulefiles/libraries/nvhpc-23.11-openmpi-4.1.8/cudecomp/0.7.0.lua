module_name = "cudecomp"
module_version = "0.7.0"
module_build = "1"
module_flavour = "nvhpc-23.11-openmpi-4.1.8"

module_root = (
  os.getenv('CEMAC_SOFTWARE') ..
  "/libraries/" ..
  module_name .. "/" ..
  module_version .. "/" ..
  module_build .. "/" ..
  module_flavour
)

whatis("Name: " .. module_name)
whatis("Version: " .. module_version)
whatis("Build: " .. module_build)
whatis("Short description:  Adaptive Pencil Decomposition Library for NVIDIA GPUs")

help([[ 
  Adaptive Pencil Decomposition Library for NVIDIA GPUs

  Homepage: https://github.com/NVIDIA/cuDecomp/
]])

conflict("cudecomp")

prepend_path("CPATH", module_root .. "/include", ":")
prepend_path("LIBRARY_PATH", module_root .. "/lib", ":")
prepend_path("LD_LIBRARY_PATH", module_root .. "/lib", ":")
prepend_path("PKG_CONFIG_PATH", module_root .. "/lib/pkgconfig", ":")
prepend_path("CMAKE_PREFIX_PATH", module_root .. "/", ":")

setenv("CUDECOMP_HOME", module_root)
setenv("CUDECOMP_MODULE_HOME", module_root)
