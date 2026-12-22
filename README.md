<img src="docs/icon.png" width="140" alt="Winkli, a small mint-green figure with a sprout on its head">

# Winkli

**A little desktop buddy that waves when Claude Code is waiting for you.**

You start a task, go get a coffee, and Claude has a question. Winkli pops up in the corner of your screen, waves, and shows which session needs you and what it wants to know. One click takes you there.

![Winkli with a speech bubble](docs/bubble.png)

- One figure for all sessions. Several waiting? Page through them in the bubble.
- Shows up only while you are away from keyboard and mouse (3 minutes by default), so it never gets in your way.
- Disappears by itself as soon as you answer, from any device.
- Turns voice-dictation questions (BoltType, Spokenly) into text questions while nobody is there to answer them.
- Optional push to your phone over [ntfy](https://ntfy.sh) or [Bark](https://github.com/Finb/Bark). Off by default.
- English and German.

## Install

macOS 13 or later, Apple silicon and Intel. Paste this into Terminal:

```bash
curl -fsSL https://raw.githubusercontent.com/gmn9t7pf7b-bit/winkli/main/install.sh | bash
```

Winkli then asks whether it may connect with Claude Code. Afterwards choose **Try it out** in its menu bar icon.

You can also download `Winkli-macOS.zip` from the [releases](https://github.com/gmn9t7pf7b-bit/winkli/releases/latest). Winkli is not notarized by Apple, so for that route macOS asks you to confirm the first start under *System Settings → Privacy & Security*.

Uninstall: `curl -fsSL https://raw.githubusercontent.com/gmn9t7pf7b-bit/winkli/main/uninstall.sh | bash`

## Settings

Menu bar icon → *Edit settings file …* opens `~/Library/Application Support/Winkli/config.json`:

| Key | Default | Meaning |
|---|---|---|
| `idle_minutes` | `3` | Minutes without input until you count as away. `0` = always show |
| `stop_mode` | `"question"` | `"question"`: only when Claude ends with a question, `"always"`: also when it is done, `"off"` |
| `dictation_tools` | BoltType, Spokenly | MCP voice tools to turn into text questions while you are away |
| `push_url` | `""` | `https://ntfy.sh/<long-secret-topic>` or `https://api.day.app/<bark-key>` |
| `push_cooldown_s` | `120` | At most one push per session in this time |

## What it does on your Mac

- Adds five [hooks](https://code.claude.com/docs/en/hooks) to `~/.claude/settings.json`: `PreToolUse` (questions only), `Notification`, `Stop`, `UserPromptSubmit`, `SessionEnd`. Your other settings stay, and a backup is saved next to the file. *Connected with Claude Code* in the menu removes the hooks again.
- Stores one small note per waiting session in `~/Library/Application Support/Winkli`, readable only by you, deleted when you answer.
- Reads session titles from the Claude desktop app's local files, if you use it, to show a name instead of a folder.
- Sends nothing anywhere unless you set `push_url`. Then the session title and up to 150 characters of the question go to that service. On ntfy, anyone who knows the topic name can read along, so pick a long random one.
- Needs no accessibility or screen recording permission. No telemetry.

## Kurz auf Deutsch

Winkli winkt dir, wenn eine Claude-Code-Session auf dich wartet, während du nicht am Rechner bist, und zeigt dir ihre Frage. Installieren mit dem Befehl oben, „Verbinden“ klicken, fertig. Die Oberfläche ist auf Deutsch, wenn dein Mac es ist.

---

Free to use, privately and at work. Changing it or reusing parts needs permission, see the [license](LICENSE). This repository holds the installer and the finished app, not the source code. Winkli is an independent hobby project. It is not made, endorsed or supported by Anthropic. "Claude" and "Claude Code" are trademarks of Anthropic and are used here only to say what Winkli works with.
