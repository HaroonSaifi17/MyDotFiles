#!/bin/sh
set -eu

umask 077
mkdir -p "$HOME/.ssh"
key="$HOME/.ssh/id_ed25519"
if [ -e "$key" ] || [ -e "$key.pub" ]; then
  echo "A key already exists at $key. Leaving it untouched." >&2
  exit 1
fi
ssh-keygen -t ed25519 -f "$key"
printf 'Public key saved to %s.pub\n' "$key"
