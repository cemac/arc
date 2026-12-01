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
whatis("Short description: Data analysis and visualisation")

help([[ 
  Matlab is a language designed for the rapid analysis
  and display of data. It can run commands interactively
  or be used to build more complicated programs.

  Homepage : https://uk.mathworks.com/products/matlab.html
]])

conflict("XAPP_NAMEX")

prepend_path("PATH", module_root .. "/bin", ":")

setenv("MATLAB_HOME", module_root)
setenv("MATLAB_MODULE_HOME", module_root)
