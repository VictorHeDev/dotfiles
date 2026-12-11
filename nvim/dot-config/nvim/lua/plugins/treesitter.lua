-- main branch (default) needs Neovim 0.12+ and does not enable highlight/indent on its own.
local parsers = {
  "bash",
  "dockerfile",
  "go",
  "gomod",
  "gowork",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "python",
  "toml",
  "vim",
  "vimdoc",
  "yaml",
}

return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install(parsers)

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("treesitter", { clear = true }),
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not (lang and vim.list_contains(require("nvim-treesitter").get_installed("parsers"), lang)) then
          return
        end
        vim.treesitter.start(args.buf)
        if vim.treesitter.query.get(lang, "indents") then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
