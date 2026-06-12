# Teach Me - Personalized Skill Learning System

A comprehensive, AI-powered learning system inspired by [spec-kit](https://github.com/github/spec-kit), designed to help you master any skill through personalized, structured learning paths.

## 🎯 What is Teach Me?

Teach Me transforms how you learn new skills by providing:

- **Personalized Learning Philosophy** - Define your learning style, pace, and goals
- **Structured Learning Paths** - Step-by-step roadmaps from beginner to mastery
- **AI-Guided Workflow** - 7 agent workflows that guide you through the learning process
- **Practice-Driven** - Hands-on exercises with progressive hints and solutions
- **Progress Tracking** - Monitor your journey with detailed metrics
- **Domain-Specific** - Specialized templates for competitive coding, ML, web dev, and more
- **🔗 Easy Integration** - Use with your existing projects ([see integration guide](INTEGRATION.md))

## 🚀 Quick Start

### 1. Create Your Learning Philosophy (Optional but Recommended)

```
/teachme.philosophy
```

This creates `.teach/memory/philosophy.md` with your learning preferences.

### 2. Define a New Skill

```powershell
.teach/scripts/powershell/create-new-skill.ps1 -SkillName "Dynamic Programming" -Domain "competitive-coding"
```

Or use the agent:
```
/teachme.define I want to master dynamic programming for coding interviews
```

### 3. Follow the Workflow

```
/teachme.assess    → Evaluate your current level
/teachme.roadmap   → Create comprehensive learning plan
/teachme.validate  → Check consistency
/teachme.modules   → Generate detailed modules with exercises
/teachme.learn     → Start learning with AI guidance!
```

## � Integrate with Existing Projects

Already have a project where you're learning? Integrate Teach Me easily:

### Method 1: Copy to Your Project
```powershell
# Copy the complete system to your existing repository
.\.teach\scripts\powershell\integrate-repo.ps1 -TargetRepo "D:\Your\Project" -Method copy

# Or create a project-specific skill automatically
.\.teach\scripts\powershell\integrate-repo.ps1 -TargetRepo "D:\Your\Project" -Method copy -CreateSkill
```

### Method 2: Use as Central Hub
Keep Teach Me here and reference your project in skill definitions:
```markdown
## Related Project
Repository: D:\Your\Project\Path
Purpose: Apply learning to real codebase
```

### Method 3: Symbolic Links (requires Admin)
```powershell
# Share the same system across multiple repos
.\.teach\scripts\powershell\integrate-repo.ps1 -TargetRepo "D:\Your\Project" -Method symlink
```

### Method 4: Git Submodule
```bash
cd /path/to/your/project
git submodule add <your-teach-me-repo-url> .teach-system
```

**When to use each:**
- **Copy**: Project-specific learning, want files alongside code
- **Central Hub**: Learning multiple skills across projects
- **Symlink**: Synchronized progress across repos
- **Submodule**: Team learning, version-controlled materials

## �📁 Directory Structure

```
teach_me/
├── .teach/                          # System directory (like .specify in spec-kit)
│   ├── agents/                      # AI agent workflow files
│   │   ├── teachme.philosophy.agent.md
│   │   ├── teachme.define.agent.md
│   │   ├── teachme.assess.agent.md
│   │   ├── teachme.roadmap.agent.md
│   │   ├── teachme.validate.agent.md
│   │   ├── teachme.modules.agent.md
│   │   └── teachme.learn.agent.md
│   ├── templates/                   # Learning document templates
│   │   ├── philosophy-template.md
│   │   ├── skill-definition-template.md
│   │   ├── roadmap-template.md
│   │   ├── modules-template.md
│   │   └── assessment-template.md
│   ├── scripts/powershell/          # Automation scripts
│   │   ├── common.ps1
│   │   ├── create-new-skill.ps1
│   │   ├── setup-roadmap.ps1
│   │   ├── setup-modules.ps1
│   │   └── check-prerequisites.ps1
│   ├── domains/                     # Domain-specific guidance
│   │   ├── competitive-coding/
│   │   ├── machine-learning/
│   │   ├── ai-engineering/
│   │   ├── web-development/
│   │   └── system-design/
│   ├── memory/                      # Global learning context
│   │   ├── philosophy.md
│   │   └── active-skill.json
│   └── integrations/                # Integration manifests
│       ├── teachme.manifest.json
│       └── copilot.manifest.json
├── skills/                          # Your skill workspaces
│   └── 001-dynamic-programming/
│       ├── skill-definition.md      # Learning objectives
│       ├── roadmap.md               # Comprehensive plan
│       ├── modules.md               # Detailed breakdown
│       ├── progress.json            # Progress tracking
│       ├── exercises/               # Practice problems
│       └── projects/                # Capstone projects
└── .vscode/
    └── teach-me-settings.json       # VS Code integration
```

## 🔄 The 7-Step Learning Workflow

### 1. Philosophy → Create Your Learning Principles
- Define how you learn best
- Set pace and time commitments
- Establish success criteria
- **Output**: `.teach/memory/philosophy.md`

### 2. Define → Specify What to Learn
- Describe skill in natural language
- Extract learning objectives (P1, P2, P3 priorities)
- Identify prerequisites
- **Output**: `skills/###-skill-name/skill-definition.md`

### 3. Assess → Evaluate Current Level
- Diagnostic assessment (4-part: conceptual, applied, pattern recognition, teaching)
- Identify knowledge gaps and strengths
- Determine starting point
- **Output**: `skills/###-skill-name/assessment-diagnostic.md`

### 4. Roadmap → Plan Learning Path
- Recommend resources (books, courses, platforms)
- Design 3-phase learning path (Foundation → Development → Mastery)
- Set timeline and milestones
- **Output**: `skills/###-skill-name/roadmap.md`

### 5. Validate → Check Consistency
- Verify all objectives are covered
- Check philosophy alignment
- Validate timeline feasibility
- **Output**: `skills/###-skill-name/validation-report.md`

### 6. Modules → Create Detailed Plan
- Break roadmap into day-by-day modules
- Generate practice exercises with solutions
- Create checkpoint assessments
- **Output**: `skills/###-skill-name/modules.md` + exercises

### 7. Learn → Execute and Master
- Study materials with AI guidance
- Complete practice exercises
- Track progress and celebrate milestones
- Adapt pace as needed
- **Output**: Skill mastery! 🎓

## 🎓 Supported Learning Domains

### Competitive Coding
- Algorithm patterns (DP, graphs, etc.)
- LeetCode, Codeforces, HackerRank
- Interview preparation
- Problem-solving strategies

### Machine Learning
- Supervised, unsupervised, deep learning
- Kaggle competitions
- Project-based learning
- Math foundations

### AI Engineering
- LLM applications and prompting
- RAG systems and vector databases
- AI agents and workflows
- Production deployment

### Web Development
- Frontend (React, HTML, CSS, JavaScript)
- Backend (Node.js, APIs, databases)
- Full-stack applications
- Deployment and DevOps

### System Design
- Scalability and distributed systems
- Architecture patterns
- Interview preparation
- Trade-off analysis

## 🛠️ PowerShell Scripts

### Create New Skill
```powershell
.teach/scripts/powershell/create-new-skill.ps1 `
    -SkillName "React Hooks" `
    -Domain "web-development" `
    -Description "Master React Hooks for modern web development"
```

### Setup Roadmap
```powershell
.teach/scripts/powershell/setup-roadmap.ps1 [-SkillId "001-skill-name"] [-Force]
```

### Setup Modules
```powershell
.teach/scripts/powershell/setup-modules.ps1 [-SkillId "001-skill-name"] [-Force]
```

### Check Prerequisites
```powershell
.teach/scripts/powershell/check-prerequisites.ps1 -All [-Quiet]
```

## 📊 Progress Tracking

Each skill maintains a `progress.json` file:

```json
{
  "skill_id": "001-dynamic-programming",
  "skill_status": "learning",
  "current_phase": "Phase 2: Development",
  "modules_completed": 12,
  "total_modules": 33,
  "total_hours_actual": 28.5,
  "current_success_rate": "85%"
}
```

## 🎯 Example: Learning Dynamic Programming

1. **Create skill**: `/teachme.define I want to master DP for coding interviews`
2. **Assess level**: Take diagnostic to find gaps
3. **Create roadmap**: 12-week plan with LeetCode problems
4. **Generate modules**: 33 modules with 150+ practice problems
5. **Learn**: AI guides you through each module, provides hints, reviews solutions
6. **Master**: Complete capstone, pass mock interviews

## 🔗 Integration with GitHub Copilot

Add to `.vscode/settings.json`:

```json
{
  "chat.tools.terminal.autoApprove": {
    ".teach/scripts/powershell/": true
  },
  "chat.promptFilesRecommendations": {
    "teachme.philosophy": true,
    "teachme.define": true,
    "teachme.assess": true,
    "teachme.roadmap": true,
    "teachme.validate": true,
    "teachme.modules": true,
    "teachme.learn": true
  }
}
```

Then use `/teachme.*` commands directly in GitHub Copilot Chat!

## 🎨 Key Features

### ✅ Personalized
- Adapts to your learning style and pace
- Customized based on assessment results
- Respects your philosophy and goals

### ✅ Structured
- Clear progression from beginner to mastery
- Prioritized objectives (P1 → P2 → P3)
- Checkpoint assessments at each phase

### ✅ Practice-Driven
- Hundreds of exercises per skill
- Progressive hints (don't give away answers)
- Solutions with detailed explanations
- Real-world projects

### ✅ AI-Guided
- 7 agent workflows guide you through
- Interactive learning sessions
- Feedback on exercises
- Help when stuck

### ✅ Domain-Specific
- Specialized templates per domain
- Platform recommendations (LeetCode, Kaggle, etc.)
- Industry best practices
- Realistic timelines

### ✅ Open & Extensible
- Add your own domains
- Customize templates
- Share learning paths
- Contribute improvements

## 📝 Creating Custom Domains

Create `.teach/domains/your-domain/`:

```
your-domain/
├── README.md              # Domain overview
├── skill-template.md      # Skill definition template
├── roadmap-template.md    # Roadmap template
└── exercise-template.md   # Exercise format
```

## 🤝 Comparison to Spec-Kit

| Feature | Spec-Kit | Teach Me |
|---------|----------|----------|
| **Purpose** | Spec-driven development | Skill learning |
| **Workflow** | 7 steps (constitution → implement) | 7 steps (philosophy → learn) |
| **Directory** | `.specify/` | `.teach/` |
| **Commands** | `/speckit.*` | `/teachme.*` |
| **Focus** | Software features | Learning objectives |
| **Output** | Working code | Skill mastery |

Teach Me adapts spec-kit's methodology to learning:
- **Constitution** → **Philosophy** (learning principles)
- **Specify** → **Define** (learning objectives)
- **Clarify** → **Assess** (current knowledge)
- **Plan** → **Roadmap** (learning path)
- **Analyze** → **Validate** (consistency check)
- **Tasks** → **Modules** (daily breakdown)
- **Implement** → **Learn** (execute and master)

## 🐛 Troubleshooting

### "No active skill found"
```powershell
.teach/scripts/powershell/create-new-skill.ps1 -SkillName "Your Skill"
```

### "Prerequisites not met"
```powershell
.teach/scripts/powershell/check-prerequisites.ps1 -All
```

### "Export-ModuleMember warning"
This is harmless - common.ps1 is dot-sourced, not imported as a module.

## 📚 Resources

- **Spec-Kit**: https://github.com/github/spec-kit (inspiration)
- **Domains**: See `.teach/domains/` for learning guides
- **Templates**: See `.teach/templates/` for document templates
- **Agents**: See `.teach/agents/` for workflow definitions

## 🚧 Roadmap

- [x] Core architecture and templates
- [x] 7 agent workflow files
- [x] PowerShell automation scripts
- [x] Domain-specific templates (5 domains)
- [x] Integration manifests
- [ ] Sample skills for each domain
- [ ] Web-based progress dashboard
- [ ] MCP server implementation
- [ ] Community templates sharing
- [ ] Integration with learning platforms

## 📄 License

This project is inspired by and follows similar patterns to [spec-kit](https://github.com/github/spec-kit) by GitHub.

## 🙏 Acknowledgments

Special thanks to the GitHub team for creating spec-kit, which inspired the architecture and methodology of Teach Me.

---

**Ready to start learning?**

```powershell
.teach/scripts/powershell/create-new-skill.ps1 -SkillName "Your Next Skill"
```

Or use GitHub Copilot:
```
/teachme.define I want to learn [your skill here]
```

Happy learning! 🚀📚
