#!/bin/bash
# ============================================================
# Script: 04_collaboration_workflow.sh
# Description: Team collaboration with Git and GitHub
# Author: Intern - DevOps Task 2
# ============================================================

echo "===== Collaboration Workflow Demo ====="

echo ""
echo "[1] Fork & Clone Workflow (Open Source Contribution):"
echo ""
echo "  Step 1: Fork the repo on GitHub (click 'Fork' button)"
echo "  Step 2: Clone YOUR fork"
echo "    git clone git@github.com:YOUR_USERNAME/repo.git"
echo ""
echo "  Step 3: Add upstream remote"
echo "    git remote add upstream git@github.com:ORIGINAL_OWNER/repo.git"
echo ""
echo "  Step 4: Create a feature branch"
echo "    git checkout -b feature/my-contribution"
echo ""
echo "  Step 5: Make changes, commit, push"
echo "    git add ."
echo "    git commit -m 'feat: describe your change'"
echo "    git push origin feature/my-contribution"
echo ""
echo "  Step 6: Open a Pull Request on GitHub"
echo "    -> Compare: feature/my-contribution -> base: main"
echo "    -> Add title, description, reviewer"
echo ""
echo "  Step 7: Address review comments, push more commits"
echo "  Step 8: Maintainer merges the PR"

echo ""
echo "[2] Feature Branch Workflow (Team Projects):"
echo ""
echo "  # Everyone clones the same repo"
echo "  git clone git@github.com:team/project.git"
echo ""
echo "  # Developer creates feature branch"
echo "  git checkout -b feature/login-page"
echo ""
echo "  # Work, commit regularly"
echo "  git add ."
echo "  git commit -m 'feat: Add login form UI'"
echo "  git commit -m 'feat: Add authentication logic'"
echo ""
echo "  # Stay in sync with main"
echo "  git fetch origin"
echo "  git rebase origin/main"
echo ""
echo "  # Push and open PR"
echo "  git push origin feature/login-page"
echo "  # Open PR on GitHub for code review"

echo ""
echo "[3] Git Commit Message Best Practices:"
cat << 'COMMIT_MSG'
  Format: <type>(<scope>): <short summary>

  Types:
    feat     - New feature
    fix      - Bug fix
    docs     - Documentation changes
    style    - Formatting (no logic change)
    refactor - Code restructure (no feature/fix)
    test     - Adding or updating tests
    chore    - Build process, CI, dependencies

  Examples:
    feat(auth): Add JWT token validation
    fix(api): Handle null response from user endpoint
    docs(readme): Update installation instructions
    chore(deps): Upgrade axios to 1.6.0
COMMIT_MSG

echo ""
echo "[4] .gitignore Best Practices:"
cat << 'GITIGNORE'
  # Common entries for DevOps/cloud projects:

  # Environment & secrets
  .env
  .env.*
  *.pem
  *.key
  secrets/

  # Dependency directories
  node_modules/
  vendor/
  __pycache__/
  *.pyc

  # Build artifacts
  dist/
  build/
  *.o
  *.so

  # Logs
  *.log
  logs/

  # OS files
  .DS_Store
  Thumbs.db

  # IDE files
  .vscode/
  .idea/
  *.swp

  # Terraform state (use remote state instead)
  *.tfstate
  *.tfstate.backup
  .terraform/
GITIGNORE

echo ""
echo "[5] Useful Git aliases (add to ~/.gitconfig):"
cat << 'ALIASES'
  [alias]
    st   = status
    co   = checkout
    br   = branch
    ci   = commit
    lg   = log --oneline --graph --all --decorate
    undo = reset --soft HEAD~1
    unstage = restore --staged
    last = log -1 HEAD
    aliases = config --get-regexp alias
ALIASES

echo ""
echo "[6] Git hooks for automation:"
echo "  Location: .git/hooks/"
echo ""
echo "  pre-commit    -> Run linting/tests before each commit"
echo "  commit-msg    -> Enforce commit message format"
echo "  pre-push      -> Run tests before pushing"
echo ""
echo "  Example pre-commit hook:"
echo "    #!/bin/bash"
echo "    npm run lint || exit 1    # Block commit if lint fails"

echo ""
echo "===== Collaboration Workflow Demo Complete ====="
