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
whatis("Short description: Retrieve ECMWF data for FLEXPART input")

help([[ 
  Retrieve ECMWF data for FLEXPART input

  flex_extract is a software package to support retrieving meteorological
  fields from the European Centre for Medium-Range Weather Forecasts' (ECMWF)
  Meteorological Archival and Retrieval System (MARS) as input for the
  FLEXTRA/FLEXPART Atmospheric Transport Modelling system.

  Homepage: https://flexpart.img.univie.ac.at/flexextract/
]])

conflict("XAPP_NAMEX")

prepend_path("PATH", module_root .. "/bin", ":")

setenv("FLEX_EXTRACT_HOME", module_root)
setenv("FLEX_EXTRACT_MODULE_HOME", module_root)
