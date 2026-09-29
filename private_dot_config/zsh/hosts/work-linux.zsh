# ============================================================
# Work Linux
# ============================================================

if [[ -z "${JAVA_HOME:-}" ]]; then
    if [[ -d /usr/lib/jvm/jdk-17.0.12-oracle-x64 ]]; then
        export JAVA_HOME="/usr/lib/jvm/jdk-17.0.12-oracle-x64"
    elif [[ -d /usr/lib/jvm/java-17-openjdk-amd64 ]]; then
        export JAVA_HOME="/usr/lib/jvm/java-17-openjdk-amd64"
    fi
    [[ -n "${JAVA_HOME:-}" ]] && export PATH="$JAVA_HOME/bin:$PATH"
fi

# pnpm is installed only on this host.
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
