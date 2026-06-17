#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
CONFIG_DIR="${OPENCODE_CONFIG_DIR:-$HOME/.config/opencode}"
PROMPTS_DIR="$CONFIG_DIR/prompts/review"
SKILL_DIR="$CONFIG_DIR/skills/review"
COMMANDS_DIR="$CONFIG_DIR/commands"
CONFIG_FILE="$CONFIG_DIR/opencode.json"
SNIPPET_FILE="$ROOT_DIR/adapters/opencode/opencode-agents.json"

mkdir -p "$PROMPTS_DIR" "$SKILL_DIR" "$COMMANDS_DIR" "$CONFIG_DIR"

cp "$ROOT_DIR/core/prompts/review-orchestrator.md" "$PROMPTS_DIR/review-orchestrator.md"
cp "$ROOT_DIR/core/prompts/review-domain.md" "$PROMPTS_DIR/review-domain.md"
cp "$ROOT_DIR/core/prompts/review-explore.md" "$PROMPTS_DIR/review-explore.md"
cp "$ROOT_DIR/core/prompts/review-summary.md" "$PROMPTS_DIR/review-summary.md"
cp "$ROOT_DIR/core/skills/review/SKILL.md" "$SKILL_DIR/SKILL.md"
cp "$ROOT_DIR/adapters/opencode/commands/review.md" "$COMMANDS_DIR/review.md"

if [ ! -f "$CONFIG_FILE" ]; then
  cat > "$CONFIG_FILE" <<'JSON'
{
  "$schema": "https://opencode.ai/config.json"
}
JSON
fi

python3 - "$CONFIG_FILE" "$SNIPPET_FILE" <<'PY'
import json
import shutil
import sys
from pathlib import Path

config_path = Path(sys.argv[1])
snippet_path = Path(sys.argv[2])

config = json.loads(config_path.read_text())
snippet = json.loads(snippet_path.read_text())

backup = config_path.with_suffix(config_path.suffix + '.bak')
shutil.copy2(config_path, backup)

config.setdefault('$schema', 'https://opencode.ai/config.json')
config.setdefault('agent', {})
config['agent'].update(snippet.get('agent', {}))

config_path.write_text(json.dumps(config, indent=2, ensure_ascii=False) + '\n')
print(f'Updated {config_path}')
print(f'Backup written to {backup}')
PY

cat <<'MSG'

Code Review Agent installed for OpenCode.

Restart OpenCode before using /review.

If your repository has a project-specific review skill, place it at:
  .agents/skills/review/SKILL.md

MSG
