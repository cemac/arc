module_name = "gamma"
module_version = "20251203"
module_build = "1"
module_flavour = "default"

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
whatis("Short description: SAR and Interferometry Software")

help([[ 
  The GAMMA SAR and Interferometry Software is a collection
  of programs that allows processing of SAR, interferometric
  SAR (InSAR) and differential interferometric SAR (DInSAR)
  data for airborne and spaceborne SAR systems.

  Homepage : http://www.gamma-rs.ch/
]])

conflict("gamma")

prepend_path("PATH", module_root .. "/bin", ":")

setenv("GAMMA_HOME", module_root)
setenv("GAMMA_MODULE_HOME", module_root)
