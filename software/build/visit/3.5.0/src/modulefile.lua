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
whatis("Short description: Visualization, animation and analysis tool")

help([[ 
  VisIt is an open source interactive parallel visualization and graphical
  analysis tool for viewing scientific data. It can be used to visualize
  scalar and vector fields defined on 2D and 3D structured and unstructured
  meshes. VisIt was designed to handle very large data set sizes in the
  terascale range and yet can also handle small data sets in the kilobyte
  range.

  Homepage : https://visit-dav.github.io/visit-website/
]])

conflict("XAPP_NAMEX")

prepend_path("PATH", module_root .. "/bin", ":")

setenv("VISIT_HOME", module_root)
setenv("VISIT_MODULE_HOME", module_root)
