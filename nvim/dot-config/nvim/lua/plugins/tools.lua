return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  dependencies = { "williamboman/mason.nvim" },
  opts = {
    ensure_installed = {
      "lua_ls",
      "basedpyright",
      "gopls",
      "stylua",
      "ruff",
      "goimports",
    },
    run_on_start = true,
  },
}
