#!/bin/sh
set -eu

# A rebuilt container may leave interpreter links pointing to the old image.
for python in .venv/bin/python .venv/bin/python3 .venv/bin/python3.12; do
  if [ -L "$python" ] && [ ! -e "$python" ]; then
    rm "$python"
  fi
done

/usr/local/bin/python -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
