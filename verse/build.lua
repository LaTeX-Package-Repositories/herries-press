
--[=========================[--
   L3BUILD FILE FOR VERSE
--]=========================]--

module  = "verse"
version = "2.6 (2026-12-08)"

gittag  = module.."-v"..version

uploadconfig = {
  pkg         = "verse",
  version     = version,
  author      = "Peter R Wilson; Will Robertson; LaTeX Project",
  license     = "lppl1.3c",
  summary     = "Aids for typesetting simple verse",
  ctanPath    = "/macros/latex/contrib/"..module,
  repository  = "https://github.com/latex-package-repositories/herries-press/",
  bugtracker  = "https://github.com/latex-package-repositories/herries-press/issues",
  uploader     = "LaTeX Project",
  email        = "latex-team@latex-project.org",
  description = [[
The package documentation discusses approaches to the problem; the package is
strong on layout, from simple alternate-line indentation to the Mouse's tale from
Alice in Wonderland.
  ]],
}

--[=================[--
     MORE SETTINGS
--]=================]--

typesetruns = 4
typesetexe = "lualatex"

checkruns = 3
recordstatus = true
textfiles    = {"README"}
tagfiles     = {"*.dtx"}

if options["target"] == "upload" then
  uname=shell('git config --get user.name')
  uploadconfig.note="Uploaded by " .. uname
  local readme = file_contents("README")
  if readme:find(version,0,"plain") then
  local _,_,thisann = readme:find("(\nChanges.-)\nChanges")
  uploadconfig.announcement = "Update to the "  .. module .. " package:\n" .. thisann
  else
  print("no change entry")
  error()
  end
end
