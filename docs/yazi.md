# Using yazi

yazi is a file manager for the terminal. Start it with `yazi`. The middle column is the current folder, the left one is its parent, and the right one previews the highlighted file.

These are yazi's own shortcuts. Capital letters mean `Shift` and the letter. Press `~` in yazi to see all of them.

## Move around

| Press | Action |
| --- | --- |
| `Up` or `Down` | Move through the list |
| `Right` or `Left` | Open the folder, or go back to its parent |
| `g` then `g` | Go to the top |
| `G` | Go to the bottom |
| `g` then `h` | Go to your home folder |
| `g` then `d` | Go to Downloads |
| `z` | Search everything in this folder and jump to it |
| `Z` | Jump to a folder you've visited before with `cd` |

`h`, `j`, `k` and `l` also work, as in Vim.

## Preview and open

| Press | Action |
| --- | --- |
| `J` or `K` | Scroll the preview down or up |
| `Tab` | Show file details. Press `Esc` to close |
| `Enter` | Open the file. Text files open in Neovim |
| `O` | Choose what to open the file with |
| `.` | Hide or show hidden files. They're shown by default |
| `q` | Quit |

Image, PDF and video previews depend on the terminal:

- **Ghostty:** works, including in tmux.
- **Rex:** works, but tmux shows them as rough blocks.
- **VS Code:** add `"terminal.integrated.enableImages": true` to your VS Code settings.

## Manage files

These work on the highlighted file, or on all selected files.

| Press | Action |
| --- | --- |
| `Space` | Select or unselect the file |
| `Ctrl+a` | Select everything |
| `Esc` | Clear the selection |
| `y` | Copy |
| `x` | Cut |
| `p` | Paste into the current folder |
| `a` | Create a file. End the name with `/` to create a folder |
| `r` | Rename |
| `d` | Move to the Trash, after asking |
| `D` | **Delete permanently**, without using the Trash |
| `c` then `c` | Copy the file's path to the clipboard |
| `c` then `f` | Copy the file's name to the clipboard |

## Search and sort

| Press | Action |
| --- | --- |
| `f` | Show only names that match. Press `Esc` to clear |
| `s` | Search file names, including subfolders |
| `S` | Search inside files, including subfolders |
| `/` | Jump to a name in this folder, then `n` for the next match |
| `,` then `M` | Sort by newest first |
| `,` then `S` | Sort by largest first |
| `,` then `n` | Sort by name |

Press `Esc` to leave the search results.

## Tabs

| Press | Action |
| --- | --- |
| `t` then `t` | Open a tab in the same folder |
| `1` to `9` | Go to a tab by number |
| `[` or `]` | Go to the previous or next tab |
| `Ctrl+c` | Close the tab |

## Change the settings

The settings are in [yazi.toml](../yazi/.config/yazi/yazi.toml), and the colours are in [theme.toml](../yazi/.config/yazi/theme.toml). Restart yazi after changing them.
