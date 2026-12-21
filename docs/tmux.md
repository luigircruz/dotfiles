# Using tmux

tmux keeps terminals running in the background, so you can close the window and pick up where you left off. It has three levels:

- **Session:** a workspace, usually one per project
- **Window:** a tab inside a session, listed at the top of the screen by folder name
- **Pane:** a split inside a window

Most shortcuts start with the **prefix**, which is `` ` `` (backtick). Press it, let go, then press the key. To type a real backtick, press it twice.

These are the shortcuts from [tmux.conf](../tmux/.config/tmux/tmux.conf), so some differ from other tmux guides. For example, `d` opens a menu here instead of detaching.

## Start and leave

Run these in the terminal:

| Command | Action |
| --- | --- |
| `tmux new -s work` | Start a session named `work` |
| `tmux ls` | List sessions |
| `tmux attach` | Go back to the last session |
| `tmux attach -t work` | Go back to the session named `work` |
| `tmux detach` | Leave tmux, keeping everything running |
| `tmux kill-session -t work` | Close the session named `work` and everything in it |

## Sessions

| Press | Action |
| --- | --- |
| `` ` `` then `j` | Search for a session and switch to it |
| `` ` `` then `n` | Create a session and switch to it |
| `` ` `` then `s` | List all sessions. Move with the arrow keys and press `Enter` to open one |
| `` ` `` then `L` | Go back to the previous session you were in |
| `` ` `` then `(` or `)` | Go to the previous or next session in the list |
| `` ` `` then `$` | Rename the session |

## Windows

| Press | Action |
| --- | --- |
| `` ` `` then `Ctrl+t` | Open a window in the same folder |
| `Shift+Left` or `Shift+Right` | Go to the previous or next window, without the prefix |
| `` ` `` then `1` to `9` | Go to a window by number, counting from the left |
| `` ` `` then `&` | Close the window. Press `y` to confirm |

## Panes

New panes open in the same folder.

| Press | Action |
| --- | --- |
| `` ` `` then `\|` | Split side by side |
| `` ` `` then `-` | Split top and bottom |
| `` ` `` then an arrow key | Move to the pane in that direction |
| `Ctrl+h`, `j`, `k` or `l` | Move left, down, up or right, without the prefix. Also moves between Neovim splits |
| `` ` `` then `z` | Make the pane fill the window. Press again to undo |
| `` ` `` then `Ctrl+Option+arrow` | Resize the pane. Keep pressing `Ctrl+Option+arrow` to resize more |
| `` ` `` then `!` | Move the pane to its own window |
| `` ` `` then `x` | Close the pane. Press `y` to confirm |

You can also click a pane to select it, or drag its border to resize it.

## Scroll and copy

Scroll with the mouse or trackpad, or use the keyboard:

1. Press `` ` `` then `v` to enter copy mode.
2. Move with the arrow keys or Vim keys. Press `?` to search up or `/` to search down, then `n` for the next match.
3. Press `v` to start selecting, then move to the end of the text.
4. Press `y` to copy it to the Mac clipboard and leave copy mode.

Press `q` to leave without copying. `` ` `` then `P` pastes the last text you copied in tmux.

## Tools

| Press | Action |
| --- | --- |
| `` ` `` then `y` | Open lazygit for the current folder |
| `` ` `` then `d` | Open a menu for editing these dotfiles |
| `` ` `` then `r` | Reload `tmux.conf` |
| `` ` `` then `Shift+I` | Install new plugins |
| `` ` `` then `?` | List every shortcut. Press `q` to close |

## After a restart

Sessions are saved every 15 minutes while tmux is open, and come back the next time you start it. This brings back your windows, panes and folders, and reopens a few programs such as Neovim. Other programs, such as dev servers, need to be started again.

| Press | Action |
| --- | --- |
| `` ` `` then `Ctrl+s` | Save now |
| `` ` `` then `Ctrl+r` | Restore the last save |
