-- Layout rule: every Rex chord holds cmd, and one more modifier picks the
-- level. cmd is the pane, shift+cmd the tab, ctrl+cmd the session. The key is
-- the verb: [ and ] go to the previous and the next, w closes.
--
-- Combinations left to other programs on the Mac: cmd+alt (Magnet),
-- ctrl+alt+cmd+arrows (Magnet, move to the other display), and ctrl+arrows
-- with or without shift (Mission Control).
--
-- Shortcuts recorded in the app (Change Shortcut...) win over this file, so
-- keep them here instead.

-- Pane. Splitting stays on the client's defaults, shift+cmd+arrows, and
-- closing on cmd+w. Moving between panes is shift+arrows, as it was in tmux.
rex.bind("shift+left", "pane.focus", { direction = "left" })
rex.bind("shift+right", "pane.focus", { direction = "right" })
rex.bind("shift+up", "pane.focus", { direction = "up" })
rex.bind("shift+down", "pane.focus", { direction = "down" })
rex.bind("cmd+enter", "pane.zoom")
-- shift+arrows already moves between panes, so [ and ] at this level walk the
-- focus history instead, across tabs and sessions.
rex.bind("cmd+[", "client.navigate.back")
rex.bind("cmd+]", "client.navigate.forward")

-- Tab. The client's defaults cover the rest: shift+cmd+[ and ] for previous
-- and next, cmd+t for new, cmd+1..9 to go to one, ctrl+shift+up and down to
-- reorder.
rex.bind("shift+cmd+w", "client.tab.close")

-- Session. The client's defaults cover new (cmd+n) and switch (cmd+k).
rex.bind("ctrl+cmd+[", "session.previous")
rex.bind("ctrl+cmd+]", "session.next")
rex.bind("ctrl+cmd+w", "session.close")
rex.bind("ctrl+cmd+n", "session.new.on_host")

-- tmux (~/.tmux.conf). The prefix ctrl+p starts every sequence, so ctrl+p
-- twice sends a literal ctrl+p to the program in the pane.
rex.bind("ctrl+p>ctrl+p", "pane.send_key", { key = "ctrl+p" })
rex.bind("ctrl+p>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+p>-", "pane.split", { direction = "down" })
rex.bind("ctrl+p>r", "client.config.reload")

-- Ghostty (~/.config/ghostty/config.ghostty). Each line sent the bytes of one
-- key: \n is ctrl+j, \x01 ctrl+a, \x05 ctrl+e, \x15 ctrl+u, ESC b alt+b,
-- ESC f alt+f, and ESC DEL alt+backspace.
rex.bind("shift+enter", "pane.send_key", { key = "ctrl+j" })
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })
rex.bind("alt+left", "pane.send_key", { key = "alt+b" })
rex.bind("alt+right", "pane.send_key", { key = "alt+f" })
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })
rex.bind("alt+backspace", "pane.send_key", { key = "alt+backspace" })

-- Client defaults taken away. Each entry names the action, so a key bound
-- above keeps its new meaning. Keys are spelled as the client spells them.
local removed = {
  -- Replaced by a binding above.
  { "cmd+[", "pane.focus_previous" },
  { "cmd+]", "pane.focus_next" },
  { "cmd+enter", "pane.split.auto" },
  { "shift+cmd+enter", "pane.zoom" },
  { "shift+cmd+w", "client.window.close" },
  { "alt+cmd+w", "client.tab.close" },
  { "alt+cmd+[", "client.navigate.back" },
  { "alt+cmd+]", "client.navigate.forward" },
  { "alt+cmd+n", "session.new.on_host" },
  -- A second way to do something that already has a key.
  { "cmd+d", "pane.split.right" },
  { "shift+cmd+d", "pane.split.down" },
  { "alt+cmd+left", "pane.focus.left" },
  { "alt+cmd+right", "pane.focus.right" },
  { "alt+cmd+up", "pane.focus.up" },
  { "alt+cmd+down", "pane.focus.down" },
  { "ctrl+tab", "client.tab.next" },
  { "ctrl+shift+tab", "client.tab.previous" },
  -- cmd+w closes the pane only; this one went on to close the tab or window.
  { "cmd+w", "client.close" },
  -- cmd+alt belongs to Magnet; alt+cmd+enter is its maximize.
  { "alt+cmd+enter", "pane.float" },
  { "alt+cmd+m", "pane.minimize_floating" },
  { "alt+shift+cmd+enter", "pane.minimize_all_floating" },
  { "alt+shift+cmd+left", "pane.move.left" },
  { "alt+shift+cmd+right", "pane.move.right" },
  { "alt+shift+cmd+up", "pane.move.up" },
  { "alt+shift+cmd+down", "pane.move.down" },
  { "alt+cmd+u", "client.tab.unread" },
  { "alt+cmd+f", "client.sidebar.filter.focus" },
  { "alt+cmd+t", "client.toolbar.reveal" },
  { "alt+shift+cmd+t", "client.pane_header.reveal" },
  { "alt+shift+cmd+u", "client.update.accept_when_idle" },
  -- Not used; all of them stay in the command palette (shift+cmd+p).
  { "shift+cmd+u", "client.update.accept" },
  { "shift+cmd+.", "client.notice.dismiss" },
  { "cmd+.", "client.sidebar.activity.toggle" },
  { "cmd+/", "client.sidebar.toggle" },
  { "shift+cmd+s", "client.tab_style.toggle" },
  { "shift+cmd+n", "client.window.new" },
  { "cmd+r", "session.refresh" },
  { "shift+cmd+,", "client.diagnostics" },
  { "cmd+y", "client.quick_look" },
  { "ctrl+cmd+i", "pane.insert_path" },
  -- shift+cmd+g stays as Find Previous.
  { "shift+cmd+g", "pane.go_to_directory" },
}
for _, binding in ipairs(removed) do
  rex.unbind(binding[1], binding[2])
end
