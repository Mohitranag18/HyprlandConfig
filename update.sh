#!/bin/bash

# Define your directory locations
REPO_DIR="$HOME/Projects/HyprlandConfig"
CONFIG_DIR="$HOME/.config"

echo "🔄 Starting config backup..."

# 1. Ensure target folders exist in your GitHub repo folder
mkdir -p "$REPO_DIR/.config/hypr"
mkdir -p "$REPO_DIR/.config/waybar"
mkdir -p "$REPO_DIR/.config/mako"
mkdir -p "$REPO_DIR/.config/starship"

# 2. Copy the latest files into your GitHub repo folder
cp -r "$CONFIG_DIR"/hypr/* "$REPO_DIR/.config/hypr/"
cp -r "$CONFIG_DIR"/waybar/* "$REPO_DIR/.config/waybar/"
cp -r "$CONFIG_DIR"/mako/* "$REPO_DIR/.config/mako/"
cp "$CONFIG_DIR"/starship.toml "$REPO_DIR/.config/starship/"

# 3. Move into the repo folder to run Git operations
cd "$REPO_DIR" || exit

# 4. Tell Git to track all the newly copied files
git add .

# 5. Check if anything actually changed before pushing
if git diff-index --quiet HEAD --; then
    echo "✅ No changes detected since last time. Everything is up to date!"
else
    echo "📝 Changes found. Committing and pushing to GitHub..."
    git commit -m "Update configs: $(date +'%Y-%m-%d %H:%M:%S')"
    git push origin main
    echo "🚀 Done! Your configs are now live on GitHub."
fi

