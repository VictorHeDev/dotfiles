return {
  "saghen/blink.cmp",
  version = "*",
  opts = {
    keymap = { preset = "super-tab" },
    appearance = { nerd_font_variant = "mono" },
    sources = { default = { "lsp", "path", "snippets", "buffer" } },
    fuzzy = { implementation = "lua" },
    completion = { documentation = { auto_show = true } },
  },
}
