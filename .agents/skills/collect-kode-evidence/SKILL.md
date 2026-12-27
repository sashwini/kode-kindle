---
name: collect-kode-evidence
description: Maintain Kode Kindle's CODEX_EVIDENCE.md during the 1-Month Build Challenge. Use at each substantive planning, implementation, testing, debugging, review or release milestone and when reconciling evidence after commits. Skip routine conversation and read-only status requests.
---

# Collect Kode Kindle evidence

Read CODEX_EVIDENCE.md and inspect the relevant Git history and working tree. Preserve earlier milestones. Keep the challenge log separate from the application's generation audit logs.

1. During the task, note the date, SDLC stage, request summary, changed artifacts and specific human feedback. Distinguish human decisions from Codex suggestions. Record which issue prompted a revision and what changed.
2. Use the current task's confirmed model identifier and reasoning effort from session metadata or user confirmation. Mark missing values as unknown. Never infer them from prior rows or defaults. Explain task fit briefly, labeling retrospective assessments. Omit private reasoning, raw transcripts, credentials and personal paths.
3. Run relevant checks and retain sanitised output under evidence/ with a distinct milestone filename. Record commands, environment, outcomes, failures and skipped checks. Inspect evidence/check.sh before using it. It tests a pinned scaffold and a working tree with the sibling Legacy Shop checkout. Verify current build changes separately.
4. Before finishing, append a dated row to the existing development log with stage, prompt summary, model, effort and fit, linked files and commit. Link the run output and record review iterations. Update an existing row for a rerun of the same task while preserving earlier results.
5. Verify commit attribution with git show and link the correct repository. Mark uncommitted work pending. On the next pass resolve pending links after verifying the files and changes. Avoid self-referential commit hashes. Never claim publication or approval without confirmation.

Check relative links and git diff --check. Report missing proof and pending links. Respect the user's scope for edits, commits and pushes.
