# Version Control with Git and GitHub

![Git](https://img.shields.io/badge/Tool-Git-orange)
![GitHub](https://img.shields.io/badge/Platform-GitHub-black)
![Level](https://img.shields.io/badge/Level-Beginner-green)
![Duration](https://img.shields.io/badge/Duration-3%20Days-blue)

## Overview
This repository documents my learning journey through **Git and GitHub** as part of the **DevOps / Cloud Computing Internship – Task 2**.

It covers:
- Initializing and cloning Git repositories
- Staging, committing, and tracking changes
- Branching and merging strategies
- Collaborating via GitHub (fork, pull requests, issues)
- Understanding version control in DevOps workflows

---

## 📁 Repository Structure

```
git-github-version-control/
├── scripts/                     # Shell scripts demonstrating Git workflows
│   ├── 01_git_basics.sh
│   ├── 02_branching_merging.sh
│   ├── 03_remote_github.sh
│   └── 04_collaboration_workflow.sh
├── docs/                        # Notes and documentation
│   ├── git_commands_cheatsheet.md
│   └── git_workflow_guide.md
├── branching/                   # Branching strategy examples
│   └── branching_strategy.md
├── collaboration/               # GitHub collaboration notes
│   └── github_workflow.md
└── README.md
```

---

## 🗂️ Topics Covered

### 1. Git Basics
- `git init`, `git clone`
- `git status`, `git add`, `git commit`
- `git log`, `git diff`
- `.gitignore` setup

### 2. Branching & Merging
- `git branch`, `git checkout`, `git switch`
- `git merge` and resolving conflicts
- `git rebase` basics
- Feature branch workflow

### 3. Remote & GitHub
- `git remote`, `git push`, `git pull`, `git fetch`
- SSH key setup for GitHub
- Managing remote repositories

### 4. Collaboration
- Forking repositories
- Pull Requests (PRs)
- Code reviews
- GitHub Issues and project boards

---

## 🚀 Quick Start

```bash
# Clone this repository
git clone https://github.com/username/git-github-version-control.git
cd git-github-version-control

# Make scripts executable
chmod +x scripts/*.sh

# Run scripts
./scripts/01_git_basics.sh
./scripts/02_branching_merging.sh
./scripts/03_remote_github.sh
./scripts/04_collaboration_workflow.sh
```

---

## 🌿 Branch Strategy Used

```
main          ← stable production branch
├── develop   ← integration branch
│   ├── feature/git-basics
│   ├── feature/branching
│   └── feature/github-collab
└── hotfix/   ← emergency fixes
```

---

## 🧠 Key Learnings
- Git tracks changes, not files — every commit is a snapshot
- Branches are lightweight and cheap; use them freely
- Always pull before pushing to avoid conflicts
- `.gitignore` keeps your repo clean from secrets and build files
- Pull Requests enable code review and team collaboration

---

## 📝 Challenges Faced
- Understanding the difference between `merge` and `rebase`
- Resolving merge conflicts for the first time
- Setting up SSH authentication with GitHub
- Keeping feature branches up to date with `main`

---

## 📚 References
- [Git Official Documentation](https://git-scm.com/doc)
- [GitHub Docs](https://docs.github.com)
- [Pro Git Book (free)](https://git-scm.com/book/en/v2)
- [Atlassian Git Tutorials](https://www.atlassian.com/git/tutorials)
