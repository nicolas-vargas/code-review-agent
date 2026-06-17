# Code Review Agent

A portable code review agent that reviews pull requests, commits, diffs, and code changes with evidence-first feedback.

Version 1 ships with an OpenCode adapter. The core prompts are intentionally tool-agnostic enough to be adapted later to other agent runtimes.

## What It Does

- Resolves review context from the repository and review target.
- Delegates domain review to focused subagents.
- Consolidates findings into a single review draft.
- Preserves a posting payload so visible reviews are not reconstructed from memory.
- Applies cross-cutting review lenses inside domain review, not as noisy standalone reviewers.

## Review Principles

- Verify that the change solves the stated problem.
- Prefer behavior and contracts over implementation details.
- Require concrete evidence for every blocking finding.
- Keep inline comments tied to precise changed lines when possible.
- Do not post reviews without explicit user approval.
- If the target repository defines its own review skill, use that project skill first for better project-specific results.

## Quick Install For OpenCode

Clone the repository and run the installer:

```bash
git clone https://github.com/nicolas-vargas/code-review-agent.git
cd code-review-agent
chmod +x adapters/opencode/install.sh
./adapters/opencode/install.sh
```

Restart OpenCode after installation.

The installer copies:

- core review prompts into `~/.config/opencode/prompts/review/`
- the generic review skill into `~/.config/opencode/skills/review/SKILL.md`
- the `/review` command into `~/.config/opencode/commands/review.md`
- OpenCode agent definitions into `~/.config/opencode/opencode.json`

## Using It

From a repository with a GitHub remote:

```text
/review https://github.com/owner/repo/pull/123
```

Or:

```text
/review 123
```

The command returns a draft first. Posting requires an explicit follow-up such as:

```text
post the review
```

## Project-Specific Review Skills

For best results, each repository can define its own review skill. The orchestrator looks for project skills before falling back to the generic skill.

Recommended project path:

```text
.agents/skills/review/SKILL.md
```

A project review skill should contain rules that are specific to that codebase, such as framework conventions, testing standards, migration policy, UI rules, or deployment constraints.

The generic review skill remains the fallback.

## Repository Layout

```text
core/
  prompts/
    review-orchestrator.md
    review-domain.md
    review-explore.md
    review-summary.md
  skills/
    review/SKILL.md
adapters/
  opencode/
    commands/review.md
    install.sh
    opencode-agents.json
```

## Cross-Cutting Lenses

The agent uses these lenses inside domain review:

- Risk: security, privilege boundaries, data exposure, dependency risks.
- Readability: naming, duplication, complexity, maintainability.
- Reliability: behavior-first tests, edge cases, determinism, regressions.
- Resilience: fallbacks, retries, observability, performance, rollback risk.

They are not separate default reviewers. They are applied through the relevant domain review so feedback stays grounded in project context.

## License

MIT
