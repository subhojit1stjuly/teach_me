# Teach Me - Git Submodule Usage Guide

## 🎯 Strategy: Reusable Learning System

Make teach_me a **Git submodule** that can be added to any project and inject agents dynamically.

---

## 📦 Setup: Prepare teach_me as a Submodule Source

### Step 1: Push teach_me to GitHub

```bash
cd D:\Projects\ShowCase\agentAi\teach_me

# Initialize if needed
git init
git add .
git commit -m "Initial commit: Teach Me learning system"

# Create GitHub repo (via gh cli or web)
gh repo create teach-me-system --public --source=. --remote=origin --push

# Or add remote manually
git remote add origin https://github.com/YOUR_USERNAME/teach-me-system.git
git branch -M main
git push -u origin main
```

---

## 🚀 Usage: Add to Any Project

### Method 1: As Git Submodule (Recommended)

#### Add teach_me to CS_AI_Study

```bash
cd D:\Projects\CS_AI_Study

# Remove existing .teach and skills if copied
rm -rf .teach skills

# Add as submodule
git submodule add https://github.com/YOUR_USERNAME/teach-me-system.git teach-me-system

# Inject agents
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1 -Method symlink

# Or copy skills too
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1 -Method symlink -IncludeSkills
```

**Result**:
```
CS_AI_Study/
├── .github/agents/              # Symlinked agents ✅
│   ├── teachme.*.agent.md → teach-me-system/.teach/agents/
├── teach-me-system/             # Git submodule ✅
│   ├── .teach/
│   ├── skills/
│   └── ... (entire teach_me system)
├── algorithms/
└── ... (your project files)
```

#### Benefits of Symlinks
- ✅ Any updates to teach_me automatically available
- ✅ No duplicate files
- ✅ Version controlled via submodule

---

### Method 2: Copy Method (Simpler, No Admin Required)

```powershell
cd D:\Projects\CS_AI_Study

# Add as submodule
git submodule add https://github.com/YOUR_USERNAME/teach-me-system.git teach-me-system

# Copy agents (doesn't require admin privileges)
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1 -Method copy
```

