# Integrating Teach Me with Your Existing Projects

This guide shows you how to use the Teach Me learning system with repositories where you're already coding and learning.

## 🎯 Common Scenarios

### Scenario 1: Learning While Building a Project

**Situation**: You're building a React web app and want to track your learning journey.

**Solution**: Copy Teach Me to your project

```powershell
# Integrate with your React project
.\.teach\scripts\powershell\integrate-repo.ps1 `
    -TargetRepo "D:\Projects\my-react-app" `
    -Method copy `
    -CreateSkill

# This will:
# 1. Copy .teach/ system to your project
# 2. Create a skills/ directory
# 3. Generate TEACH_ME.md documentation
# 4. Optionally create a "React Development" skill
```

Then in your project:
```powershell
cd D:\Projects\my-react-app

# Create your learning philosophy
# (Answer questions about your learning style)

# Assess your current React knowledge
# /teachme.assess

# Generate personalized roadmap
# /teachme.roadmap

# Start learning!
# /teachme.learn
```

---

### Scenario 2: Competitive Coding Practice Repository

**Situation**: You have a repo with LeetCode solutions and want structured learning.

**Solution**: Create skills that reference your practice repo

```powershell
# Stay in Teach Me repo
cd D:\Projects\ShowCase\agentAi\teach_me

# Create competitive coding skills (already done for you!)
# Each skill in skills/001-dynamic-programming/, etc.

# Edit skill-definition.md to reference your practice repo
```

In `skills/001-dynamic-programming/skill-definition.md`:
```markdown
## Related Practice Repository

**Repository**: D:\Practice\leetcode-solutions
**Structure**:
- `dynamic-programming/` - My DP solutions
- `daily-challenges/` - Daily problems
- `contests/` - Contest submissions

### Practice Integration
1. Study concepts in this skill's roadmap
2. Solve problems from exercises/ directory
3. Save solutions in practice repository
4. Reference problem numbers in progress tracking

### Example Workflow
```bash
# Study DP module
cd D:\Projects\ShowCase\agentAi\teach_me
# Review: skills/001-dynamic-programming/modules.md

# Practice problem
cd D:\Practice\leetcode-solutions\dynamic-programming
# Implement: 322-coin-change.py

# Track progress
# Update: teach_me/skills/001-dynamic-programming/progress.json
```
```

---

### Scenario 3: Multiple Projects, Centralized Learning

**Situation**: Learning web development across multiple projects (portfolio, blog, e-commerce).

**Solution**: Keep Teach Me as central hub, create project-specific skills

```powershell
# Create skills for each project
.\.teach\scripts\powershell\create-new-skill.ps1 `
    -SkillName "Portfolio Website" `
    -Domain "web-development" `
    -Description "Build modern portfolio with React, TypeScript, and animations"

.\.teach\scripts\powershell\create-new-skill.ps1 `
    -SkillName "E-Commerce Backend" `
    -Domain "web-development" `
    -Description "Node.js API with authentication, payments, and inventory"
```

In each skill definition, reference the project:
```markdown
## Project Details
- Repository: D:\Projects\portfolio-site
- Tech Stack: React 18, TypeScript, Framer Motion, Tailwind CSS
- Goals: Deploy to Vercel, perfect Lighthouse score, blog integration

## Learning Objectives
**[P1]** Master React hooks and component patterns
**[P1]** Implement smooth animations with Framer Motion
**[P2]** Setup TypeScript strict mode correctly
**[P2]** Optimize for Core Web Vitals
**[P3]** Add MDX blog with syntax highlighting
```

---

### Scenario 4: Team Learning Environment

**Situation**: Your team wants to learn AI engineering together.

**Solution**: Use Git submodule + shared progress

```bash
# 1. Push your Teach Me repo to GitHub
cd D:\Projects\ShowCase\agentAi\teach_me
git init
git add .
git commit -m "Initial Teach Me setup"
git remote add origin https://github.com/yourteam/teach-me.git
git push -u origin main

