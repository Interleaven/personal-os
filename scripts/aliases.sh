#!/usr/bin/env bash
# personal-os — optional capture aliases for bash/zsh
#
# Setup:
#   1. Set PERSONAL_OS_DIR to wherever you cloned this repo
#   2. Source this file from your ~/.bashrc or ~/.zshrc
#
#   export PERSONAL_OS_DIR="$HOME/personal-os"
#   export EDITOR="micro"   # or nvim, vim, nano, code -w, etc.
#   source "$PERSONAL_OS_DIR/scripts/aliases.sh"
#
# Provides:
#   note             Open today's daily note in $EDITOR
#   qn "<text>"      Append a one-liner to inbox/quick-notes.md
#   noted <name>     Open/create inbox/<name>.md in $EDITOR
#   notes            Open the inbox/ directory in $EDITOR

: "${PERSONAL_OS_DIR:?Set PERSONAL_OS_DIR to your personal-os install directory}"
: "${EDITOR:=nano}"

note() {
    local today
    today=$(date +%Y-%m-%d)
    local file="$PERSONAL_OS_DIR/daily/$today.md"
    if [ ! -f "$file" ]; then
        printf '# %s\n\n## Focus\n-\n\n## Notes\n-\n\n## End of day\n-\n' "$today" > "$file"
    fi
    "$EDITOR" "$file"
}

qn() {
    if [ $# -eq 0 ]; then
        echo "usage: qn <one-liner to capture>" >&2
        return 1
    fi
    local file="$PERSONAL_OS_DIR/inbox/quick-notes.md"
    mkdir -p "$(dirname "$file")"
    [ -f "$file" ] || echo "# Quick Notes" > "$file"
    printf -- '- %s  _(%s)_\n' "$*" "$(date -Iseconds 2>/dev/null || date)" >> "$file"
}

noted() {
    if [ $# -eq 0 ]; then
        echo "usage: noted <filename-without-extension>" >&2
        return 1
    fi
    local name="$1"
    local file="$PERSONAL_OS_DIR/inbox/${name}.md"
    "$EDITOR" "$file"
}

notes() {
    "$EDITOR" "$PERSONAL_OS_DIR/inbox/"
}
