module_name = "XAPP_NAMEX"
module_version = "XAPP_VERSIONX"
module_build = "XBUILD_VERSIONX"
module_flavour = "XFLAVOURX"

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
whatis("Short description: FLEXible PARTicle dispersion model")

help([[ 
  FLEXible PARTicle dispersion model

  FLEXPART (“FLEXible PARTicle dispersion model”) is a Lagrangian transport
  and dispersion model suitable for the simulation of a large range of
  atmospheric transport processes. Apart from transport and turbulent
  diffusion, it is able to simulate dry and wet deposition, decay, linear
  chemistry; it can be used in forward or backward mode, with defined sources
  or in a domain-filling setting. It can be used from local to global scale.

  Homepage: https://www.flexpart.eu/
]])

conflict("XAPP_NAMEX")

prepend_path("PATH", module_root .. "/bin", ":")

setenv("FLEXPART_HOME", module_root)
setenv("FLEXPART_MODULE_HOME", module_root)
