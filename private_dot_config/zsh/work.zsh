# ============================================================
# Work profile
# ============================================================

# Intentionally contains no personal credentials or infrastructure secrets.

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
