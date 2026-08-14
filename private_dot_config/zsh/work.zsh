# ============================================================
# Work profile
# ============================================================

# Intentionally contains no personal credentials or infrastructure secrets.

export NVM_DIR="$HOME/.nvm"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"

export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*|*:${PNPM_HOME}/bin:*) ;;
  *)
    if [[ -d "$PNPM_HOME/bin" ]]; then
      export PATH="$PNPM_HOME/bin:$PATH"
    elif [[ -d "$PNPM_HOME" ]]; then
      export PATH="$PNPM_HOME:$PATH"
    fi
    ;;
esac
