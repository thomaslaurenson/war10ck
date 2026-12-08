#!/usr/bin/env bash

set -euo pipefail
[[ "${WAR10CK_DEBUG:-0}" == "1" ]] && set -x

WAR10CK_DIR="$HOME/.war10ck"

# Deploy shell config files
w_deploy_remote_file "modules/bash/files/rundmc" "$WAR10CK_DIR/.rundmc"
w_deploy_remote_file "modules/bash/files/aliases" "$WAR10CK_DIR/.aliases"
w_deploy_remote_file "modules/bash/files/environment" "$WAR10CK_DIR/.environment"
w_deploy_remote_file "modules/bash/files/history" "$WAR10CK_DIR/.history"

# Ctrl+R searches the shared history file with fzf
w_apt_install fzf

# .history moves HISTFILE out of ~/.bash_history. The first install seeds the
# new file from the old one so no history is left behind; later installs leave
# both alone, since the new file is then the live one.
HISTORY_FILE="$WAR10CK_DIR/bash_history"
if [[ ! -e "$HISTORY_FILE" && -f "$HOME/.bash_history" ]]; then
  cp "$HOME/.bash_history" "$HISTORY_FILE"
  chmod 600 "$HISTORY_FILE"
  w_log_info "Copied ~/.bash_history to $HISTORY_FILE."
fi

# Deploy shell functions
w_deploy_remote_file "modules/bash/files/functions.d/general" "$WAR10CK_DIR/functions.d/general"

# The sshfs helpers were replaced by the standalone smount tool, which the gpipe
# module installs. Everything in functions.d is sourced at shell startup, so the
# file an earlier install deployed has to be removed rather than just dropped
# from the loop above.
w_remove_file "$WAR10CK_DIR/functions.d/sshfs"

# The github helpers moved to the git module, which deploys them as
# functions.d/git. Removed here for the same reason as sshfs above: a host that
# installed them from this module would otherwise keep sourcing the old copy
# alongside the new one, defining each function twice.
w_remove_file "$WAR10CK_DIR/functions.d/github"

# Create bashrc.d directory. war10ck never writes here: module environment
# fragments go to env.d and functions to functions.d, which leaves this
# directory genuinely yours and safe to preserve on uninstall.
mkdir -p "$WAR10CK_DIR/bashrc.d"
chmod 700 "$WAR10CK_DIR/bashrc.d"

# Hook .rundmc into .bashrc if not already present
if ! grep -q "# war10ck BEGIN" "$HOME/.bashrc"; then
  printf '\n# war10ck BEGIN\nif [ -f %s/.rundmc ]; then\n    . %s/.rundmc\nfi\n# war10ck END\n' \
    "$WAR10CK_DIR" "$WAR10CK_DIR" >> "$HOME/.bashrc"
fi

w_log_info "bash module installed."
