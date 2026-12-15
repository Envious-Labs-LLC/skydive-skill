# Claude Code → Skydive

A Claude Code skill that hands a task to OpenAI's Skydive, then gets the answer back in the same chat.

Claude Code types the task into Skydive's box. Skydive does the work on your Mac. When it's done, it opens your Claude Code session and types its report there.

## Install

You need:

- Skydive, installed and signed in, with microphone permission on (see below for why)
- Claude Code
- Python 3.9 or newer and git (`xcode-select --install` gets you both)

```bash
git clone https://github.com/Envious-Labs-LLC/skydive-skill ~/.claude/skills/skydive
```

```bash
bash ~/.claude/skills/skydive/scripts/setup.sh
```

Then give the app you run Claude Code in (Terminal, iTerm, Claude, etc.) Accessibility permission: System Settings > Privacy & Security > Accessibility.

## Use

In a new Claude Code session:

> Have Skydive open my app's settings, try the search box, and report back what's confusing.

The report back part needs the session to be open in the Claude desktop app. From a terminal you can still send tasks, but Skydive has no chat window to type into.

## Read this first

- **Skydive controls your whole Mac**, with whatever you're logged in to. Only send it things you'd be fine with it clicking through.
- **Your mic turns on for a few seconds.** Skydive ignores typed text from scripts unless its box was opened by voice. So the script starts voice, turns it off, then types. If it can't confirm voice is off, it doesn't send the task and tells you. Claude won't ask about this before each task, so only install the skill if you're OK with it.
- **The report comes back as a chat message.** If Skydive read a sketchy web page, text from that page can end up in your Claude Code session. The skill tells Claude to treat the report as data, but that's an instruction, not a lock. Don't use report back with sites you don't trust.
- **Accessibility permission covers everything you run in that app**, not just this script. If you're not OK with that, don't install it.
- Don't type while it's typing.
- There's no API behind this. It presses the same buttons you would, so a Skydive update can break it. Tested on Skydive 26.1213, English menus only.
- Every task counts toward your Skydive usage.

Not affiliated with OpenAI or Anthropic. MIT license.
