#!/bin/sh

echo "Cloning repositories..."

CODE=$HOME/Code

# Personal
[ -d "$CODE/luigicruz.dev" ] || git clone git@github.com:luigircruz/luigicruz.dev.git "$CODE/luigicruz.dev"
