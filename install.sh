#!/bin/sh
# Installs postlight on macOS or Linux: uv if it is missing, then the latest
# Poststudio release. Afterwards `postlight` keeps itself on the latest.
#   curl -LsSf https://raw.githubusercontent.com/postlight-ai/poststudio-skills/main/install.sh | sh
set -eu

# Only uv's own Python, so a missing or broken system Python never matters.
export UV_PYTHON_PREFERENCE=only-managed

latest="${POSTLIGHT_LATEST_URL:-https://github.com/postlight-ai/poststudio-skills/releases/latest/download/latest.json}"

if ! command -v uv >/dev/null 2>&1; then
  echo "postlight  installing uv"
  curl -LsSf https://astral.sh/uv/install.sh | sh
  PATH="$HOME/.local/bin:$PATH"
fi

wheel=$(curl -fsSL --max-time 30 "$latest" | sed -n 's/.*"wheel": *"\([^"]*\)".*/\1/p')
if [ -z "$wheel" ]; then
  echo "postlight  could not read $latest; check the internet and run this again" >&2
  exit 1
fi

uv tool install --force --python 3.13 "poststudio @ $wheel"
uv tool update-shell >/dev/null 2>&1 || true

signin=""
if ! command -v claude >/dev/null 2>&1; then
  echo "postlight  installing Claude Code"
  # Captured first: a failed download must not reach bash as an empty, successful script.
  if ! script=$(curl -fsSL "${CLAUDE_INSTALL_URL:-https://claude.ai/install.sh}") || ! bash -c "$script"; then
    echo "postlight  Claude Code did not install; run this yourself, then run this again: curl -fsSL https://claude.ai/install.sh | bash" >&2
    exit 1
  fi
  PATH="$HOME/.local/bin:$PATH"
  signin="type claude once and sign in with your Claude account, then "
fi
echo "postlight  installed. Open a new terminal in your project folder, ${signin}type: postlight"
