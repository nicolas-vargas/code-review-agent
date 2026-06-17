---
description: Review a pull request using the code review agent
agent: review-orchestrator
subtask: true
---

You are running the `/review` command.

CONTEXT:
- Working directory: !`printf "%s" "$(pwd)"`
- Current project: !`basename "$(pwd)" | tr -d '\n'`

TASK:
Review the pull request referenced by the command arguments.

Follow the `review-orchestrator` agent prompt as the single source of truth for review orchestration, repository resolution, delegation, draft presentation, and posting safety.

The command result must be the `user_draft` produced by `review-summary`, shown verbatim. Do not summarize, reformat, or rewrite it in the parent assistant thread.

If the user later asks to summarize, explain, continue, or otherwise process the tool output, preserve the review artifact first: repeat the `user_draft` verbatim before adding any explanation.

Posting follow-up rule: if the user approves posting after this command returns, resume the same review-orchestrator task/session so it can post using the `posting_payload` produced by `review-summary`. Do not reconstruct the review body or inline comments manually in the parent assistant thread.

If the draft was revised after `/review` returned, resume the review-orchestrator with the latest full `user_draft`, latest `posting_payload`, and approved edits so it can post the preserved payload. If the latest `posting_payload` is unavailable, regenerate the review before posting safely.
