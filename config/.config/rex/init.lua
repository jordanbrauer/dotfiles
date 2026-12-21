-- Rex config: port of kitty keybinds (config/.config/kitty/kitty.conf)
--
-- kitty tab        -> Rex window (client.tab.*)
-- kitty os-window  -> Rex window via `open_window`
-- kitty overlay    -> Rex floating layer via `open_float`
--
-- After editing: rex config reload

local SHELL = "/opt/homebrew/bin/fish"
local TERMINAL = "com.superlogical.terminal"
local OVERLAY_BOUNDS = { 0.08, 0.1, 0.84, 0.8 }

-- Working directory of the focused terminal (kitty `--cwd current`).
local function focused_pwd()
  local res = rex.block.call(TERMINAL, "pwd", {})
  if res == nil or res.pwd == nil then return nil end
  return (res.pwd:gsub("^file://[^/]+", ""))
end

local function block_layout(label, command, cwd, hold)
  local options = {}
  if command then options.command = command end
  if cwd then options.cwd = cwd end
  if hold then options.exit = { on_completion = false } end
  return rex.layout.block{
    flavor = TERMINAL .. ".shell",
    label = label,
    options = options,
  }
end

local function run_in_shell(args)
  return { SHELL, "-c", args.command }
end

-- cmd+t: new tab at ~ (kitty's default new-tab cwd; panes inherit cwd)
rex.action{
  name = "new_tab_home",
  title = "New Tab at Home",
  run = function(ctx)
    local w, err = rex.session.new_window{
      layout = block_layout(nil, nil, os.getenv("HOME")),
      focus = true,
    }
    if err ~= nil then error(err, 0) end
    return w
  end,
}
rex.bind("cmd+t", "new_tab_home")

-- cmd+enter: new pane beside the focused one, same directory
rex.action{
  name = "new_pane_here",
  title = "New Pane Here",
  run = function(ctx)
    local s, err = rex.session.new_split{
      direction = "vertical",
      side = "after",
      focus = true,
      anchor_id = ctx.block_id,
      layout = block_layout(nil, nil, focused_pwd()),
    }
    if err ~= nil then error(err, 0) end
    return s
  end,
}
rex.bind("cmd+enter", "new_pane_here")

-- kitty `launch --type os-window`: new Rex window (tab) with a label + command
rex.action{
  name = "open_window",
  title = "Open Window",
  args = { label = "string", command = "string", hold = "boolean?" },
  run = function(ctx, args)
    local w, err = rex.session.new_window{
      window_label = args.label,
      layout = block_layout(args.label, run_in_shell(args), nil, args.hold),
      focus = true,
    }
    if err ~= nil then error(err, 0) end
    return w
  end,
}

-- kitty `launch --type overlay`: floating layer centered on the focused block
rex.action{
  name = "open_float",
  title = "Open Overlay",
  args = { label = "string", command = "string", hold = "boolean?" },
  run = function(ctx, args)
    local layer, err = rex.session.new_layer{
      bounds = OVERLAY_BOUNDS,
      focus = true,
      layout = block_layout(args.label, run_in_shell(args), focused_pwd(), args.hold),
    }
    if err ~= nil then error(err, 0) end
    return layer
  end,
}

-- ── Tabs ────────────────────────────────────────────────────
for i = 1, 9 do
  rex.bind("cmd+" .. i, "client.tab.goto", { index = i })
end

-- ── New window (tab) ────────────────────────────────────────
rex.bind("cmd+shift+z", "open_window", { label = "zettelkasten", command = "yazi ~/.local/share/zk" })

-- ── Overlays (floating layers) ──────────────────────────────
rex.bind("cmd+.", "open_float", { label = "configuration", command = "cd ~/.dotfiles && hx ." })
rex.bind("cmd+shift+/", "open_float", { label = "system monitor", command = "btm" })
rex.bind("cmd+shift+f", "open_float", { label = "files", command = "yazi ." })
rex.bind("cmd+p", "open_float", { label = "pomedoro", command = "clear; pom" })
rex.bind("cmd+g", "open_float", { label = "git", command = "lazygit" })
rex.bind("cmd+d", "open_float", { label = "containers", command = "lazydocker" })
rex.bind("cmd+j", "open_float", { label = "journal", command = "jrnl" })
rex.bind("cmd+shift+g", "open_float", { label = "github", command = "gh dash" })
rex.bind("cmd+shift+p", "open_float", { label = "gh run", command = "gh pr checks --watch", hold = true })
rex.bind("cmd+shift+s", "open_float", { label = "snippets", command = "nap" })
rex.bind("cmd+shift+a", "open_float", { label = "opencode", command = "pi" })
rex.bind("cmd+shift+o", "open_float", { label = "edit", command = "code_open" })
rex.bind("cmd+shift+t", "open_float", {
  label = "todos",
  command = "tuxedo '/Users/jorb/Library/Mobile Documents/com~apple~CloudDocs/Journal/todo/todo.txt'",
})
rex.bind("cmd+shift+c", "open_float", { label = "tv channels", command = "tv channels" })
