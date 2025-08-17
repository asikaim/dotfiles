return {
  "declancm/cinnamon.nvim",
  event = "WinScrolled",
  keys = {
    -- Vertical scrolling with arrows
    { "<Up>", function() require("cinnamon").scroll("k") end, mode = "n", silent = true },
    { "<Down>", function() require("cinnamon").scroll("j") end, mode = "n", silent = true },
    -- Horizontal scrolling with arrows
    { "<Left>", function() require("cinnamon").scroll("zh") end, mode = "n", silent = true },
    { "<Right>", function() require("cinnamon").scroll("zl") end, mode = "n", silent = true },
    -- Mouse wheel scrolling using Ctrl-E and Ctrl-Y with fixed count
    { "<ScrollWheelUp>", function()
      require("cinnamon").scroll("<C-Y><C-Y><C-Y>")
    end, mode = { "n", "i", "x" }, silent = true },
    { "<ScrollWheelDown>", function()
      require("cinnamon").scroll("<C-E><C-E><C-E>")
    end, mode = { "n", "i", "x" }, silent = true },
  },
  opts = {
    -- Enable all provided keymaps
    keymaps = {
      basic = true,
      extra = true,
    },
    -- Scroll options
    options = {
      -- The scrolling mode
      -- `cursor`: animate cursor and window scrolling for any movement
      -- `window`: animate window scrolling ONLY when the cursor moves out of view
      mode = "cursor",
      -- Enable all provided keymaps
      keymaps = {
        basic = true,
        extra = true,
      },
      -- Delay between each movement step (in ms)
      delay = 5,
      max_delta = {
        -- Maximum distance for line movements before scroll
        -- animation is skipped. Set to `false` to disable
        line = false,
        -- Maximum distance for column movements before scroll
        -- animation is skipped. Set to `false` to disable
        column = false,
        -- Maximum duration for a movement (in ms). Automatically scales the
        -- delay and step size
        time = 1000,
      },
      step_size = {
        -- Number of cursor/window lines moved per step
        vertical = 1,
        -- Number of cursor/window columns moved per step
        horizontal = 2,
      },
    },
  },
}
