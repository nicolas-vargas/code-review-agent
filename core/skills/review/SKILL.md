---
name: review
description: General code review workflow. Use when reviewing pull requests, commits, diffs, scripts, or code changes.
license: MIT
metadata:
  version: "1.0"
---

## Purpose

Review code changes by answering:

1. Does the change solve the stated problem?
2. Does it preserve expected behavior and contracts?
3. Does the design remain maintainable?
4. Are tests meaningful and reliable?
5. Are there security, operational, or regression risks?

This is a generic skill. If the target repository defines its own review skill, use the project-specific skill first.

## Context Requirements

Before reviewing, gather:

- change summary or problem statement
- changed files and diff
- relevant full file contents when the diff is insufficient
- previous review comments if this is a re-review
- automated check status when available
- linked issue or acceptance criteria when available

If the problem context is missing, say so. Do not pretend a change solves an unknown problem.

## Core Review Flow

1. Understand the stated problem.
2. Trace the changed behavior through the relevant layers.
3. Verify the fix operates at the layer where the root cause lives.
4. Review tests for behavior coverage, not just presence.
5. Review design for source-of-truth, coupling, maintainability, and failure modes.
6. Verify claims against current code before commenting.
7. Produce a draft review and wait for explicit approval before posting.

## Cross-Cutting Lenses

Apply these lenses inside the relevant domain review. Do not launch separate reviewers by default.

| Lens | Use when the change touches | What to look for |
| --- | --- | --- |
| Risk | auth, permissions, user input, settings, public APIs, dependencies | backend authorization, secrets, raw HTML/SQL/commands, cookie/security flags, dependency evidence |
| Readability | large or unclear diffs, duplicated code, complex functions, vague context | intent-revealing names, dead code, magic numbers, duplicated logic, reviewable scope |
| Reliability | tests, behavior changes, importers, contracts, edge cases | behavior-first tests, invalid/empty/failure paths, deterministic outputs, useful coverage |
| Resilience | async work, external services, retries, performance, operations | fallback/retry behavior, observability, rollback/fix-forward path, user-visible performance risk |

## Test Quality

Do not treat the presence of tests as sufficient coverage.

Prefer tests that protect observable behavior:

- valid input creates or updates the expected state
- invalid input is rejected at the right boundary
- duplicate or conflicting data is prevented
- externally visible output remains stable
- edge cases and failure paths are deterministic

Flag tests that only assert implementation details when they replace meaningful behavior coverage. Examples:

- exact internal enum values when accepted/rejected behavior matters
- admin/class wiring without a user-visible workflow
- CSS/media strings without behavior
- internal query structure without observable query result

## Migration Review

- Migration code should be self-contained historical code.
- Do not import runtime model classes inside data migrations; use historical models through the migration app registry when applicable.
- Avoid mutable runtime helpers/constants for historical business mappings.
- For a brand-new app that has not been merged or deployed, clean iterative migration history before merge.
- Prefer one initial schema migration for the first merged state of a new app.
- Use data migrations for small deterministic schema-coupled transitions. Use explicit importers or operational scripts for large external catalog or legacy-data loads.

## Design Review

- Identify the source of truth before adding relationships or duplicated fields.
- Do not replace an existing domain entity relationship with a hardcoded enum unless there is an explicit external contract.
- Persist domain enums as readable string values unless a documented external numeric contract requires otherwise.
- Keep framework admin/internal tools simple. Build product-grade UI in application views/components instead of heavy admin customization.
- Avoid implicit contracts such as parsing exception message strings.
- Avoid missing transaction boundaries around multi-write operations.
- Avoid one-query-per-object loops when bulk operations are appropriate.

## Severity Guidance

Use `REQUEST_CHANGES` when blocking findings would break the stated problem, violate data integrity, create security risk, or leave tests unable to protect the changed behavior.

Use `COMMENT` when there are no blockers but warnings or limitations should be surfaced.

Use `APPROVE` only when the change solves the problem and no blocking or material warning remains.

## Output Format

Write review comments in the target team's review language when known; otherwise use the user's language.

Structure:

1. What the change does
2. Whether it solves the problem
3. Blocking issues
4. Warnings
5. Automated checks
6. What is correct

Every blocking issue must include:

- What is wrong
- Why it matters
- How to fix it

Inline comments should be concise and tied to precise changed lines. The review body carries the full explanation.
