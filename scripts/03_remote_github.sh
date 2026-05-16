#!/bin/bash
# ============================================================
# Script: 03_remote_github.sh
# Description: Working with remote repositories and GitHub
# Author: Intern - DevOps Task 2
# ============================================================

echo "===== Remote Repositories & GitHub Demo ====="

echo ""
echo "[1] Generate SSH key for GitHub (do once):"
echo "  ssh-keygen -t ed25519 -C 'your_email@example.com'"
echo "  # Press Enter to accept defaults"
echo "  cat ~/.ssh/id_ed25519.pub    # Copy this key"
echo "  # Go to GitHub -> Settings -> SSH Keys -> New SSH Key -> Paste"

echo ""
echo "[2] Test SSH connection to GitHub:"
echo "  ssh -T git@github.com"
echo "  # Expected: Hi username! You've successfully authenticated..."

echo ""
echo "[3] Clone a repository:"
echo "  git clone https://github.com/username/repo.git        # HTTPS"
echo "  git clone git@github.com:username/repo.git            # SSH (recommended)"
echo "  git clone git@github.com:username/repo.git mydir      # Clone into custom folder"
echo "  git clone --depth 1 git@github.com:username/repo.git  # Shallow clone"

echo ""
echo "[4] Add a remote to existing local repo:"
echo "  git remote add origin git@github.com:username/repo.git"
echo "  git remote -v                # View remotes"
echo "  git remote rename origin upstream"
echo "  git remote remove origin"

echo ""
echo "[5] Push local changes to GitHub:"
echo "  git push origin main                    # Push main branch"
echo "  git push -u origin main                 # Set upstream and push"
echo "  git push origin feature/my-feature      # Push a feature branch"
echo "  git push origin --all                   # Push all branches"
echo "  git push origin --tags                  # Push all tags"

echo ""
echo "[6] Fetch and pull from remote:"
echo "  git fetch origin             # Download remote changes (don't merge)"
echo "  git fetch --all              # Fetch from all remotes"
echo "  git pull origin main         # Fetch + merge (= fetch + merge)"
echo "  git pull --rebase origin main  # Fetch + rebase (cleaner history)"

echo ""
echo "[7] Inspect remote branches:"
echo "  git branch -r                # List remote branches"
echo "  git branch -a                # List all (local + remote)"
echo "  git checkout -t origin/feature/x  # Track a remote branch locally"

echo ""
echo "[8] Common GitHub workflows:"
echo ""
echo "  -- Push a new repo to GitHub --"
echo "  git init"
echo "  git add ."
echo "  git commit -m 'Initial commit'"
echo "  git remote add origin git@github.com:username/repo.git"
echo "  git branch -M main"
echo "  git push -u origin main"
echo ""
echo "  -- Sync forked repo with upstream --"
echo "  git remote add upstream git@github.com:original/repo.git"
echo "  git fetch upstream"
echo "  git checkout main"
echo "  git merge upstream/main"
echo "  git push origin main"

echo ""
echo "[9] GitHub CLI (gh) quick commands:"
echo "  gh repo create my-repo --public"
echo "  gh pr create --title 'Feature' --body 'Description'"
echo "  gh pr list"
echo "  gh pr merge 42"
echo "  gh issue create --title 'Bug' --body 'Details'"
echo "  gh repo clone username/repo"

echo ""
echo "===== Remote & GitHub Demo Complete ====="
