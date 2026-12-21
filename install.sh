#!/bin/bash
# Sets up a new Mac (Apple Silicon). Safe to run more than once.

DOTFILES="$HOME/dotfiles"

fail() {
  echo "ERROR: $1" >&2
  exit 1
}

[[ "$(uname)" == "Darwin" ]] || fail "This script only supports macOS"

echo "Setting up your Mac..."
read -rp "Name for this Mac (leave empty to keep \"$(scutil --get ComputerName)\"): " mac_name

# Install Xcode command line tools, and wait because everything below needs git
if xcode-select -p &>/dev/null; then
  echo "Command line tools already installed"
else
  echo "Installing command line tools..."
  xcode-select --install
  until xcode-select -p &>/dev/null; do sleep 5; done
fi

# Clone dotfiles repository
if [ ! -d "$DOTFILES" ]; then
  echo "Cloning dotfiles repository..."
  git clone https://github.com/luigircruz/dotfiles.git "$DOTFILES" || fail "Could not clone the dotfiles"
fi

# Install Homebrew
if [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" || fail "Could not install Homebrew"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
if ! grep -qs "brew shellenv" "$HOME/.zprofile"; then
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >>"$HOME/.zprofile"
fi

brew analytics off
echo "Updating homebrew..."
brew update

echo "Installing dependencies with bundle"
brew bundle --file "$DOTFILES/homebrew/Brewfile" || echo "WARNING: some Homebrew packages failed to install, see above"
command -v stow >/dev/null || fail "stow is not installed, so the dotfiles can't be linked"

# Move existing files out of the way, otherwise stow refuses to link anything
echo "Stowing dotfiles..."
mkdir -p "$HOME/.config"
for target in .zshrc .gitconfig aliases.zsh Brewfile .config/{aerospace,bat,ghostty,nvim,tmux,yazi}; do
  if [ -e "$HOME/$target" ] && [ ! -L "$HOME/$target" ]; then
    backup="$HOME/$target.backup-$(date +%Y%m%d-%H%M%S)"
    echo "Backing up ~/$target to $backup"
    mv "$HOME/$target" "$backup"
  fi
done
stow -d "$DOTFILES" -t "$HOME" aerospace bat ghostty git homebrew nvim tmux yazi zsh || fail "stow could not link the dotfiles"

# Install Oh My Zsh after stowing, so it keeps our .zshrc instead of creating one
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  /bin/sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/HEAD/tools/install.sh)" "" --unattended --keep-zshrc
fi

# Install tmux plugins
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi
# TPM clones with a dummy GitHub login, so stop git from saving it to the keychain
GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=credential.helper GIT_CONFIG_VALUE_0="" \
  "$HOME/.tmux/plugins/tpm/bin/install_plugins"

# Make the custom bat themes available
bat cache --build

# macOS settings
echo "Changing macOS defaults..."
if [ -n "$mac_name" ]; then
  host_name="$(echo "$mac_name" | tr ' ' '-' | tr -cd 'A-Za-z0-9-')"
  sudo scutil --set ComputerName "$mac_name"
  sudo scutil --set HostName "$host_name"
  sudo scutil --set LocalHostName "$host_name"
  sudo defaults write /Library/Preferences/SystemConfiguration/com.apple.smb.server NetBIOSName -string "${host_name:0:15}"
fi
sudo systemsetup -settimezone "Asia/Manila"
# No sudo here: these belong to the current user
defaults write com.apple.dock autohide -bool true
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
killall Dock

csrutil status

echo "Creating directories"
mkdir -p "$HOME/Code" "$HOME/Work"

# Clone Github repositories
echo "Running clone.sh"
"$DOTFILES/clone.sh"

echo "Dotfiles setup complete! Log out and back in to apply the keyboard settings."
