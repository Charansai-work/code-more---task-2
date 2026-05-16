# Branching Strategy

## Branch Naming Conventions

| Type | Pattern | Example |
|------|---------|---------|
| Feature | `feature/<short-desc>` | `feature/user-authentication` |
| Bug Fix | `bugfix/<short-desc>` | `bugfix/login-null-pointer` |
| Hotfix | `hotfix/<short-desc>` | `hotfix/critical-db-crash` |
| Release | `release/<version>` | `release/2.1.0` |
| Docs | `docs/<short-desc>` | `docs/update-readme` |
| Chore | `chore/<short-desc>` | `chore/upgrade-dependencies` |

---

## Branch Lifecycle

```bash
# 1. Always branch from an up-to-date main
git checkout main
git pull origin main
git checkout -b feature/my-feature

# 2. Make commits as you work
git add .
git commit -m "feat: implement core logic"
git commit -m "test: add unit tests"

# 3. Keep branch up to date with main
git fetch origin
git rebase origin/main

# 4. Push and open PR
git push origin feature/my-feature
# Open Pull Request on GitHub

# 5. After PR is merged, clean up
git checkout main
git pull origin main
git branch -d feature/my-feature
git push origin --delete feature/my-feature
```

---

## Branch Protection Rules (GitHub Settings)

Recommended rules for the `main` branch:

- Require pull request reviews before merging (minimum 1)
- Require status checks to pass before merging
- Require branches to be up to date before merging
- Restrict who can push to matching branches
- Do not allow force pushes
- Do not allow deletions

---

## Gitflow in Practice

```
           feature/login ──────────────────────────────────┐
          /                                                  \
develop ──────────────────────────────────────────────────── merge ──>
          \                                                  /
           feature/dashboard ───────────────────────────────

(when ready for release)
develop ──> release/1.0.0 ──> (QA testing) ──> main + tag v1.0.0
                                              ──> merge back to develop

(emergency bug in production)
main ──> hotfix/crash-fix ──> main + tag v1.0.1
                           ──> merge back to develop
```

---

## Commit History Goals

**Goal: Linear, readable history**

```
* a1b2c3d (HEAD -> main) feat: Add CI/CD pipeline
* d4e5f6a feat: Add Dockerfile
* g7h8i9b fix: Correct nginx config port
* j1k2l3m docs: Update README with setup steps
* n4o5p6q feat: Initialize project structure
```

**Avoid: Messy merge-heavy history**

```
*   Merge branch 'feature/x' into main
|\
| * Fix typo
| * Fix another typo
| * WIP
| * stuff
|/
*   Merge branch 'feature/y' into main
```

Use `git rebase -i` to clean up commits before merging.
