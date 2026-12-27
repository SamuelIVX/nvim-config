-- Mason's rolling snapshot timestamp cannot resolve a pinned milestone.
local version = require("conf.tools").jdtls
local archive = "https://download.eclipse.org/jdtls/milestones/"
  .. version
  .. "/jdt-language-server-"
  .. version
  .. "-202609031315.tar.gz"
local files = {
  ["jdtls.tar.gz"] = archive,
  ["lombok.jar"] = "https://projectlombok.org/downloads/lombok.jar",
}
return {
  name = "jdtls",
  description = "Eclipse Java language server",
  homepage = "https://github.com/eclipse-jdtls/eclipse.jdt.ls",
  licenses = { "EPL-2.0" },
  languages = { "Java" },
  categories = { "LSP" },
  neovim = { lspconfig = "jdtls" },
  source = {
    id = "pkg:generic/eclipse/eclipse.jdt.ls@" .. version,
    download = {
      { target = { "darwin_x64", "darwin_arm64" }, files = files, config = "config_mac/" },
      { target = "linux", files = files, config = "config_linux/" },
    },
  },
  bin = { jdtls = "python:bin/jdtls" },
  share = {
    ["jdtls/lombok.jar"] = "lombok.jar",
    ["jdtls/plugins/"] = "plugins/",
    ["jdtls/plugins/org.eclipse.equinox.launcher.jar"] = "plugins/org.eclipse.equinox.launcher_1.8.0.v20260804-1928.jar",
    ["jdtls/config/"] = "{{source.download.config}}",
  },
}
