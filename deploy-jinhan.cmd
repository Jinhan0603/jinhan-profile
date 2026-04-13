@echo off
setlocal

set "REPO=C:\Users\User\Documents\Jindex\Jinhan intro"

echo [1/3] Staging changes...
git -C "%REPO%" add -A

echo [2/3] Creating commit if needed...
git -C "%REPO%" diff --cached --quiet
if errorlevel 1 (
  git -C "%REPO%" commit -m "Update jinhan founder credibility page"
) else (
  echo No staged changes to commit.
)

echo [3/3] Pushing to GitHub...
git -C "%REPO%" push origin main

echo Done.
echo Visit: https://jinhan0603.github.io/jinhan-profile/