# 2. Each team member adds as submodule
cd D:\TeamProjects\ai-platform
git submodule add https://github.com/yourteam/teach-me.git learning

# 3. Everyone uses the same skills, tracks individual progress
cd learning
git checkout -b john-doe-progress
# Work through skills, commit progress updates
```

**Team workflow**:
- Shared skills and roadmaps in `main` branch
- Individual progress tracking in personal branches
- Team standups review progress from `progress.json` files
- Share solutions and insights via pull requests

---

## 🔧 Integration Script Reference

### Full Command Options

```powershell
.\.teach\scripts\powershell\integrate-repo.ps1 `
    -TargetRepo "D:\Path\To\Your\Repo" `
    -Method <copy|symlink|reference> `
    [-CreateSkill]
```

#### Parameters

**-TargetRepo** (Required)
- Path to your existing repository
- Must be an existing directory

**-Method** (Optional, default: 'copy')
- `copy`: Full copy of .teach/ system to target repo
- `symlink`: Create symbolic links (requires Administrator)
- `reference`: Create reference documentation only

**-CreateSkill** (Optional switch)
- Automatically create a skill for the target project
- Prompts for skill name, description, and domain
- Adds project reference to skill definition

### Examples

#### Basic Copy
```powershell
.\.teach\scripts\powershell\integrate-repo.ps1 `
    -TargetRepo "D:\Projects\my-app"
```

#### Copy with Skill Creation
```powershell
.\.teach\scripts\powershell\integrate-repo.ps1 `
    -TargetRepo "D:\Projects\ml-model" `
    -Method copy `
    -CreateSkill
# Then follow prompts to name the skill and select domain
```

#### Symbolic Link (Admin Required)
```powershell
# Run PowerShell as Administrator first!
.\.teach\scripts\powershell\integrate-repo.ps1 `
    -TargetRepo "D:\Projects\shared-learning" `
    -Method symlink
```

#### Reference Only
```powershell
.\.teach\scripts\powershell\integrate-repo.ps1 `
    -TargetRepo "D:\Projects\existing-codebase" `
    -Method reference
# Creates .teach-reference.md with usage instructions
```

---

## 📂 File Organization Strategies

### Strategy 1: Co-located Learning
```
my-project/
├── src/                    # Your application code
├── tests/                  # Your tests
├── .teach/                 # Learning system (copied)
├── skills/                 # Project-specific skills
│   └── 001-project-name/
│       ├── skill-definition.md
│       ├── exercises/
│       │   └── implement-feature-x.md
│       └── projects/
│           └── add-authentication.md
├── docs/                   # Project documentation
├── TEACH_ME.md            # Learning system guide
└── README.md              # Project README
```

**Benefits**:
- Everything in one place
- Easy to reference code in exercises
- Learning tied directly to project evolution

### Strategy 2: Separate Learning Workspace
```
workspace/
├── teach_me/              # Learning system (this repo)
│   └── skills/
│       ├── 001-dynamic-programming/
│       ├── 002-graph-algorithms/
│       └── 003-react-advanced/
└── projects/
    ├── portfolio-site/    # Your actual projects
    ├── leetcode-practice/
    └── ml-experiments/
```

**Benefits**:
- Clean separation of learning vs. building
- One central place for all skills
- Easier to track learning across projects

### Strategy 3: Domain-Organized
```
learning/
├── competitive-coding/
│   ├── .teach/           # Teach Me system
│   └── skills/
│       ├── 001-dynamic-programming/
│       └── 002-graph-algorithms/
├── web-development/
│   ├── .teach/           # Separate copy
│   └── skills/
│       ├── 001-react-fundamentals/
│       └── 002-node-api/
└── machine-learning/
    ├── .teach/           # Another copy
    └── skills/
```

**Benefits**:
- Domain-specific focus
- Can share domain-specific customizations
- Natural context switching

---

## 🎯 Best Practices

### 1. Reference Real Code in Exercises

When creating exercises, link to actual files in your project:

