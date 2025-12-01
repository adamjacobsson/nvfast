return {
  "kylechui/nvim-surround",
  version = "*",
  event = "VeryLazy",
  opts = {
    keymaps = {
      insert = false,
      insert_line = false,
      normal = "ys",
      normal_cur = "yss",
      normal_line = "yS",
      normal_cur_line = "ySS",
      visual = "S", -- select text in visual mode, press S, then the bracket/quote you want
      visual_line = "gS",
      delete = "ds",
      change = "cs",
    },
  },
}
