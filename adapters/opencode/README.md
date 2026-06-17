# OpenCode Adapter

This adapter installs the Code Review Agent into an OpenCode configuration directory.

## Install

From the repository root:

```bash
chmod +x adapters/opencode/install.sh
./adapters/opencode/install.sh
```

To install into a custom OpenCode config directory:

```bash
OPENCODE_CONFIG_DIR=/path/to/opencode ./adapters/opencode/install.sh
```

Restart OpenCode after installation.

## What Gets Installed

- `core/prompts/*.md` to `~/.config/opencode/prompts/review/`
- `core/skills/review/SKILL.md` to `~/.config/opencode/skills/review/SKILL.md`
- `adapters/opencode/commands/review.md` to `~/.config/opencode/commands/review.md`
- `adapters/opencode/opencode-agents.json` into `~/.config/opencode/opencode.json`

The installer creates a backup of `opencode.json` before merging agent definitions.

## Project-Specific Rules

For better reviews, add a repository-specific skill at:

```text
.agents/skills/review/SKILL.md
```

The orchestrator prefers project rules over the global generic skill.
