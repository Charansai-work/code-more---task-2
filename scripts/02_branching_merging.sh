#!/bin/bash
# ============================================================
# Script: 02_branching_merging.sh
# Description: Demonstrates Git branching and merging
# Author: Intern - DevOps Task 2
# ============================================================

echo "===== Branching & Merging Demo ====="

cd /tmp/git_demo 2>/dev/null || { mkdir -p /tmp/git_demo && cd /tmp/git_demo && git init && git commit --allow-empty -m "Initial commit"; }

echo ""
echo "[1] View existing branches:"
git branch -a

echo ""
echo "[2] Create and switch to a new branch:"
git checkout -b feature/add-scripts
echo "  # Modern syntax (Git 2.23+):"
echo "  git switch -c feature/add-scripts"
echo "  git switch main              # Switch back to main"

echo ""
echo "[3] Make changes on feature branch:"
mkdir -p scripts
echo "#!/bin/bash" > scripts/deploy.sh
echo "echo 'Deploying application...'" >> scripts/deploy.sh
chmod +x scripts/deploy.sh
git add scripts/deploy.sh
git commit -m "feat: Add deploy script"

echo ""
echo "[4] Create another branch from main:"
git checkout main 2>/dev/null || git checkout -b main
git checkout -b feature/add-docs
mkdir -p docs
echo "# Documentation" > docs/SETUP.md
git add docs/SETUP.md
git commit -m "docs: Add setup documentation"

echo ""
echo "[5] View branch graph:"
git log --oneline --graph --all

echo ""
echo "[6] Merge feature branch into main:"
git checkout main 2>/dev/null || true
echo "  git merge feature/add-scripts           # Fast-forward merge"
echo "  git merge --no-ff feature/add-scripts   # Always create merge commit"
echo "  git merge --squash feature/add-scripts  # Squash all commits into one"

echo ""
echo "[7] Handling merge conflicts:"
cat << 'CONFLICT_EXAMPLE'
  # When a conflict occurs, Git marks the file like this:
  <<<<<<< HEAD (current branch)
  echo "Version from main branch"
  =======
  echo "Version from feature branch"
  >>>>>>> feature/add-scripts

  # Steps to resolve:
  # 1. Open the file and edit it to keep desired changes
  # 2. Remove the conflict markers (<<<<<<<, =======, >>>>>>>)
  # 3. git add <resolved-file>
  # 4. git commit
CONFLICT_EXAMPLE

echo ""
echo "[8] Rebase a branch:"
echo "  git checkout feature/add-docs"
echo "  git rebase main              # Replay commits on top of main"
echo "  # Rebase keeps history linear vs merge creates a merge commit"

echo ""
echo "[9] Delete branches:"
echo "  git branch -d feature/add-scripts      # Delete merged branch"
echo "  git branch -D feature/add-scripts      # Force delete unmerged branch"
echo "  git push origin --delete feature/add-scripts  # Delete remote branch"

echo ""
echo "[10] Useful branch commands:"
echo "  git branch -v                # Show last commit on each branch"
echo "  git branch --merged          # Branches already merged to current"
echo "  git branch --no-merged       # Branches not yet merged"
echo "  git branch -m old new        # Rename a branch"

echo ""
echo "===== Branching & Merging Demo Complete ====="
