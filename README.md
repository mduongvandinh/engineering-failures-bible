# Engineering Failures Bible

> **~800 failure patterns across 6 languages, packaged as Agent Skills for Claude Code, Google Antigravity, Cursor, and Codex CLI.**

Automatically scan your codebase for common engineering failure patterns — memory leaks, security vulnerabilities, concurrency bugs, performance anti-patterns, and more.

## Supported Languages

| Language | Patterns | Trigger | Frameworks |
|----------|:--------:|---------|------------|
| **Rust** | ~142 | `/ef-rust` | Tokio, Actix, Axum, Diesel, SQLx |
| **Go** | ~140 | `/ef-go` | Goroutines, net/http, GORM, gRPC |
| **PHP** | ~130 | `/ef-php` | Laravel, Eloquent, Composer |
| **Node.js** | ~130 | `/ef-node` | Express, NestJS, TypeScript, Prisma |
| **.NET** | ~130 | `/ef-dotnet` | ASP.NET Core, EF Core, C# |
| **Java Spring Boot** | ~90 | `/ef-java` | Spring Boot 3.x, JPA/Hibernate, Java 21+ |

## 12 Domains per Language

Each language covers the same 12 failure domains:

| # | Domain | Examples |
|---|--------|----------|
| 01 | Memory / Resources | Leaks, GC pressure, unbounded caches |
| 02 | Concurrency | Race conditions, deadlocks, async pitfalls |
| 03 | Security | Injection, XSS, CSRF, secrets, auth bypass |
| 04 | Data Integrity | ORM anti-patterns, transactions, serialization |
| 05 | Resource Management | Connection pools, file handles, HTTP clients |
| 06 | Type System / Design | Type confusion, architecture anti-patterns |
| 07 | Error Handling | Swallowed exceptions, error propagation |
| 08 | Performance | N+1 queries, missing indexes, GC tuning |
| 09 | API Design | REST conventions, validation, versioning |
| 10 | Testing | Flaky tests, missing coverage, test isolation |
| 11 | Deployment | Docker, CI/CD, config, dependency management |
| 12 | Monitoring | Logging, metrics, tracing, health checks |

## Severity Levels

| Level | Meaning |
|-------|---------|
| CRITICAL | Crash, data loss, security breach |
| HIGH | Performance degradation, resource leak |
| MEDIUM | Maintenance burden, potential bugs |
| LOW | Code quality, convention violations |

---

## Quick Start (5 minutes)

### Prerequisites

