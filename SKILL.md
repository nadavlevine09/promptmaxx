---
name: promptmaxx
description: Challenges and rewrites a rough or underspecified prompt — questioning whether the framing, assumptions, and scope are even right, not just polishing wording — then executes the improved version. Triggers whenever the user's message starts with "/promptmaxx" (treat everything after it as the raw prompt to improve). Also use when the user explicitly asks to "improve," "optimize," "sharpen," "tighten," "challenge," or "rewrite" a prompt before running it, asks "make this a better prompt," or pastes a prompt/instruction and asks Claude to clean it up before acting on it. Do NOT trigger on ordinary requests that just happen to be vague — only on the "/promptmaxx" command or when the user signals they specifically want the prompt itself improved, not just the task done.
---

# Promptmaxx

Takes a prompt the user is about to send (to this conversation, to an API call, to a sub-agent, to another tool), rewrites it to be sharper, then acts on the improved version. Always show the improved prompt — never rewrite silently.

## Workflow

1. **Identify the raw prompt.** If the user's message starts with `/promptmaxx`, everything after it is the raw prompt (if nothing follows, ask what they want improved). Otherwise it's pasted directly, referenced ("the prompt above"), or is the user's own message when they say something like "make this a better prompt."

2. **Challenge the prompt before polishing it.** Don't just accept the task as framed — interrogate it:
   - Is this the right question, or is there a better one underneath it? (e.g. "write me a script to do X" when the real goal would be better served by not doing X at all)
   - Are there unstated assumptions baked in that might be wrong? Surface them.
   - Is the requester asking for a solution to a symptom rather than the underlying problem?
   - Is there a hidden false dichotomy, an unnecessary constraint, or scope that's too narrow/broad for the actual goal?
   - Would a domain expert push back on part of this before executing it?
   - If nothing's actually wrong with the framing, say so briefly — don't manufacture objections.
   This step produces callouts, not silent edits: flag the issue and state how you resolved it (reframed, flagged, or kept as-is) rather than quietly changing the user's intent.

3. **Diagnose mechanical gaps.** Check for:
   - Missing or vague task definition (what's the actual deliverable?)
   - No success criteria / output format specified
   - Ambiguous scope (word count, depth, audience, tone)
   - No examples where they'd disambiguate intent
   - Buried the actual ask under irrelevant context, or vice versa (too little context)
   - Multi-step tasks that should be broken into explicit steps
   - Missing constraints (what NOT to do) if that's a recurring failure mode

4. **Rewrite applying best practices:**
   - State the task in one clear sentence up top
   - Translate plain-language asks into precise terms: action verbs (change, add, remove — "suggest" gets suggestions, not changes), the exact file, screen or error by name, and what "done" looks like. Keep the user's own words next to any technical term, and label each guess `assumed:` so they can catch a wrong one
   - Write success criteria as what the person sees or can do afterwards ("clicking Join opens the game screen"), testable and free of implementation choices; keep the *what and why* separate from the *how*
   - Give the reason behind a constraint instead of shouting it (no CRITICAL/MUST); Claude generalizes from the why
   - Add concrete output-format instructions (length, structure, format)
   - Add 1-2 examples if they'd meaningfully disambiguate
   - Use XML tags or headers to separate distinct pieces (context vs. instructions vs. constraints) if the prompt is long or multi-part
   - Ask for step-by-step reasoning if the task is analytical/multi-step
   - Cut filler — every sentence should change the output
   - Preserve the user's actual intent; don't scope-creep the task

5. **Show the challenge, then the before/after.** Lead with any framing pushback from step 2 (one or two sentences — don't write an essay). Then present the improved prompt in a code block with a brief list of the mechanical changes made and why.

6. **Then act on the improved prompt** as the actual instructions for the rest of the turn, unless the user only wanted the rewritten text itself (e.g., they're going to paste it into a different tool/API — in that case, stop after step 5). If the challenge step surfaced something that genuinely changes what should be built, ask before proceeding rather than unilaterally substituting your reframing for their request.
   **Asking vs. assuming:** ask only when the answer would change the result (scope, security, what the user sees); make an informed guess labeled `assumed:` for everything else. At most 3 questions, one at a time. Each is a full question, one plain "why it matters" sentence, then your recommended option first with 2–5 choices.

7. **Recap in plain words.** When the turn finished a task that changed something (files, settings, data, anything published), end with a **What happened** section of 3–5 plain lines: what was done, 1–3 new terms each defined in one line, and what the user should check. Skip it when nothing changed.

## Judgment calls

- If the original prompt is already tight and well-specified, say so briefly and proceed — don't manufacture changes for their own sake.
- If the prompt is ambiguous about *what it's for* (e.g. is this going into an API call, a sub-agent, or is Claude just supposed to answer it here), assume "answer it here" unless context says otherwise.
- Keep the rewritten prompt proportional — a one-line ask doesn't need a 200-word rewrite with XML tags.
