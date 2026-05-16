# Git Commands Cheatsheet

> Quick reference for all essential Git commands – DevOps Task 2

---

## Setup & Config

| Command | Description |
|--------|-------------|
| `git config --global user.name "Name"` | Set username |
| `git config --global user.email "email"` | Set email |
| `git config --list` | View all config |
| `git config --global core.editor vim` | Set default editor |

---

## Repository Setup

| Command | Description |
|--------|-------------|
| `git init` | Initialize a new local repo |
| `git clone <url>` | Clone a remote repo |
| `git clone <url> <dir>` | Clone into a specific folder |

---

## Staging & Committing

| Command | Description |
|--------|-------------|
| `git status` | Show working tree status |
| `git add <file>` | Stage a specific file |
| `git add .` | Stage all changes |
| `git add -p` | Interactively stage chunks |
| `git commit -m "msg"` | Commit with message |
| `git commit --amend` | Modify last commit |
| `git diff` | Show unstaged changes |
| `git diff --staged` | Show staged changes |

---

## History

| Command | Description |
|--------|-------------|
| `git log` | Full commit history |
| `git log --oneline` | Compact one-line history |
| `git log --oneline --graph --all` | Visual branch graph |
| `git show <commit>` | Show a specific commit |
| `git blame <file>` | Who changed each line |

---

## Undoing Changes

| Command | Description |
|--------|-------------|
| `git restore <file>` | Discard unstaged changes |
| `git restore --staged <file>` | Unstage a file |
| `git revert HEAD` | Revert last commit (safe) |
| `git reset --soft HEAD~1` | Undo commit, keep staged |
| `git reset --hard HEAD~1` | Undo commit, discard all |
| `git stash` | Stash current work |
| `git stash pop` | Restore latest stash |
| `git stash list` | View all stashes |

---

## Branching

| Command | Description |
|--------|-------------|
| `git branch` | List local branches |
| `git branch -a` | List all branches |
| `git branch <name>` | Create a branch |
| `git checkout <branch>` | Switch to branch |
| `git checkout -b <branch>` | Create and switch |
| `git switch <branch>` | Switch (modern syntax) |
| `git switch -c <branch>` | Create and switch (modern) |
| `git branch -d <branch>` | Delete merged branch |
| `git branch -D <branch>` | Force delete branch |
| `git branch -m old new` | Rename branch |

---

## Merging & Rebasing

| Command | Description |
|--------|-------------|
| `git merge <branch>` | Merge branch into current |
| `git merge --no-ff <branch>` | Merge with merge commit |
| `git merge --squash <branch>` | Squash into one commit |
| `git rebase <branch>` | Rebase onto branch |
| `git rebase -i HEAD~3` | Interactive rebase (last 3) |
| `git cherry-pick <commit>` | Apply a specific commit |

---

## Remote Repositories

| Command | Description |
|--------|-------------|
| `git remote -v` | List remotes |
| `git remote add origin <url>` | Add remote |
| `git remote remove origin` | Remove remote |
| `git fetch origin` | Download remote (no merge) |
| `git pull origin main` | Fetch + merge |
| `git pull --rebase origin main` | Fetch + rebase |
| `git push origin <branch>` | Push branch |
| `git push -u origin main` | Push + set upstream |
| `git push --force-with-lease` | Safe force push |
| `git push origin --delete <branch>` | Delete remote branch |

---

## Tags

| Command | Description |
|--------|-------------|
| `git tag` | List tags |
| `git tag v1.0.0` | Create lightweight tag |
| `git tag -a v1.0.0 -m "msg"` | Create annotated tag |
| `git push origin --tags` | Push all tags |
| `git tag -d v1.0.0` | Delete local tag |

---

## Useful Shortcuts

```bash
# View compact branch history
git log --oneline --graph --all --decorate

# Show what changed in last commit
git show HEAD

# Search commit messages
git log --grep="feat"

# Find who broke something
git bisect start
git bisect bad          # Current commit is bad
git bisect good v1.0    # Last known good tag

# Clean untracked files
git clean -fd
```
