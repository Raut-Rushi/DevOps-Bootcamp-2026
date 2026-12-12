# Day 31 — Environment Setup Guide

## 1. Required Software

Install the following tools:

| Software | Purpose |
|---|---|
| Windows 10/11 (64-bit) | Host operating system |
| WSL 2 | Run Linux on Windows |
| Ubuntu | Linux development environment |
| Visual Studio Code | Code editor |
| Git | Version control |
| Docker Desktop | Containerization platform |
| Docker Compose | Manage multi-container applications |

## 2. Installation and Setup

### Step 1: Install WSL 2

Open PowerShell as Administrator:

```powershell
wsl --install
```

Restart your computer and open Ubuntu.

Create your Linux username and password.

### Step 2: Update Ubuntu

Run inside Ubuntu:

```bash
sudo apt update
sudo apt upgrade -y
```

Install essential tools:

```bash
sudo apt install git curl wget unzip nano -y
```

### Step 3: Install Visual Studio Code

1. Install Visual Studio Code on Windows.
2. Open Extensions.
3. Install **WSL** by Microsoft.
4. Open Ubuntu terminal and run:

```bash
code .
```

### Step 4: Install Docker Desktop

1. Download Docker Desktop for Windows — AMD64 for standard Intel/AMD computers.
2. Select the WSL 2 backend during installation, if prompted.
3. Start Docker Desktop.
4. Open Settings → Resources → WSL Integration.
5. Enable integration with Ubuntu.
6. Apply changes and restart Docker Desktop if required.

**Important:** When using Docker Desktop with WSL integration, do not separately install Docker Engine inside Ubuntu.

## 3. Verify Installation

Run these commands inside Ubuntu:

```bash
git --version
docker --version
docker compose version
docker info
```

Test Docker:

```bash
docker run hello-world
```

Expected result:

```text
Hello from Docker!
This message shows that your installation appears to be working correctly.
```

## 4. Clone the Bootcamp Repository

If you are starting fresh:

```bash
mkdir -p ~/projects
cd ~/projects
git clone https://github.com/Raut-Rushi/DevOps-Bootcamp-2026.git
cd DevOps-Bootcamp-2026
code .
```

If you already cloned the repository, simply open that existing directory. Do not clone it again.

## 5. System Requirements

- 64-bit Windows computer.
- Hardware virtualization enabled.
- WSL 2 installed.
- Docker Desktop installed and running.
- Internet connection to download Docker images.
- Sufficient free disk space for images and containers.

## 6. Important Notes

- Use Ubuntu terminal in VS Code for Linux and Docker practicals.
- Keep your bootcamp repository in Ubuntu's Linux filesystem, such as `~/projects/`.
- Start Docker Desktop before running Docker commands.
- Never upload passwords, API keys, access tokens or other secrets to GitHub.

**Environment Setup Completed — Ready for Day 31 Docker Practical Lab.**