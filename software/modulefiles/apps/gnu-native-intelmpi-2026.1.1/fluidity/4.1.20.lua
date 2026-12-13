module_name = "fluidity"
module_version = "4.1.20"
module_build = "1"
module_flavour = "gnu-native-intelmpi-2026.1.1"

module_root = (
  os.getenv('CEMAC_SOFTWARE') ..
  "/apps/" ..
  module_name .. "/" ..
  module_version .. "/" ..
  module_build .. "/" ..
  module_flavour
)

whatis("Name: " .. module_name)
whatis("Version: " .. module_version)
whatis("Build: " .. module_build)
whatis("Short description: Computational Fluid Dynamics Code")

help([[ 
  Computational Fluid Dynamics Code

  Homepage: https://github.com/FluidityProject
]])

conflict("fluidity")

prepend_path("PATH", module_root .. "/bin", ":")

setenv("FLUIDITY_HOME", module_root)
setenv("FLUIDITY_MODULE_HOME", module_root)
