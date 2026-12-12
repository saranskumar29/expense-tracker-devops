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

# Spring Boot

## What is Spring Boot?

Spring Boot is a framework for building Java applications.

Benefits:

- Embedded Server
- Auto Configuration
- Faster Development
- Production Ready

---

## What is pom.xml?

Project Object Model (POM)

Purpose:

- Dependency Management
- Build Configuration
- Plugins
- Project Metadata

---

## Maven Build Lifecycle

Source Code
     ↓
mvn compile
     ↓
mvn test
     ↓
mvn package
     ↓
app.jar

app.jar is the deployable artifact.

# First Spring Boot Run

Command:

```bash
mvn spring-boot:run
```

What happened?

1. Maven read pom.xml
2. Dependencies were loaded
3. Java code was compiled
4. Spring Boot started
5. Embedded Tomcat started
6. Application became available on port 8080

Output:

```text
Tomcat started on port(s): 8080
Started ExpenseTrackerApplication
```

Spring Boot includes an embedded web server (Tomcat), so no separate application server installation is required.

# First REST API

Endpoint:

GET /health

Response:

Application Running

Purpose:

- Verify application is running
- Health checks
- Monitoring
- Kubernetes probes

---

# Maven Package

Command:

```bash
mvn clean package
```

Output:

```text
target/
└── expense-tracker-0.0.1-SNAPSHOT.jar
```

JAR = Java Archive

Contains:

- Application code
- Dependencies
- Configuration

Deployment Flow:

Source Code
    ↓
Maven
    ↓
JAR
    ↓
Docker
    ↓
Kubernetes

# Dockerfile

Purpose:
Convert application into a container image.

Build Flow:

Source Code
     ↓
Maven
     ↓
JAR
     ↓
Docker Build
     ↓
Docker Image
     ↓
Docker Container

Important Commands:

Build Image

```bash
docker build -t expense-tracker:1.0 .
```

Run Container

```bash
docker run -p 8080:8080 expense-tracker:1.0
```

# Dockerfile

A Dockerfile is a text file containing instructions to build a Docker image.

Dockerfile → Docker Image → Docker Container

No file extension is used.

Example:

Dockerfile


# Docker Components

Docker CLI
- Accepts commands

Docker Engine
- Executes commands
- Creates containers
- Builds images

Verify Docker:

```bash
docker version
```

If only Client is available:

Docker Desktop may not be running.



# Continuous Integration (CI)

CI automatically validates code changes.

Workflow:

Code Push
    ↓
GitHub Actions
    ↓
Build
    ↓
Test
    ↓
Result

Benefits:

- Early error detection
- Consistent builds
- Automated validation


# First CI Pipeline

Workflow:

Developer Pushes Code
          ↓
GitHub
          ↓
GitHub Actions
          ↓
Ubuntu Runner
          ↓
Install Java
          ↓
Maven Build
          ↓
Success/Failure

Benefits:

- Automatic validation
- Consistent builds
- Early bug detection
- Foundation for CD

Build File:

.github/workflows/build.yml

Trigger:

Push to main branch


# PostgreSQL Integration

Architecture:

Controller
     ↓
Service
     ↓
Repository
     ↓
PostgreSQL

Technologies:

- Spring Data JPA
- Hibernate
- PostgreSQL

Concepts Learned:

- Entity
- Repository
- Dependency Injection
- Persistence
- Automatic Table Creation

Annotations:

@Entity
@Id
@GeneratedValue

Database Verification:

select * from expense;