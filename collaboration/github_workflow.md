# GitHub Collaboration Workflow

## GitHub Features Overview

| Feature | Purpose |
|---------|---------|
| **Issues** | Track bugs, tasks, and feature requests |
| **Pull Requests** | Propose and review code changes |
| **Actions** | CI/CD automation pipelines |
| **Projects** | Kanban-style project management |
| **Wiki** | Documentation pages |
| **Releases** | Versioned software releases with changelogs |
| **Discussions** | Community Q&A and announcements |

---

## Issues Best Practices

### Creating a Good Issue
```markdown
## Bug Report

**Describe the bug**
A clear description of what the bug is.

**Steps to Reproduce**
1. Go to '...'
2. Click on '...'
3. See error

**Expected behavior**
What you expected to happen.

**Actual behavior**
What actually happened.

**Environment**
- OS: Ubuntu 22.04
- Version: v1.2.3
```

### Issue Labels
- `bug` – Something isn't working
- `enhancement` – New feature request
- `documentation` – Docs improvements
- `good first issue` – Good for newcomers
- `help wanted` – Extra attention needed
- `wontfix` – Won't be addressed

---

## Pull Request Workflow

```
1. Fork or branch
        |
        v
2. Make changes + commits
        |
        v
3. Push to GitHub
        |
        v
4. Open Pull Request
        |
        v
5. CI checks run automatically (GitHub Actions)
        |
        v
6. Code review by teammates
        |
        v
7. Address feedback (push more commits to same branch)
        |
        v
8. Approved -> Merge (Squash / Merge commit / Rebase)
        |
        v
9. Delete branch, close linked issue
```

---

## GitHub Actions – Basic CI Pipeline

```yaml
# .github/workflows/ci.yml
name: CI Pipeline

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Set up environment
        run: |
          sudo apt update
          sudo apt install -y shellcheck

      - name: Lint shell scripts
        run: shellcheck scripts/*.sh

      - name: Run tests
        run: bash scripts/run_tests.sh
```

---

## Useful GitHub Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `T` | File search in repository |
| `G + C` | Go to Code tab |
| `G + I` | Go to Issues tab |
| `G + P` | Go to Pull Requests tab |
| `G + A` | Go to Actions tab |
| `/` | Focus search bar |
| `?` | Show all shortcuts |

---

## GitHub CLI Cheatsheet

```bash
# Auth
gh auth login

# Repos
gh repo create my-repo --public --clone
gh repo clone username/repo
gh repo fork username/repo

# Issues
gh issue list
gh issue create --title "Bug: login fails" --body "Details..."
gh issue view 42
gh issue close 42

# Pull Requests
gh pr list
gh pr create --title "feat: add login" --body "Implements auth"
gh pr view 15
gh pr checkout 15      # Check out a PR locally
gh pr merge 15 --squash

# Actions
gh run list
gh run view 123456
gh workflow list
```
