# Git Workflow Guide

## How Git Works Internally

```
Working Directory  -->  Staging Area (Index)  -->  Local Repo  -->  Remote Repo
      |                        |                       |                |
  (edit files)            git add .              git commit        git push
                                                                   git pull <--
```

### The Three States of Git
1. **Modified** – You've changed a file but haven't staged it
2. **Staged** – You've marked a modified file to go into the next commit
3. **Committed** – Data is safely stored in your local repository

---

## Common Git Workflows

### 1. Centralized Workflow
Everyone pushes directly to `main`. Simple but risky for teams.

```
[Dev A] --> push --> main <-- push <-- [Dev B]
```

### 2. Feature Branch Workflow (Recommended)
Each feature lives in its own branch. Merged via Pull Request.

```
main
 └── feature/login
 └── feature/dashboard
 └── bugfix/null-pointer
```

### 3. Gitflow Workflow
Strict branching model with `main`, `develop`, `feature/*`, `release/*`, `hotfix/*`.

```
main (production releases)
  └── develop (integration)
        ├── feature/new-ui
        ├── feature/api-v2
        └── release/1.2.0
              └── hotfix/critical-bug
```

### 4. Trunk-Based Development (DevOps/CI-CD Friendly)
Short-lived branches, frequent merges to `main`, feature flags for incomplete work.

```
main  <--  feature (lives < 2 days)  -->  merged back frequently
```

---

## Pull Request Best Practices

1. **Keep PRs small** – Aim for < 400 lines changed
2. **Write a clear title** – Use conventional commit format
3. **Add description** – What changed? Why? How to test?
4. **Link issues** – `Closes #42` auto-closes the issue on merge
5. **Request specific reviewers** – Don't blast the whole team
6. **Respond to feedback quickly** – Keep the PR moving

### Good PR Description Template
```markdown
## What changed
Brief explanation of the change.

## Why
Context or issue this fixes.

## How to test
1. Check out the branch
2. Run `./scripts/test.sh`
3. Verify XYZ behavior

## Screenshots (if UI change)

Closes #42
```

---

## Resolving Merge Conflicts

```bash
# Step 1: Attempt merge
git merge feature/login

# Step 2: Git reports conflicts
# CONFLICT (content): Merge conflict in src/auth.sh

# Step 3: Open conflicted file - you'll see:
<<<<<<< HEAD
  echo "Current branch version"
=======
  echo "Feature branch version"
>>>>>>> feature/login

# Step 4: Edit file to keep what you want, remove markers

# Step 5: Mark as resolved
git add src/auth.sh

# Step 6: Complete the merge
git commit -m "Merge feature/login: resolve auth conflict"
```

---

## Git Best Practices for DevOps

- **Commit often, push regularly** – Small commits are easier to review and revert
- **Never force push to main** – Use `--force-with-lease` on feature branches only
- **Store secrets in .gitignore** – Never commit `.env`, keys, or passwords
- **Use signed commits** – `git config --global commit.gpgsign true`
- **Tag your releases** – `git tag -a v1.0.0 -m "Production release"`
- **Write meaningful commit messages** – Future you will thank you
- **Automate with hooks** – pre-commit linting, commit-msg validation
