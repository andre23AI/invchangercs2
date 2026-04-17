@echo off
setlocal

:: This script syncs your local code with GitHub.
:: 1. It pulls the latest changes from your friend.
:: 2. It adds and commits your changes.
:: 3. It pushes everything back to GitHub.

echo -- STEP 1: Getting latest changes from GitHub...
git pull origin main

echo.
echo -- STEP 2: Adding your new changes...
git add .

:: Check if there are any changes to commit
git status | findstr "nothing to commit" > nul
if %errorlevel% equ 0 (
    echo No new changes to push.
) else (
    echo -- STEP 3: Committing your changes...
    :: Use current date/time for the commit message
    set commit_msg=Sync on %date% at %time%
    git commit -m "Auto-sync: %commit_msg%"
    
    echo.
    echo -- STEP 4: Uploading to GitHub...
    git push origin main
)

echo.
echo -- DONE! Your folder is now in sync with GitHub.
pause
