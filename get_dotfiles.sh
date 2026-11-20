#!/usr/bin/env bash

# set this to something to enable debug logging
# set DEBUG

# disables explicit check for running this script on non-git repository
# set it to something to disable
# set DISABLE_GIT_CHECK

[ ! -v "$DEBUG" ] && {
  alias cp="cp --verbose"
}

debug () {
  [ ! -v "$DEBUG" ] && echo "[debug] $*"
}

error () {
  echo "$*" >&2
}
fatal () {
  echo "$*" >&2
  exit 1
}

warn () {
  echo "[warn] $*"
}

# idk if bash has this internally
debug "SHELL=$SHELL"

# check if the script is running inside the repository directory
if [ -v "$DISABLE_GIT_CHECK" ]; then
  [[ "$(basename -s .git "$(git config --get remote.origin.url)" 2>/dev/null)" != "$(basename "$PWD")" ]] &&
    fatal "not in a git repository"
fi

OS_TYPE=

case "$(uname -o 2>/dev/null)" in
  "Android")
      if [ "$PREFIX" != "/data/data/com.termux/files/usr" ]; then
        fatal "this script only works for Termux application"
      fi
      OS_TYPE=android
  ;;
  "GNU/Linux")
      OS_TYPE=linux
  ;;
  *)
    warn "invalid 'uname -o' output for OS_TYPE, using 'unknown'"
    OS_TYPE=unknown
  ;;
esac

debug "OS_TYPE=$OS_TYPE"

# copy .bashrc
if [[ "$OS_TYPE" == "android" && 
  -f "$HOME/.bashrc" ]]; then
  echo 'pulling $HOME/.bashrc'
  cp "$HOME/.bashrc" common/bashrc
else
  echo 'pulling $PREFIX/etc/bash.bashrc'
  cp "$PREFIX/etc/bash.bashrc" termux/bashrc
fi

# copy .zshrc and other scripts
if [[ -f "$HOME/.zshrc" ]]; then
  cp "$HOME/.zshrc" termux/zshrc
fi
if [[ -d "$HOME/.config/zsh/scripts" ]]; then
  cp -r "$HOME/.config/zsh/scripts" config/zsh/scripts
fi

# copy nvim config
if [ -d "$HOME/.config/nvim/" ]; then
  cp -r "$HOME/.config/nvim/" common/config/
fi
