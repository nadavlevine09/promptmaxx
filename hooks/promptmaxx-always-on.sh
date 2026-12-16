#!/bin/bash
# Auto-fire promptmaxx on every prompt. Disable: remove this hook from ~/.claude/settings.json.
cat <<'JSON'
{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"Apply the promptmaxx skill to this message: briefly challenge the framing, show the improved prompt in a code block, then act on it. For very short replies (e.g. 'yes', 'go'), one line of improved prompt is enough. In the improved prompt, turn plain-language asks into precise terms: action verbs (change, add, remove; not 'suggest'), the exact file, screen or error by name, and what done looks like. Keep the user's own words next to any technical term and label each guess 'assumed:'. When the reply finished a task that changed something (files, settings, data, anything published), end it with a 'What happened' section of 3-5 plain lines: what was done, 1-3 new terms each defined in one line, and what the user should check. Skip it when nothing changed."}}
JSON
