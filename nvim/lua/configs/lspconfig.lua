require("nvchad.configs.lspconfig").defaults()

local jdtls_home = "C:/Users/Asphy/jdtls"

vim.lsp.config("jdtls", {
  cmd = {
    "java",
    "-Declipse.application=org.eclipse.jdt.ls.core.id1",
    "-Dosgi.bundles.defaultStartLevel=4",
    "-Declipse.product=org.eclipse.jdt.ls.core.product",
    "-Xmx1g",
    "--add-modules=ALL-SYSTEM",
    "--add-opens", "java.base/java.util=ALL-UNNAMED",
    "--add-opens", "java.base/java.lang=ALL-UNNAMED",
    "-jar", jdtls_home .. "/plugins/org.eclipse.equinox.launcher_1.8.0.v20260804-1928.jar",
    "-configuration", jdtls_home .. "/config_win",
    "-data", vim.fn.stdpath("cache") .. "/jdtls-workspace",
  },
})

vim.lsp.enable({ "jdtls", "html", "cssls" })
