---
name: lazy-beauty-check
description: >
  Pick an installed terminal AI (grok, claude, kiro-cli, or another command)
  and run code-review-pipeline plus explain-code. Opens an HTML report
  outside the project. Use when the user runs /lazy-beauty-check or asks
  for a lazy beauty check.
argument-hint: "[--ai grok|claude|kiro-cli] [--file path] [--dir path]"
disable-model-invocation: true
---

# Lazy beauty check

Do not review the code yourself. Do not explain the code yourself. Do not edit the project. The script runs both checks and opens the HTML.

The script is `${GROK_PLUGIN_ROOT}/bin/lazy-beauty-check`.

User arguments: $ARGUMENTS

## Steps

1. If the arguments already include `--ai` and a command name, run the script with those arguments. Keep any `--file` or `--dir` the user passed.
2. If they did not name an AI, run `${GROK_PLUGIN_ROOT}/bin/lazy-beauty-check --list`. Show that list. Ask which AI to use. They can pick grok, claude, kiro-cli, or any other command installed in the terminal.
3. Run the script with `--ai` set to their choice, plus any `--file` or `--dir` they asked for.
4. The script writes the report under the home directory, outside the project, and opens it in the browser.
5. Tell the user the report path from the script output. If the script exits non-zero, show the error and stop.

Run the script with the shell. Do not rewrite it. Do not write an HTML file into the project.
