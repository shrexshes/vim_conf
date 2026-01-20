-- Custom plugins configuration
return {
  -- Add gen.nvim for AI capabilities
  {
    "David-Kunz/gen.nvim",
    opts = {
      model = "mistral:7b",
      host = "localhost",
      port = "11434",
      display_mode = "float",
      show_prompt = true,
      show_model = true,
      no_auto_close = false,
      init = nil,
      command = function(options)
        local body = { model = options.model, stream = true }
        return "curl.exe --silent --no-buffer -X POST http://"
          .. options.host
          .. ":"
          .. options.port
          .. "/api/chat -d $body"
      end,
      result_filetype = "markdown",
    },
  },

  -- Disable mini.icons (LazyVim default) and use nvim-web-devicons (Classic Material style)

  { "echasnovski/mini.icons", enabled = false, opts = { style = "glyph" } },
  {
    "nvim-tree/nvim-web-devicons",
    enabled = true,
    opts = {
      color_icons = true,
      default = true,
    },
  },

  {
    "karb94/neoscroll.nvim",
    config = function()
      require("neoscroll").setup({
        mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "<C-y>", "<C-e>", "zt", "zz", "zb" },
        hide_cursor = true, -- Hide cursor while scrolling
        stop_eof = true, -- Stop at <EOF> when scrolling downwards
        respect_scrolloff = false, -- Stop scrolling when the cursor reaches the scrolloff margin of the file
        cursor_scroll_step = 4, -- The distance to scroll of the cursor
        easing_function = "quadratic", -- Default easing function (others: cubic, quartic, quintic, circular, sine)
      })
    end,
  },

  {
    "sphamba/smear-cursor.nvim",

    opts = {
      -- Smear cursor when switching buffers or windows.
      smear_between_buffers = true,

      -- Smear cursor when moving within line or to neighbor lines.
      -- Use `min_horizontal_distance_smear` and `min_vertical_distance_smear` for finer control
      smear_between_neighbor_lines = true,

      -- Draw the smear in buffer space instead of screen space when scrolling
      scroll_buffer_space = true,

      -- Set to `true` if your font supports legacy computing symbols (block unicode symbols).
      -- Smears and particles will look a lot less blocky.
      legacy_computing_symbols_support = false,

      -- Smear cursor in insert mode.
      -- See also `vertical_bar_cursor_insert_mode` and `distance_stop_animating_vertical_bar`.
      smear_insert_mode = true,
    },
  },

  -- Ensure Neo-tree uses the icons
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      default_component_configs = {
        icon = {
          folder_closed = "",
          folder_open = "",
          folder_empty = "󰜌",
        },
      },
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      -- LazyVim puts the clock in the 'lualine_z' section
      opts.sections.lualine_z = {
        function()
          -- %I: Hour (12-hour clock), %M: Minute, %p: AM/PM
          return " " .. os.date("%I:%M %p")
        end,
      }
    end,
  },

  -- Example: Set colorscheme to tokyonight (default) or others
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight",
    },
  },
}
