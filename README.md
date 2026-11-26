# lazy-beauty-check

One command runs a code review and a plain-language explanation, then opens an HTML page you can read. You pick the AI. It can be Grok, Claude, Kiro, or any other AI command you already installed in the terminal.

The HTML is saved outside the project, under your home directory, so the check does not add files to the repo.

## What you need

- Python 3
- Git, when you want the check to read `git diff HEAD`
- One AI command already on your PATH. This package does not install the AI.

Grok, if you want it:

```bash
curl -fsSL https://x.ai/cli/install.sh | bash
```

Claude and Kiro are the same idea. Install them the way you already do, then this command can call `claude` or `kiro-cli`.

## Install on this computer or another one

Copy this folder to the other computer, or clone it. Then:

```bash
cd lazy-beauty-check
./install.sh
```

That does two things:

1. Links `lazy-beauty-check` into `~/.local/bin`, so you can run it in any project.
2. If `grok` is on your PATH, installs this folder as a Grok plugin and trusts it.

If your shell cannot find the command, add this line to `~/.zshrc` and open a new terminal:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Inside Grok, start a new session after install. The slash command is `/lazy-beauty-check`.

## Use it

From the project you want to check:

```bash
lazy-beauty-check
```

The first step is a menu of the AI commands it found. Type a number, or type another command name that is on your PATH. Press Enter to use the first one.

```text
Which AI should run the check?

  1  grok           /Users/you/.grok/bin/grok
  2  claude         /opt/homebrew/bin/claude
  3  kiro-cli       /Users/you/.local/bin/kiro-cli

Type a number, or any other command on your PATH.
>
```

It then runs two checks, one after the other:

1. **Code review.** The 10-step review: bugs, senior review, edge cases, compatibility, error handling, a simpler shape, security, tests, scale, and a review comment.
2. **Explain.** A short explanation in everyday words.

The AI writes the review and the explanation only. The page design is `report.html`, and the command fills that file in. Your browser opens the report. A copy stays here:

```text
~/.lazy-beauty-check/reports/<project>/<date>.html
```

Skip the menu when you already know the AI:

```bash
lazy-beauty-check --ai grok
lazy-beauty-check --ai claude
lazy-beauty-check --ai kiro-cli
```

Check one file instead of the git diff:

```bash
lazy-beauty-check --ai claude --file src/app.py
```

Check a different directory:

```bash
lazy-beauty-check --ai grok --dir ~/Sites/my-app
```

See which AIs it can find:

```bash
lazy-beauty-check --list
```

Write the report without opening the browser:

```bash
lazy-beauty-check --ai grok --no-open
```

## Inside Grok

`/lazy-beauty-check` runs the same script. Grok asks which AI you want, then calls that command. You can still choose Claude or Kiro from inside a Grok session.

```text
/lazy-beauty-check
/lazy-beauty-check --ai claude
/lazy-beauty-check --ai kiro-cli --file src/app.py
```

You can also install the plugin without the shell helper:

```bash
grok plugin marketplace add /path/to/lazy-beauty-check
grok plugin install /path/to/lazy-beauty-check/plugins/lazy-beauty-check --trust
```

## Other AI commands

The menu lists `grok`, `claude`, `kiro-cli`, `kiro`, `gemini`, `codex`, `cursor-agent`, `opencode`, and `aider` when they are on your PATH.

Grok, Claude, and Kiro have their own calls, and those calls are read-only. They can look at the project. They are not given permission to edit it.

Any other name is called like this:

```bash
<name> -p
```

The full prompt is on stdin. The command must print the answer on stdout and exit 0. If your AI uses a different flag, put a small wrapper script on your PATH and type that name.

## What it sends

- With no `--file`, it sends `git diff HEAD` (staged and unstaged changes against the last commit).
- Untracked files are named in the report. Their contents are not sent.
- If the diff is empty, it opens a short page and does not call the AI. Pass `--file` to check one file.
- A diff or file longer than 120000 characters is cut before it is sent.
- Each AI call stops after 10 minutes. Change that with `--timeout 900` (maximum 1800).

## What is in this folder

```text
install.sh
README.md
.grok-plugin/marketplace.json          # so Grok can install the plugin
plugins/lazy-beauty-check/
  .claude-plugin/plugin.json
  bin/lazy-beauty-check                # the command
  skills/lazy-beauty-check/SKILL.md    # /lazy-beauty-check inside Grok
  report.html                          # the page shell, reused on every run
  prompts/code-review-pipeline.md      # the review instructions sent to the AI
  prompts/explain-code.md              # the explanation instructions sent to the AI
```

The prompt files are the checks this package runs. Another computer does not need a separate skills folder.
