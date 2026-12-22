module_name = "cmaq"
module_version = "20250825"
module_build = "1"
module_flavour = "intel-2026.1.1-intelmpi-2026.1.1"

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
whatis("Short description: Community Multiscale Air Quality Model")

help([[ 
  Community Multiscale Air Quality Model

  An active open-source development project of the U.S. EPA that consists of
  a suite of programs for conducting air quality model simulations.

  Homepage: https://www.epa.gov/cmaq/
]])

conflict("cmaq")

prepend_path("PATH", module_root .. "/bin", ":")
setenv("CMAQ", module_root)
setenv("CMAQ_REPO", module_root .. "/CMAQ_REPO")
setenv("CMAQ_HOME", module_root .. "/CMAQ_REPO")
setenv("IOAPI_ROOT", module_root .. "/ioapi")

setenv("CMAQ_HOME", module_root)
setenv("CMAQ_MODULE_HOME", module_root)
