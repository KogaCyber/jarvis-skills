# jarvis-skills

**Starter skill pack to build your own JARVIS on [Claude Code](https://claude.com/claude-code).**

Turn a stock AI CLI into a personal agent that deploys your projects, checks your servers, texts people from your Telegram, remembers every session, and briefs you each morning.

## Install

```bash
git clone https://github.com/KogaCyber/jarvis-skills.git
cd jarvis-skills
./install.sh
```

Then open Claude Code and say **"briefing"**. Your JARVIS is listening.

The installer copies skills to `~/.claude/skills/` and rules to `~/.claude/rules/`. It never overwrites files you already have.

## What's Inside

### Skills

| Skill | What it does |
|-------|--------------|
| [`deploy`](skills/deploy/SKILL.md) | Deploy to production over SSH — tests first, health check after |
| [`server-check`](skills/server-check/SKILL.md) | Server health: disk, memory, Docker, logs — problems first |
| [`telegram-send`](skills/telegram-send/SKILL.md) | Send messages/files from your personal Telegram via Telethon |
| [`new-project`](skills/new-project/SKILL.md) | Scaffold a project with its own CLAUDE.md + registry entry |
| [`session-memory`](skills/session-memory/SKILL.md) | The second brain — context that survives between sessions |
| [`morning-briefing`](skills/morning-briefing/SKILL.md) | Daily status: projects, servers, and today's #1 task |

### Rules

Personality and behavior, loaded every session — edit them to make it *yours*:

- [`communication-style.md`](rules/communication-style.md) — direct, honest, zero corporate filler
- [`workflow.md`](rules/workflow.md) — idea → action; execute, don't interrogate
- [`git.md`](rules/git.md) — commit format, branch discipline, no secrets in git

### Template

- [`templates/CLAUDE.md`](templates/CLAUDE.md) — the main JARVIS config: priorities, project registry, session discipline. Copy to `~/CLAUDE.md` and fill in.

## How It Fits Together

```
~/CLAUDE.md            ← who JARVIS is, what matters, where things live
~/.claude/rules/       ← personality + working rules (always loaded)
~/.claude/skills/      ← capabilities (loaded when triggered)
~/.jarvis/             ← YOUR data: servers, projects, memory (never in git)
```

Secrets live in `~/.jarvis/`, never inside skills. The skills tell the agent *how* to work; your data stays yours.

## Related

- [jarvis-cli](https://github.com/KogaCyber/jarvis-cli) — single-file task CLI + MCP server for your JARVIS
- [claude-code-cron](https://github.com/KogaCyber/claude-code-cron) — schedule `claude -p` runs (give JARVIS a heartbeat)

## Follow the Build

New skills get announced on Telegram: **[t.me/kogacyber](https://t.me/kogacyber)**

If this saved you setup time — ⭐ star the repo so you can find it again.

## License

MIT
