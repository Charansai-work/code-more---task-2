#!/bin/bash
# ============================================================
# Script: 01_git_basics.sh
# Description: Demonstrates core Git commands and concepts
# Author: Intern - DevOps Task 2
# ============================================================

echo "===== Git Basics Demo ====="

echo ""
echo "[1] Check Git version:"
git --version

echo ""
echo "[2] Configure Git identity (run once globally):"
echo "  git config --global user.name  'Your Name'"
echo "  git config --global user.email 'you@example.com'"
echo "  git config --global core.editor 'vim'"
echo "  git config --list              # View all config"

echo ""
echo "[3] Initialize a new repository:"
mkdir -p /tmp/git_demo
cd /tmp/git_demo
git init
echo "  Initialized repo at: $(pwd)"

echo ""
echo "[4] Create files and check status:"
echo "# My DevOps Project" > README.md
echo "node_modules/" > .gitignore
echo "*.log" >> .gitignore
echo ".env" >> .gitignore
git status

echo ""
echo "[5] Stage files (add to index):"
git add README.md
echo "  git add README.md        # Stage single file"
echo "  git add .                # Stage all changes"
echo "  git add -p               # Interactively stage chunks"
git status

echo ""
echo "[6] Commit staged changes:"
git commit -m "Initial commit: Add README and .gitignore"

echo ""
echo "[7] Make more changes and commit:"
echo "echo 'Hello DevOps'" > hello.sh
chmod +x hello.sh
git add .
git commit -m "feat: Add hello.sh script"

echo ""
echo "[8] View commit history:"
git log --oneline

echo ""
echo "[9] View detailed log:"
git log --oneline --graph --all

echo ""
echo "[10] Check differences:"
echo "Updated content" >> README.md
git diff                           # Unstaged changes
git diff --staged                  # Staged changes

echo ""
echo "[11] Undo changes:"
echo "  git restore file.txt        # Discard unstaged changes"
echo "  git restore --staged file   # Unstage a file"
echo "  git revert HEAD             # Revert last commit (safe)"
echo "  git reset --soft HEAD~1     # Undo last commit, keep changes"
echo "  git reset --hard HEAD~1     # Undo last commit, discard changes"

echo ""
echo "[12] Tagging a release:"
echo "  git tag v1.0.0              # Lightweight tag"
echo "  git tag -a v1.0.0 -m 'Release 1.0.0'  # Annotated tag"
echo "  git push origin --tags      # Push tags to remote"

echo ""
echo "[13] Stashing work in progress:"
echo "  git stash                   # Save uncommitted work"
echo "  git stash list              # View stashes"
echo "  git stash pop               # Restore latest stash"
echo "  git stash drop              # Delete latest stash"

echo ""
echo "===== Git Basics Demo Complete ====="
