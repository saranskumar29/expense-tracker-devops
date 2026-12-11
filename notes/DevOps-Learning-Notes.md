# DevOps Learning Journal

Day 1:
Environment setup completed.

Installed:
- Git
- Java 17
- Maven
- Docker
- VS Code

# Git Workflow

Working Directory
        ↓
git add
        ↓
Staging Area
        ↓
git commit
        ↓
Local Repository
        ↓
git push
        ↓
GitHub Repository

## Important Commands

Check Changes

```bash
git status
```

Stage Files

```bash
git add .
```

Commit Files

```bash
git commit -m "message"
```

Push to GitHub

```bash
git push origin main
```

## Git Configuration

Git requires author information for commits.

Set Name:

```bash
git config --global user.name "Your Name"
```

Set Email:

```bash
git config --global user.email "your@email.com"
```

Verify:

```bash
git config --global --list
```

Why?

Every commit contains:

- Author Name
- Author Email
- Timestamp
- Commit Message

Create File
    ↓
git add
    ↓
git commit
    ↓
git push
    ↓
GitHub ✅

# Git Authentication

## Why Authentication Is Required

GitHub must verify who is attempting to push code.

Without authentication:

❌ Anyone could modify repositories.

## Authentication Methods

- Browser Sign-In
- Personal Access Token (PAT)
- SSH Keys

For learning:
Browser Sign-In is simplest.

## Push Workflow

Local Repository
       ↓
git push
       ↓
GitHub Authentication
       ↓
Permission Validation
       ↓
Remote Repository Updated