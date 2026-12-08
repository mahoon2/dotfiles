-- tmux (~/.tmux.conf). The prefix ctrl+p starts every sequence, so ctrl+p
-- twice sends a literal ctrl+p to the program in the pane.
rex.bind("ctrl+p>ctrl+p", "pane.send_key", { key = "ctrl+p" })
rex.bind("ctrl+p>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+p>-", "pane.split", { direction = "down" })
rex.bind("ctrl+p>r", "client.config.reload")
rex.bind("shift+left", "pane.focus", { direction = "left" })
rex.bind("shift+right", "pane.focus", { direction = "right" })
rex.bind("shift+up", "pane.focus", { direction = "up" })
rex.bind("shift+down", "pane.focus", { direction = "down" })

-- Ghostty (~/.config/ghostty/config.ghostty). Each line sent the bytes of one
-- key: \n is ctrl+j, \x01 ctrl+a, \x05 ctrl+e, \x15 ctrl+u, ESC b alt+b,
-- ESC f alt+f, and ESC DEL alt+backspace. iTerm2 bound the same seven keys;
-- Ghostty's versions were chosen.
rex.bind("shift+enter", "pane.send_key", { key = "ctrl+j" })
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })
rex.bind("alt+left", "pane.send_key", { key = "alt+b" })
rex.bind("alt+right", "pane.send_key", { key = "alt+f" })
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })
rex.bind("alt+backspace", "pane.send_key", { key = "alt+backspace" })

-- iTerm2 (GlobalKeyMap). These two replace Rex's defaults on the same keys,
-- which split the pane to the left and to the right.
rex.bind("shift+cmd+left", "client.tab.move", { direction = "backward" })
rex.bind("shift+cmd+right", "client.tab.move", { direction = "forward" })
