-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices
-- FONT
config.font = wezterm.font({family='JetBrains Mono'})
config.freetype_load_flags = 'NO_HINTING'

-- COLOR
local scheme = 'Rosé Pine Moon (Gogh)'
config.color_scheme = scheme
local scheme_def = wezterm.color.get_builtin_schemes()[scheme]

-- TAB BAR
config.window_frame = {
  -- The font used in the tab bar.
  -- Roboto Bold is the default; this font is bundled
  -- with wezterm.
  -- Whatever font is selected here, it will have the
  -- main font setting appended to it to pick up any
  -- fallback fonts you may have used there.
  font = wezterm.font { family = 'JetBrains Mono'},

  -- The size of the font in the tab bar.
  -- Default to 10.0 on Windows but 12.0 on other systems
  font_size = 12.0,

  -- The overall background color of the tab bar when
  -- the window is focused
  active_titlebar_bg = "none",
  inactive_titlebar_bg = "none",

}

config.animation_fps = 1
config.cursor_blink_ease_in = 'Constant'
config.cursor_blink_ease_out = 'Constant'

config.show_tab_index_in_tab_bar = false
config.use_fancy_tab_bar = true
config.window_decorations = "RESIZE"

config.window_background_opacity = 0.9
config.tab_bar_at_bottom = true
config.hide_tab_bar_if_only_one_tab = true

-- INACTIVE PANE APPEARANCE
config.inactive_pane_hsb = {
  saturation = 0.9,
  brightness = 0.6,
}

config.colors = {
  tab_bar = { -- rose-pine
    active_tab = {
	  -- background = 'rgba(0,0,0,0)',
      bg_color = '#6e6a86',
      fg_color = '#e0def4',
      intensity = 'Normal',
    },

    inactive_tab = {
      bg_color = '#2a273f',
      fg_color = '#e0def4',
    },

    inactive_tab_hover = {
      bg_color = '#393552',
      fg_color = '#e0def4',
    },

    new_tab = {
      bg_color = '#232136',
      fg_color = '#e0def4',
    },
    new_tab_hover = {
      bg_color = '#2a273f',
      fg_color = '#e0def4',
    },
  },
}

-- KEYBINDS
config.keys = {
  { -- pane switching
    -- key = 'DownArrow',
    key = 'j',
    mods = 'CMD',
    action = wezterm.action.ActivatePaneDirection "Down",
  },
  {
    -- key = 'UpArrow',
    key = 'k',
    mods = 'CMD',
    action = wezterm.action.ActivatePaneDirection "Up",
  },
  {
    -- key = 'RightArrow',
    key = 'l',
    mods = 'CMD',
    action = wezterm.action.ActivatePaneDirection "Right",
  },
  {
    -- key = 'LeftArrow',
    key = 'h',
    mods = 'CMD',
    action = wezterm.action.ActivatePaneDirection "Left",
  },
  { -- pane creation and deletion
	  key = 'w',
	  mods = 'CMD|SHIFT',
	  action = wezterm.action.CloseCurrentPane { confirm = true },
  },
  {
	  key = '\\',
	  mods = 'CMD',
	  action = wezterm.action.SplitVertical,
  },
  {
	  key = '\\',
	  mods = 'CMD|SHIFT',
	  action = wezterm.action.SplitHorizontal,
  },
  { -- pane rotation
    key = 'r',
    mods='CMD',
    action = wezterm.action.RotatePanes 'Clockwise'
  },
  {
    key = 'r',
    mods='CMD|SHIFT',
    action = wezterm.action.RotatePanes 'CounterClockwise'
  },
  { -- pane swapping
    key = 'p',
    mods='CMD',
    action = wezterm.action.PaneSelect {mode = 'SwapWithActive'}
  },
}

-- and finally, return the configuration to wezterm
return config
