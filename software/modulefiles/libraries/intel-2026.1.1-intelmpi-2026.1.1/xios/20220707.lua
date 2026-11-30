module_name = "xios"
module_version = "20220707"
module_build = "1"
module_flavour = "intel-2026.1.1-intelmpi-2026.1.1"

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
whatis("Short description: Xml I/O Server library")

help([[ 
  The XIOS (Xml I/O Server) library is based on client-server principles
  where the server manages the outputs asynchronously from the client (the
  climate model) so that the bottleneck of writing data is alleviated.

  Homepage: https://lmdz-forge.lmd.jussieu.fr/mediawiki/Planets/index.php/The_XIOS_Library
]])

conflict("xios")

prepend_path("PATH", module_root .. "/bin", ":")
prepend_path("CPATH", module_root .. "/include", ":")
prepend_path("LIBRARY_PATH", module_root .. "/lib", ":")
prepend_path("CMAKE_PREFIX_PATH", module_root .. "/", ":")

setenv("XIOS_HOME", module_root)
setenv("XIOS_MODULE_HOME", module_root)