You need **one** of these AI coding tools installed:
- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) (Anthropic)
- [Google Antigravity](https://developers.googleblog.com/build-with-google-antigravity-our-new-agentic-development-platform/) (Google)
- [Cursor](https://cursor.sh) or [Codex CLI](https://github.com/openai/codex)

### Step 1: Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/engineering-failures-bible.git
cd engineering-failures-bible
```

### Step 2: Run the Installer

**macOS / Linux:**
```bash
chmod +x install.sh
./install.sh
```

**Windows (PowerShell):**
```powershell
.\install.ps1
```

**That's it!** The installer copies skills to the correct directories for both Claude Code and Google Antigravity.

### Step 3: Use It

Open your project in your AI coding tool and type:

```
/ef-rust          # Scan Rust project
/ef-go            # Scan Go project
/ef-java          # Scan Java/Spring Boot project
/ef-java critical # Only CRITICAL severity
/ef-java 03       # Only Security domain
```

---

## Installation Guide (Detailed)

### Option A: Automatic Install (Recommended)

The install script handles everything:

```bash
# Install all skills for all platforms
./install.sh

# Install only for Claude Code
./install.sh claude

# Install only for Google Antigravity
./install.sh antigravity

# Install specific languages only
./install.sh rust go java
```

### Option B: Manual Install — Claude Code

Copy skill folders to `~/.claude/skills/`:

```bash
# macOS / Linux
mkdir -p ~/.claude/skills
cp -r skills/engineering-failures-rust ~/.claude/skills/
cp -r skills/engineering-failures-go ~/.claude/skills/
cp -r skills/engineering-failures-php ~/.claude/skills/
cp -r skills/engineering-failures-nodejs ~/.claude/skills/
cp -r skills/engineering-failures-dotnet ~/.claude/skills/
cp -r skills/engineering-failures-java-springboot ~/.claude/skills/
```

```powershell
# Windows (PowerShell)
$dest = "$env:USERPROFILE\.claude\skills"
New-Item -ItemType Directory -Path $dest -Force
Copy-Item -Recurse skills\engineering-failures-rust $dest\
Copy-Item -Recurse skills\engineering-failures-go $dest\
Copy-Item -Recurse skills\engineering-failures-php $dest\
Copy-Item -Recurse skills\engineering-failures-nodejs $dest\
Copy-Item -Recurse skills\engineering-failures-dotnet $dest\
Copy-Item -Recurse skills\engineering-failures-java-springboot $dest\
```

### Option C: Manual Install — Google Antigravity

Copy skill folders to `~/.gemini/antigravity/skills/`:

```bash
# macOS / Linux
mkdir -p ~/.gemini/antigravity/skills
cp -r skills/engineering-failures-rust ~/.gemini/antigravity/skills/
cp -r skills/engineering-failures-go ~/.gemini/antigravity/skills/
cp -r skills/engineering-failures-php ~/.gemini/antigravity/skills/
cp -r skills/engineering-failures-nodejs ~/.gemini/antigravity/skills/
cp -r skills/engineering-failures-dotnet ~/.gemini/antigravity/skills/
cp -r skills/engineering-failures-java-springboot ~/.gemini/antigravity/skills/
```

```powershell
# Windows (PowerShell)
$dest = "$env:USERPROFILE\.gemini\antigravity\skills"
New-Item -ItemType Directory -Path $dest -Force
Copy-Item -Recurse skills\engineering-failures-rust $dest\
Copy-Item -Recurse skills\engineering-failures-go $dest\
Copy-Item -Recurse skills\engineering-failures-php $dest\
Copy-Item -Recurse skills\engineering-failures-nodejs $dest\
Copy-Item -Recurse skills\engineering-failures-dotnet $dest\
Copy-Item -Recurse skills\engineering-failures-java-springboot $dest\
```

### Option D: Symlink Install (Auto-sync with git pull)

Recommended for developers who want automatic updates:

```bash
# macOS / Linux — Claude Code
ln -s "$(pwd)/skills/engineering-failures-rust" ~/.claude/skills/
ln -s "$(pwd)/skills/engineering-failures-go" ~/.claude/skills/
# ... repeat for each language

# macOS / Linux — Antigravity
ln -s "$(pwd)/skills/engineering-failures-rust" ~/.gemini/antigravity/skills/
ln -s "$(pwd)/skills/engineering-failures-go" ~/.gemini/antigravity/skills/
# ... repeat for each language
```

After symlinking, just `git pull` to get updates — no reinstall needed.

---

## Verify Installation

### Claude Code
```bash
# Type in Claude Code terminal:
/ef-rust
# Should show: "Kỹ Năng Kiểm Tra Lỗi Kỹ Thuật — Rust Edition"
```

### Google Antigravity
```
# In Antigravity, the agent auto-detects skills via SKILL.md
# Just ask: "scan this project for engineering failures"
# Or use trigger: /ef-java
```

---

## File Structure

```
engineering-failures-bible/
├── README.md                 ← You are here
├── install.sh                ← Unix/macOS installer
├── install.ps1               ← Windows installer
└── skills/
    ├── engineering-failures-rust/
    │   ├── SKILL.md                        ← Antigravity format
    │   ├── engineering-failures-rust.skill  ← Claude Code format
    │   ├── README.md                        ← Language-specific docs
    │   └── knowledge/                       ← 13 domain files
    │       ├── 00_Tong_Quan.md
    │       ├── 01_Ownership_Va_Borrowing.md
    │       ├── ...
    │       └── 12_Giam_Sat.md
    │
    ├── engineering-failures-go/         (same structure)
    ├── engineering-failures-php/        (same structure)
    ├── engineering-failures-nodejs/     (same structure)
    ├── engineering-failures-dotnet/     (same structure)
    └── engineering-failures-java-springboot/  (same structure)
```

**Each skill folder contains:**
- `SKILL.md` — Google Antigravity / Cursor / Codex CLI format
- `*.skill` — Claude Code native format
- `README.md` — Language-specific documentation
- `knowledge/` — 13 markdown files with failure patterns

---

## Platform Compatibility

| Platform | Reads | Skill Dir | Status |
|----------|-------|-----------|--------|
| **Claude Code** | `*.skill` | `~/.claude/skills/` | Fully supported |
| **Google Antigravity** | `SKILL.md` | `~/.gemini/antigravity/skills/` | Fully supported |
| **Cursor** | `SKILL.md` | Project `.cursor/skills/` | Compatible |
| **Codex CLI** | `SKILL.md` | `~/.codex/skills/` | Compatible |
| **VS Code Copilot** | `SKILL.md` | `.github/skills/` | Compatible |

---

## Trigger Commands

| Language | Full | Short | Shortest |
|----------|------|-------|----------|
| Rust | `/engineering-failures-rust` | `/ef-rust` | `/efr` |
| Go | `/engineering-failures-go` | `/ef-go` | `/efg` |
| PHP | `/engineering-failures-php` | `/ef-php` | `/efp` |
| Node.js | `/engineering-failures-nodejs` | `/ef-node` | `/efn` |
| .NET | `/engineering-failures-dotnet` | `/ef-dotnet` | `/efd` |
| Java Spring Boot | `/engineering-failures-java-springboot` | `/ef-java` | `/efj` |

### Parameters

```
/ef-java              # Scan all domains
/ef-java 03           # Only domain 03 (Security)
/ef-java critical     # Only CRITICAL severity
/ef-java all /path    # Scan specific directory
```

---

## How It Works

1. **Detect** — The skill identifies your project type (Cargo.toml, pom.xml, etc.)
2. **Load** — Reads relevant domain knowledge files (~90-142 patterns per language)
3. **Scan** — Runs regex patterns via `grep`/`rg` on your source code
4. **Filter** — Removes false positives (comments, test code, generated files)
5. **Report** — Outputs findings sorted by severity with fix suggestions

---

## FAQ

**Q: Does it modify my code?**
A: No. Skills only scan and report. They never auto-fix code.

**Q: Can I use only one language?**
A: Yes. Install only the languages you need: `./install.sh rust java`

**Q: How do I update?**
A: `git pull` if using symlinks, or re-run the installer.

**Q: What if a finding is a false positive?**
A: Expected. The report notes this. Review findings manually before acting.

**Q: Can I add my own patterns?**
A: Yes! Edit the `knowledge/*.md` files to add custom patterns.

---

## Contributing

1. Fork this repository
2. Add patterns to the appropriate `knowledge/XX_Domain.md` file
3. Follow the existing pattern format (Problem, Detection, Solution, Prevention)
4. Submit a Pull Request

---

## License

MIT License. See [LICENSE](LICENSE) for details.
