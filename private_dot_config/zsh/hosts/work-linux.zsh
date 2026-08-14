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
