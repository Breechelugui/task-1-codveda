# Task 1 — Full-Stack Development Environment Setup

## 1. Run the Setup Script

```bash
chmod +x setup.sh
./setup.sh
```

Installs: **Node.js (LTS)**, **npm**, **Yarn**, **Git**, **MongoDB 7.0**

---

## 2. Verify Installations

```bash
node -v
npm -v
yarn -v
git --version
mongod --version
npm run check
```

---

## 3. Git — Initial Configuration

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
```

---

## 4. GitHub Repository Setup

```bash
# Initialize local repo
git init
git add .
git commit -m "initial commit"

# Link to GitHub (create repo on github.com first)
git remote add origin https://github.com/<username>/<repo>.git
git push -u origin main
```

---

## 5. Essential Git Commands

| Command | Description |
|---|---|
| `git status` | Show working tree status |
| `git add <file>` | Stage a file |
| `git commit -m "msg"` | Commit staged changes |
| `git pull` | Fetch and merge from remote |
| `git push` | Push commits to remote |
| `git branch <name>` | Create a new branch |
| `git checkout <name>` | Switch to a branch |
| `git merge <name>` | Merge branch into current |
| `git log --oneline` | Compact commit history |
| `git clone <url>` | Clone a remote repository |

---

## 6. MongoDB — Basic Usage

```bash
# Start / stop service
sudo systemctl start mongod
sudo systemctl stop mongod

# Open MongoDB shell
mongosh

# Inside mongosh
show dbs
use mydb
db.users.insertOne({ name: "Alice" })
db.users.find()
```

---

## 7. Essential Terminal Commands

| Command | Description |
|---|---|
| `pwd` | Print current directory |
| `ls -la` | List files with details |
| `cd <dir>` | Change directory |
| `mkdir <dir>` | Create directory |
| `rm -rf <dir>` | Remove directory/file |
| `cp <src> <dst>` | Copy file |
| `mv <src> <dst>` | Move / rename file |
| `cat <file>` | Print file contents |
| `grep "text" <file>` | Search text in file |
| `chmod +x <file>` | Make file executable |
| `sudo <command>` | Run as superuser |
| `clear` | Clear terminal screen |

---

## 8. VS Code — Recommended Extensions

Install via terminal:

```bash
code --install-extension dbaeumer.vscode-eslint
code --install-extension esbenp.prettier-vscode
code --install-extension mongodb.mongodb-vscode
code --install-extension eamodio.gitlens
```
