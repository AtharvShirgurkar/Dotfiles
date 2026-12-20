return {
  {
    "saghen/blink.cmp",
    version = "v1.*",
    dependencies = {
      "rafamadriz/friendly-snippets",
    },
    opts = {
      -- 'enter' lets you accept with Enter and navigate with Up/Down or Ctrl+n/p
      keymap = { preset = "enter" },
      appearance = {
        nerd_font_variant = "mono",
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      signature = { enabled = true },
    },
  },
}