**When to use**:
- Don't have admin privileges (symlinks require it on Windows)
- Want static copy (won't auto-update)
- Simpler git status

---

### Method 3: Add to Multiple Projects

```bash
# Project 1: Web Dev Learning
cd D:\Projects\WebDevLearning
git submodule add https://github.com/YOUR_USERNAME/teach-me-system.git teach-me-system
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1

# Project 2: ML Study
cd D:\Projects\MLStudy
git submodule add https://github.com/YOUR_USERNAME/teach-me-system.git teach-me-system
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1 -IncludeSkills

# Project 3: System Design Practice
cd D:\Projects\SystemDesign
git submodule add https://github.com/YOUR_USERNAME/teach-me-system.git teach-me-system
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1
```

---

## 🔄 Workflow: Using Submodule

### Clone Project with Submodule

```bash
# When someone clones your CS_AI_Study
git clone https://github.com/YOUR_USERNAME/CS_AI_Study.git
cd CS_AI_Study

# Initialize submodules
git submodule init
git submodule update

# Inject agents
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1
```

**Or all in one command**:
```bash
git clone --recurse-submodules https://github.com/YOUR_USERNAME/CS_AI_Study.git
cd CS_AI_Study
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1
```

---

### Update teach_me System

```bash
cd D:\Projects\CS_AI_Study

# Pull latest teach_me updates
cd teach-me-system
git pull origin main
cd ..

# Re-inject agents (if using copy method)
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1 -Method copy

# Commit submodule update
git add teach-me-system
git commit -m "Update teach_me system to latest version"
```

**Note**: Symlinks auto-update, no need to re-inject!

---

## 🎯 Comparison: Submodule vs Copy

| Aspect | Submodule + Symlink | Submodule + Copy | Direct Copy (Current) |
|--------|---------------------|------------------|----------------------|
| **Setup Complexity** | Medium | Easy | Easy |
| **Admin Required** | Yes (symlinks) | No | No |
| **Auto-updates** | Yes ✅ | No | No |
| **Version Control** | Submodule ref | Submodule ref | Full copy |
| **Disk Usage** | Minimal | Low | High |
| **Multiple Projects** | Perfect ✅ | Good | Duplicate work |
| **Git Status Clean** | Yes ✅ | Yes | Cluttered |

---

## 📝 Complete Example: CS_AI_Study Setup

### Recommended Approach (Submodule + Symlink)

```bash
# 1. Push teach_me to GitHub (one-time)
cd D:\Projects\ShowCase\agentAi\teach_me
gh repo create teach-me-system --public --source=. --remote=origin --push

# 2. Clean up CS_AI_Study (remove copied files)
cd D:\Projects\CS_AI_Study
git rm -rf .teach skills  # If already committed
# Or just: rm -rf .teach skills

# 3. Add as submodule
git submodule add https://github.com/YOUR_USERNAME/teach-me-system.git teach-me-system

# 4. Inject agents (run as Administrator for symlinks)
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1 -Method symlink

# 5. Optionally create skills symlink too
New-Item -ItemType SymbolicLink -Path ".\skills" -Target ".\teach-me-system\skills"

# 6. Commit
git add .gitmodules teach-me-system .github/agents
git commit -m "Add teach_me as submodule with symlinked agents"
git push
```

---

## 🛠️ Inject Script Usage

### Basic Usage

```powershell
# From teach_me directory - inject into current directory
cd D:\Projects\MyProject
D:\Projects\ShowCase\agentAi\teach_me\.teach\scripts\powershell\inject-agents.ps1

# Or specify target
.\inject-agents.ps1 -TargetProject "D:\Projects\AnotherProject"
```

### Advanced Options

```powershell
# Use symlinks (default, requires admin)
.\inject-agents.ps1 -Method symlink

# Use copies (no admin required)
.\inject-agents.ps1 -Method copy

# Use hardlinks (alternative to symlinks)
.\inject-agents.ps1 -Method hardlink

# Include skills directory
.\inject-agents.ps1 -IncludeSkills

# All options
.\inject-agents.ps1 -TargetProject "D:\MyProject" -Method symlink -IncludeSkills
```

---

## 🎓 Real-World Examples

### Example 1: Interview Prep Repository (Your CS_AI_Study)

```bash
CS_AI_Study/
├── .github/agents/                    # Symlinked teach_me agents
│   └── teachme.*.agent.md → teach-me-system/.teach/agents/
├── teach-me-system/                   # Submodule
│   ├── .teach/
│   └── skills/ (14 competitive coding skills)
├── skills → teach-me-system/skills    # Symlink to skills
├── algorithms/                        # Your LeetCode solutions
├── ml/, ai/, system-design/           # Study areas
└── MASTER_ROADMAP.md
```

**Workflow**:
- Study using teach_me agents (`/teachme.learn`)
- Practice in algorithms/
- All teach_me updates via `git submodule update`

---

### Example 2: Team Learning Project

```bash
# Each team member clones with submodule
git clone --recurse-submodules https://github.com/team/learning-project.git
cd learning-project
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1

# Everyone uses same teach_me version
# Individual progress in separate branches
git checkout -b john-progress
```

---

### Example 3: Multiple Learning Repos

```bash
# Use teach_me across different learning areas
Projects/
├── CompetitiveCoding/
│   └── teach-me-system/          # Submodule → shared teach_me
├── WebDevelopment/
│   └── teach-me-system/          # Submodule → shared teach_me
└── MachineLearning/
    └── teach-me-system/          # Submodule → shared teach_me

# Update teach_me once, affects all projects
cd teach-me-system
git pull
```

---

## 🚀 Quick Start Commands

### Initial Setup (One-Time)

```bash
# 1. Make teach_me available as submodule source
cd D:\Projects\ShowCase\agentAi\teach_me
git remote add origin https://github.com/YOUR_USERNAME/teach-me-system.git
git push -u origin main
```

### Add to Any Project

```bash
# Method A: Submodule + Symlink (Best)
cd D:\Projects\YourProject
git submodule add https://github.com/YOUR_USERNAME/teach-me-system.git teach-me-system
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1

# Method B: Submodule + Copy (Simpler)
cd D:\Projects\YourProject
git submodule add https://github.com/YOUR_USERNAME/teach-me-system.git teach-me-system
.\teach-me-system\.teach\scripts\powershell\inject-agents.ps1 -Method copy
```

### Use teach_me

```bash
# Open project
code D:\Projects\YourProject

# In Copilot Chat
/teachme.philosophy
/teachme.assess
/teachme.roadmap
/teachme.learn
```

---

## 💡 Pro Tips

### 1. One Submodule, Many Projects
```bash
# Same teach_me version across all learning projects
# Update once, benefit everywhere
```

### 2. Custom Skills Per Project
```bash
# Don't symlink skills/ if you want project-specific skills
.\inject-agents.ps1              # Agents only
# Then create custom skills in each project
```

### 3. Lock teach_me Version
```bash
# Pin to specific version for stability
cd teach-me-system
git checkout v1.0.0
cd ..
git add teach-me-system
git commit -m "Lock teach_me to v1.0.0"
```

---

## 🎯 Recommended Setup for CS_AI_Study

Since you want everything in CS_AI_Study, I recommend:

**Option A: Submodule with Symlinks** (if you have admin)
- Clean git status
- Auto-updates
- Minimal disk space

**Option B: Keep Current Setup** (what you have now)
- Everything self-contained
- No external dependencies
- Simpler for solo work

**Option C: Hybrid**
- Keep teach_me in CS_AI_Study (current)
- Also push to GitHub for other projects
- Use submodule in future projects

---

**Which approach do you prefer for CS_AI_Study?**
