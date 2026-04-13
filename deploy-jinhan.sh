#!/usr/bin/env bash
set -e

REPO="$(cd "$(dirname "$0")" && pwd)"

echo "[1/3] Staging changes..."
git -C "$REPO" add -A

echo "[2/3] Creating commit if needed..."
if ! git -C "$REPO" diff --cached --quiet; then
  git -C "$REPO" commit -m "Update jinhan founder credibility page"
else
  echo "No staged changes to commit."
fi

echo "[3/3] Pushing to GitHub..."
git -C "$REPO" push origin main

echo "Done."
echo "Visit: https://jinhan0603.github.io/jinhan-profile/"
