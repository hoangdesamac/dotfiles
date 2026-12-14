return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      -- Ép nền StatusLine của Neovim thành trong suốt
      vim.api.nvim_set_hl(0, "StatusLine", { bg = "none" })
      vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "none" })

      local auto = require("lualine.themes.auto")
      local lime_green = "b9f27c"

      for _, mode in pairs(auto) do
        if type(mode) == "table" then
          for name, section in pairs(mode) do
            if type(section) == "table" then
              section.bg = "none"
              -- Đổi màu chữ của 2 đầu (mode NORMAL/INSERT và thời gian) từ đen sang xanh chuối
              if name == "a" or name == "z" then
                section.fg = lime_green
              end
            end
          end
        end
      end

      opts.options = opts.options or {}
      opts.options.theme = auto
    end,
  },
}
