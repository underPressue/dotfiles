---
name: "source-command-browse-login"
description: "Migrated source command `browse-login`"
---

# source-command-browse-login

Use this skill when the user asks to run the migrated source command `browse-login`.

## Command Template

Login to a website for authenticated browsing.

Opens a visible browser so you can manually log in. Cookies persist for headless browsing afterwards.

## Usage

Run this in your terminal:

```
node ~/.Codex/scripts/playwright-login.mjs <url>
```

Examples:
- `node ~/.Codex/scripts/playwright-login.mjs https://x.com`
- `node ~/.Codex/scripts/playwright-login.mjs https://reddit.com`
- `node ~/.Codex/scripts/playwright-login.mjs https://github.com`

After logging in, close the browser window. Your session is saved to `~/.playwright-profiles/` and will be used by the Playwright MCP server for authenticated headless browsing.
