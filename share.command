#!/bin/bash
# ============================================================
#  Publish the wedding invitation with a public trycloudflare link
#  Double-click this file (share.command) to run it.
# ============================================================

cd "$(dirname "$0")" || exit 1
PORT=8080

echo "💛  Vishnu & Lakshmi Priya — Wedding Invite Publisher"
echo "----------------------------------------------------"

# 1. Make sure cloudflared is installed
if ! command -v cloudflared >/dev/null 2>&1; then
  echo "cloudflared is not installed."
  if command -v brew >/dev/null 2>&1; then
    echo "Installing it with Homebrew (this may take a minute)…"
    brew install cloudflared || { echo "❌ Install failed. Run:  brew install cloudflared"; exit 1; }
  else
    echo "❌ Homebrew not found. Install Homebrew from https://brew.sh then run:"
    echo "      brew install cloudflared"
    exit 1
  fi
fi

# 2. Start a local web server for this folder
echo "Starting local server on port $PORT…"
python3 -m http.server $PORT >/dev/null 2>&1 &
SERVER_PID=$!

# Stop the server when this script exits
trap "echo; echo 'Shutting down…'; kill $SERVER_PID 2>/dev/null" EXIT

sleep 1
echo "----------------------------------------------------"
echo "✅  Your public link will appear below (look for https://<name>.trycloudflare.com)"
echo "    Keep this window OPEN while sharing. Close it to take the site offline."
echo "----------------------------------------------------"
echo

# 3. Open the public tunnel (runs until you close the window)
cloudflared tunnel --url http://localhost:$PORT
