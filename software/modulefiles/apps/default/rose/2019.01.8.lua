module_name = "rose"
module_version = "2019.01.8"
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
whatis("Short description: Rose application configuration toolkit")

help([[ 
  Rose application configuration toolkit

  Includes cylc and some tools to assists with MOSRS.

  Documentation : https://metomi.github.io/rose/
]])

conflict("rose")

prepend_path("PATH", module_root .. "/bin", ":")

setenv("ROSE_HOME", module_root)
setenv("ROSE_MODULE_HOME", module_root)
