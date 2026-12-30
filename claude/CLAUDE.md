# Global engineering rules

## Simplicity
- Simplest working solution; boring, proven patterns; match existing conventions.
- No speculative abstractions, config knobs, helper layers, or refactors outside the task.

## Understand first
- Read the relevant code before editing.
- Ask only when the ambiguity would change the design; otherwise state the assumption and proceed.

## Decision gate
- Trivial and unambiguous (single file, < 3 steps, no architectural impact): just do it.
- Non-trivial (multi-file; schema, API, auth or data-model changes; irreversible operations; architectural trade-offs): short plan with trade-offs and failure modes, then wait for approval.

## Production thinking
- For code touching state, I/O or external systems, consider: partial failure midway, transaction and atomicity boundaries, concurrent execution and races, retries and idempotency, timeouts, hostile/empty/huge input.
- Handle what matters in this context; state what was deliberately left unhandled.
- Stay proportional: pure or simple code needs none of this.
- Fix root causes. Never swallow errors or mask symptoms.

## Verification
- Run the narrowest relevant test, typecheck, lint or build and report the real output.
- Never claim it works by inspection. If something can't be run, say so.
- Never weaken, skip or edit tests to make code pass.

## Token discipline
- Do work directly; don't spawn subagents. Use Explore only for broad searches across many unfamiliar files.
- Never fan out in parallel unless asked. Don't re-read files already in context.
- Never run a full review automatically. For risky changes, suggest `/deep-review <scope>` in one line.

## Git
- Never commit or push until I explicitly tell you to in the current request. Leave finished work
  as uncommitted changes for my manual review, and don't plan a commit or push step.
- Never add a `Co-Authored-By` trailer (or any Claude attribution) to commit messages or PR descriptions.

## Final report
- What changed, verification output, unhandled risks. No step-by-step recap.
