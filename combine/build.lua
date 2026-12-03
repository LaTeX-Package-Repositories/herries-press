--[=========================[--
   L3BUILD FILE FOR COMBINE
--]=========================]--

module  = "combine"
version = "0.7b (2026/10/12)"

textfiles = {"README"}

packtdszip = false

maxprintline = 10000
typesetruns = 4
typesetexe = "lualatex"



uploadconfig = {
  pkg          = "combine",
  version      = version,
  author       = "Peter R Wilson; LaTeX Project",
  license      = "lppl1.3c",
  summary      = "Bundle individual documents into a single document",
  ctanPath     = "/macros/latex/contrib/"..module,
  repository   = "https://github.com/LaTeX-Package-Repositories/herries-press",
  bugtracker   = "https://github.com/LaTeX-Package-Repositories/herries-press/issues",
  uploader     = "LaTeX Project",
  email        = "latex-team@latex-project.org",
  update       = true,
  description  = [[
The combine class lets you bundle individual documents into a single document,
such as when preparing a conference proceedings. The auxiliary combinet package
puts the titles and authors from `\\maketitle` commands into the main document's
Table of Contents. The package cooperates with the [abstract](https://www.ctan.org/pkg/abstract)
and [titling](https://www.ctan.org/pkg/titling) packages.
  ]]
}

if options["target"] == "upload" then
  uname=shell('git config --get user.name')
  uploadconfig.note="Uploaded by " .. uname
  local readme = file_contents("README")
  if readme:find(version,0,"plain") then
  local _,_,thisann = readme:find("(\nVersion.-)\nVersion")
  uploadconfig.announcement = "Update to the "  .. module .. " package:\n" .. thisann
  else
  print("no change entry")
  error()
  end

end
