# My Dotfiles

Config files and a setup script for my Macs. The configs are linked into the home folder with [GNU Stow](https://www.gnu.org/software/stow/), so editing a file here changes the live config.

**Requires** a Mac with Apple Silicon.

## Setting up a new Mac

1. Update macOS in System Settings > General > Software Update.

2. Install the command line tools, and wait for the installer to finish:

   ```bash
   xcode-select --install
   ```

3. Create an SSH key. If you already have one, or an SSH config, it keeps them:

   ```bash
   curl https://raw.githubusercontent.com/luigircruz/dotfiles/HEAD/ssh.sh | sh -s "<your-email-address>"
   ```

4. Copy the public key and [add it to GitHub](https://github.com/settings/keys). The last step of the installer uses it to clone repositories over SSH:

   ```bash
   pbcopy < ~/.ssh/id_ed25519.pub
   ```

5. Clone this repository into `~/dotfiles`. The configs expect it to be there:

   ```bash
   git clone https://github.com/luigircruz/dotfiles.git ~/dotfiles
   ```

6. Run the installer. It asks for a name for the Mac, and for your password along the way:

   ```bash
   bash ~/dotfiles/install.sh
   ```

7. Log out and back in to apply the keyboard settings.

### What the installer does

- Installs Homebrew and everything in the [Brewfile](homebrew/Brewfile)
- Links the configs, after renaming any existing files to `<name>.backup-<date>`
- Installs Oh My Zsh, the tmux plugins and the bat themes
- Sets the Mac's name, time zone (Asia/Manila), Dock and key repeat settings
- Creates `~/Code` and `~/Work`, then clones the repositories in [clone.sh](clone.sh)

If something fails, fix it and run the installer again. It skips what's already done.

### After installing

- Open Neovim with `nvim` and let it finish installing its plugins, language servers and parsers.
- Open AeroSpace and allow it under System Settings > Privacy & Security > Accessibility.
- To push changes to this repository over SSH:

  ```bash
  git -C ~/dotfiles remote set-url origin git@github.com:luigircruz/dotfiles.git
  ```

## What's included

| Folder | Config for |
| --- | --- |
| `aerospace` | AeroSpace window manager |
| `bat` | bat, with the Rosé Pine themes |
| `ghostty` | Ghostty terminal |
| `git` | Git |
| `homebrew` | Brewfile with all apps and command line tools |
| `nvim` | Neovim |
| `tmux` | tmux |
| `yazi` | yazi file manager |
| `zsh` | zsh and aliases |

## Using tmux

The prefix is `` ` `` (backtick). Press it, let go, then press the key.

| Key | Action |
| --- | --- |
| `\|` or `-` | Split the pane |
| Arrow keys | Move between panes |
| `Ctrl+t` | New window |
| `n` | New session |
| `j` | Switch session |
| `y` | Open lazygit |

To leave tmux and keep everything running, run `tmux detach`. See the [tmux guide](docs/tmux.md) for the rest, including windows, copying text and restoring sessions.

## Other guides

- [Neovim](docs/neovim.md): finding files, editing, code and git shortcuts
- [yazi](docs/yazi.md): moving around, previews and managing files
- [httpie](docs/httpie.md): sending requests to APIs, signing in and saving headers

## Making changes

- **Add an app or tool:** add it to `homebrew/Brewfile`, then run `brew bundle --file ~/dotfiles/homebrew/Brewfile`.
- **Add a config:** create a folder that mirrors your home folder, such as `foo/.config/foo/config`, and link it with `stow -d ~/dotfiles -t ~ foo`. Then add `foo` to the `stow` line in `install.sh`.
- **Add a tmux plugin:** add it to `tmux.conf`, reload with `` ` `` `r`, then press `` ` `` `Shift+I`.

### Neovim versions

Neovim 0.12+ and 0.11 need different versions of `nvim-treesitter`, so each has its own lockfile. After upgrading from 0.11, run `:Lazy restore` in Neovim and restart it. Wait for the parsers to finish installing, then restart it once more.
