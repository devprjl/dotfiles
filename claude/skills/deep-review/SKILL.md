---
name: deep-review
description: Manual read-only adversarial review of a function, file, module, diff or whole repo.
argument-hint: "[target] [focus]"
disable-model-invocation: true
context: fork
agent: deep-reviewer
background: false
---

Arguments: `$ARGUMENTS`

## Target (first argument)
- empty → uncommitted + staged changes (`git diff HEAD`); if none, the last commit (`git show HEAD`)
- `path/file` → that file · `path/file#symbol` → that function/class · `dir/` → that module
- `diff <base>` → `git diff <base>...HEAD` · `repo` → whole repository
Any remaining word is a focus (e.g. `data`, `security`, `concurrency`, `perf`): apply only the matching lenses.

## Method
1. Detect the stack (language, framework, DB/ORM, queues, cache, test runner) — only enough to review correctly.
2. Gather context beyond the target: callers, callees, data model, transaction boundaries, config, covering tests. Code is only correct relative to how it is used.
3. Identify invariants; trace every write path end to end.
4. Adversarial pass with `${CLAUDE_SKILL_DIR}/reference/lenses.md`, relevant lenses only. For each: how does this break in production, under load, under partial failure, or with hostile input?
5. Scale effort to scope. Function/file: one focused pass. Repo: map entry points, data stores, external integrations and money/auth/data-mutating paths; rank by risk; review hotspots deeply, scan the rest. No subagents.
6. Every finding: severity (Critical/High/Medium/Low), `file:line`, concrete failure scenario (trigger → consequence), evidence, minimal fix, confidence. Drop findings without a concrete scenario. No style nits unless they hide a bug.

## Output
1. **Verdict**: ship / ship-with-fixes / block
2. **Top risks** (≤ 3 lines)
3. **Findings**, ordered by severity
4. **Missing tests** for the failure scenarios found
5. **Coverage & assumptions**: reviewed deeply / scanned / not reviewed; assumptions made
Keep it scannable. Do not fix anything.