```markdown
## Exercise: Refactor User Service

**Related Files**:
- [src/services/UserService.ts](../../../src/services/UserService.ts)
- [tests/UserService.test.ts](../../../tests/UserService.test.ts)

**Task**:
Refactor the `UserService.authenticate()` method to use async/await instead of promises.

**Steps**:
1. Review current implementation in [UserService.ts](../../../src/services/UserService.ts#L45-L60)
2. Convert to async/await pattern
3. Update tests in [UserService.test.ts](../../../tests/UserService.test.ts#L120-L135)
4. Run `npm test` to verify
```

### 2. Track Progress with Git Tags

Mark learning milestones with git tags:

```bash
# After completing a module
git tag -a "learning/dp-module-1-complete" -m "Completed DP Module 1: Memoization"
git push origin --tags

# View learning history
git tag -l "learning/*"
```

### 3. Create Project-Specific Domains

For specialized projects, create custom domain guidance:

```powershell
# Create custom domain
New-Item -ItemType Directory -Path ".\.teach\domains\my-domain"

# Copy template structure
Copy-Item ".\.teach\domains\competitive-coding\README.md" `
    ".\.teach\domains\my-domain\README.md"

# Customize for your needs
# Edit: .\.teach\domains\my-domain\README.md
```

### 4. Link Learning to Issues/PRs

Reference skills in your issue tracker:

```markdown
## Issue #42: Implement User Authentication

**Related Skill**: [003-backend-security](../skills/003-backend-security/)
**Module**: Phase 2 - JWT Implementation
**Learning Objective**: [P1] Implement secure JWT-based authentication

### Learning Checklist
- [ ] Complete Module 2.3: JWT Basics
- [ ] Review [JWT Best Practices](../skills/003-backend-security/roadmap.md#jwt-security)
- [ ] Implement token generation
- [ ] Add token validation middleware
- [ ] Write security tests

### Implementation
(Your implementation details...)
```

### 5. Regular Learning Reviews

Schedule regular reviews of your progress:

```powershell
# Weekly learning review
.\.teach\scripts\powershell\check-prerequisites.ps1

# View progress across all skills
Get-ChildItem .\skills -Directory | ForEach-Object {
    $progress = Get-Content "$_\progress.json" | ConvertFrom-Json
    Write-Host "$($_.Name): $($progress.completion_percentage)% complete"
}
```

---

## 🚀 Quick Reference

| Scenario | Command | When to Use |
|----------|---------|-------------|
| New project learning | `integrate-repo.ps1 -Method copy -CreateSkill` | Starting a new project, want integrated learning |
| Multiple projects | Keep Teach Me separate, reference in skills | Learning across several codebases |
| Team learning | Git submodule + branches | Collaborative skill development |
| Practice repo | Reference in skill definitions | Separate practice from learning materials |
| Quick integration | `integrate-repo.ps1 -Method reference` | Just want connection, not full copy |

---

## 💡 Need Help?

1. **Check integration worked**: Look for `.teach/` directory in target repo
2. **Verify skills**: Run `.\.teach\scripts\powershell\check-prerequisites.ps1`
3. **Test agent commands**: Try `/teachme.define` in GitHub Copilot Chat
4. **Review examples**: See the 14 competitive coding skills already created

---

## 🔄 Migrating Between Methods

Changed your mind? Easy to switch:

### From Copy to Central Hub
```powershell
# Remove copied .teach from project
Remove-Item "D:\Project\.teach" -Recurse

# Move skills back to central repo
Move-Item "D:\Project\skills\*" "D:\teach_me\skills\"

# Create reference file
.\.teach\scripts\powershell\integrate-repo.ps1 `
    -TargetRepo "D:\Project" `
    -Method reference
```

### From Central Hub to Copy
```powershell
# Copy specific skills you need
.\.teach\scripts\powershell\integrate-repo.ps1 `
    -TargetRepo "D:\Project" `
    -Method copy
```

---

Ready to integrate? Pick the method that fits your workflow and run the integration script!
