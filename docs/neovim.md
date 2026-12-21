# Using Neovim

Open a file with `nvim file.txt`, or a folder with `nvim .`.

Neovim has modes. You start in **normal mode**, where keys are shortcuts. Press `i` to type text, then `jk` quickly or `Esc` to go back to normal mode. The shortcuts below are for normal mode unless they say otherwise.

Many start with `Space`. To see what's available, press `Space` and wait three seconds. Capital letters mean `Shift` and the letter.

## The basics

| Press | Action |
| --- | --- |
| `h`, `j`, `k` or `l` | Move left, down, up or right. The arrow keys resize splits instead |
| `i` | Start typing |
| `u` | Undo |
| `Ctrl+r` | Redo |
| `Ctrl+s` | Save, and format the file if its language has a formatter |
| `Space` `s` `n` | Save without formatting |
| `Ctrl+q` | Close the window, or quit if it's the last one |

## Find files and text

| Press | Action |
| --- | --- |
| `Space` `s` `f` | Find a file by name |
| `Space` `s` `g` | Search for text in all files |
| `Space` `/` | Search in this file |
| `Space` `s` `w` | Search all files for the word under the cursor |
| `Space` `s` `o` | Recent files |
| `Space` `s` `r` | Reopen the last search |

In the list, use `Ctrl+j` and `Ctrl+k` to move and `Enter` to open. Press `Esc` twice to close it.

## Open files

| Press | Action |
| --- | --- |
| `Tab` or `Shift+Tab` | Go to the next or previous open file |
| `Space` `Space` | List open files |
| `Space` `n` `f` | Start a new file |
| `Space` `x` | Close the file. **Unsaved changes are lost** |

## File explorer

| Press | Action |
| --- | --- |
| `Space` `e` | Show or hide the explorer, at the current file |
| `Space` `w` | Show or hide it as a floating window |

Inside the explorer:

| Press | Action |
| --- | --- |
| `Enter` | Open the file or folder |
| `s` or `S` | Open the file in a split, side by side or top and bottom |
| `a` | Create a file. End the name with `/` to create a folder |
| `r` | Rename |
| `y`, `x` then `p` | Copy or cut, then paste |
| `d` | **Delete permanently**, after asking. It doesn't use the Trash |
| `H` | Show or hide hidden items such as `node_modules` |
| `?` | List every explorer shortcut |
| `q` | Close |

## Splits and tabs

| Press | Action |
| --- | --- |
| `Space` `v` | Split side by side |
| `Space` `h` | Split top and bottom |
| `Ctrl+h`, `j`, `k` or `l` | Move between splits. Also moves to tmux panes |
| Arrow keys | Resize the split |
| `Space` `s` `e` | Make splits the same size |
| `Space` `x` `s` | Close the split |
| `Space` `t` `o` | Open a tab |
| `Space` `t` `n` | Go to the next tab |
| `Space` `t` `p` | Go to the previous tab |
| `Space` `t` `x` | Close the tab |

## Edit

| Press | Action |
| --- | --- |
| `Ctrl+/` | Comment or uncomment the line, or the selected lines |
| `v` | Start selecting. Move to extend it, then `y` to copy or `d` to cut |
| `Ctrl+Space` | Select the code around the cursor. Press again to select more |
| `Shift+Up` or `Shift+Down` | Move the selected lines up or down |
| `p` | Paste. Copying and pasting use the Mac clipboard |
| `Space` `j` | Replace the word under the cursor. Type the new word, press `jk`, then `.` to replace the next one |
| `Space` `l` `w` | Turn line wrapping on or off |

While typing, suggestions appear as you go. Use `Ctrl+j` and `Ctrl+k` to move and `Enter` to accept.

## Code

These work in languages with a language server.

| Press | Action |
| --- | --- |
| `g` `d` | Go to the definition |
| `g` `r` | Find where it's used |
| `K` | Show its documentation |
| `Space` `r` `n` | Rename it everywhere |
| `Space` `c` `a` | Show suggested fixes |
| `Space` `d` | Show the problem on this line |
| `]` `d` or `[` `d` | Go to the next or previous problem |
| `Space` `s` `d` | List all problems |

## Git and terminal

| Press | Action |
| --- | --- |
| `Space` `l` `g` | Open lazygit |
| `Space` `g` `s` | List changed files |
| `Space` `g` `b` | List branches |
| `Space` `g` `c` | List commits |
| `Space` `c` `/` | Show or hide a floating terminal |

## Markdown

`Space` `m` `p` turns the formatted preview on or off. It's on when you open a markdown file.

## Debug Python and Go

On a Mac keyboard, you may need to hold `fn` for the `F` keys.

| Press | Action |
| --- | --- |
| `Space` `b` | Add or remove a breakpoint |
| `F5` | Start or continue |
| `F2` | Go to the next line |
| `F1` or `F3` | Step into or out of a function |
| `F7` | Show or hide the debugger |

## Manage plugins and tools

| Press | Action |
| --- | --- |
| `Space` `l` | Open Lazy, which manages plugins |
| `Space` `c` `m` | Open Mason, which manages language servers and formatters |

The shortcuts are set in [keymaps.lua](../nvim/.config/nvim/lua/luigi/core/keymaps.lua) and in each plugin's file in [plugins](../nvim/.config/nvim/lua/luigi/plugins). For problems, see [nvim-troubleshooting.md](../nvim/.config/nvim/nvim-troubleshooting.md).
