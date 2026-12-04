#!/bin/sh
set -eu

WORKSPACE_DIR="$(pwd)"

# A rebuilt container may leave interpreter links pointing to the old image.
for python in .venv/bin/python .venv/bin/python3 .venv/bin/python3.12; do
  if [ -L "$python" ] && [ ! -e "$python" ]; then
    rm "$python"
  fi
done

/usr/local/bin/python -m venv .venv
.venv/bin/python -m pip install -r requirements.txt

for shell_rc in /home/vscode/.bashrc /home/vscode/.zshrc; do
  if [ -f "$shell_rc" ]; then
    sed -i '/# >>> webdev-python auto-venv >>>/,/# <<< webdev-python auto-venv <<</d' "$shell_rc"
    cat >> "$shell_rc" <<EOF
# >>> webdev-python auto-venv >>>
if [ -z "\${VIRTUAL_ENV:-}" ] && [ -f "$WORKSPACE_DIR/.venv/bin/activate" ]; then
  case "\$PWD" in
    "$WORKSPACE_DIR"|"$WORKSPACE_DIR"/*) . "$WORKSPACE_DIR/.venv/bin/activate" ;;
  esac
fi
# <<< webdev-python auto-venv <<<
EOF
  fi
done
