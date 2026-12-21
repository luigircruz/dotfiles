#!/bin/sh
# Creates an SSH key for GitHub. Keeps an existing key and SSH config.

KEY="$HOME/.ssh/id_ed25519"
CONFIG="$HOME/.ssh/config"

mkdir -p -m 700 "$HOME/.ssh"

# Generating a new SSH key
# https://docs.github.com/en/github/authenticating-to-github/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent#generating-a-new-ssh-key
if [ -f "$KEY" ]; then
  echo "Using the existing SSH key at $KEY"
else
  if [ -z "$1" ]; then
    echo "ERROR: pass your email address, for example: sh ssh.sh you@example.com" >&2
    exit 1
  fi
  echo "Generating a new SSH key for GitHub..."
  ssh-keygen -t ed25519 -C "$1" -f "$KEY" || exit 1
fi

# Adding your SSH key to the ssh-agent
# https://docs.github.com/en/github/authenticating-to-github/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent#adding-your-ssh-key-to-the-ssh-agent
eval "$(ssh-agent -s)"

# Add our settings to the end of the SSH config, unless it already uses this key
if grep -Eqs '^[[:space:]]*IdentityFile[[:space:]].*id_ed25519"?[[:space:]]*$' "$CONFIG"; then
  echo "$CONFIG already uses this key, leaving it as it is"
else
  [ -s "$CONFIG" ] && echo >>"$CONFIG"
  cat >>"$CONFIG" <<'CONFIG_END'
Host *
  AddKeysToAgent yes
  UseKeychain yes
  IdentityFile ~/.ssh/id_ed25519
CONFIG_END
fi

ssh-add --apple-use-keychain "$KEY"

# Adding your SSH key to your GitHub account
# https://docs.github.com/en/github/authenticating-to-github/adding-a-new-ssh-key-to-your-github-account
echo "run 'pbcopy < ~/.ssh/id_ed25519.pub' and paste that into GitHub"
