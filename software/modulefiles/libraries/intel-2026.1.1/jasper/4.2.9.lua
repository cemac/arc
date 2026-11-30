module_name = "jasper"
module_version = "4.2.9"
module_build = "1"
module_flavour = "intel-2026.1.1"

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
whatis("Short description: JasPer Image Coding Toolkit")

help([[ 
  JasPer Image Coding Toolkit

  Homepage: https://www.ece.uvic.ca/~frodo/jasper/
]])

conflict("jasper")

prepend_path("PATH", module_root .. "/bin", ":")
prepend_path("CPATH", module_root .. "/include", ":")
prepend_path("LIBRARY_PATH", module_root .. "/lib", ":")
prepend_path("LD_LIBRARY_PATH", module_root .. "/lib", ":")
prepend_path("MANPATH", module_root .. "/share/man", ":")
prepend_path("PKG_CONFIG_PATH", module_root .. "/lib/pkgconfig", ":")
prepend_path("CMAKE_PREFIX_PATH", module_root .. "/", ":")

setenv("JASPER_HOME", module_root)
setenv("JASPER_MODULE_HOME", module_root)
