# claudekimi

Launcher scripts that run [Claude Code](https://docs.anthropic.com/en/docs/claude-code) (Anthropic's CLI coding agent) against the **Kimi Code** backend from Moonshot AI — by default the **Kimi K3 model with a 1M-token context window**.

Kimi Code exposes an Anthropic-compatible API endpoint, so Claude Code can talk to it directly. These scripts set all the required environment variables for you and then launch `claude`, forwarding any arguments. Your normal Anthropic-backed `claude` setup is untouched — the variables only apply to the launched session.

Based on Kimi's official integration guide: <https://www.kimi.com/code/docs/en/third-party-tools/claude-code.html>

## Files

| File | Purpose |
|---|---|
| `claudekimi.cmd` | Windows launcher (works from PowerShell and cmd) |
| `claudekimi` | Bash launcher for macOS, Linux, and Git Bash on Windows |
| `kimi_api_key.txt.example` | Template for the API key file — copy to `kimi_api_key.txt` and paste your key |

## Prerequisites

1. **Claude Code CLI** installed and working:

   ```sh
   npm install -g @anthropic-ai/claude-code
   claude --version
   ```

2. **A Kimi Code API key.** Subscribe to a Kimi membership with Kimi Code benefits, then create a key in the [Kimi Code console](https://www.kimi.com/code) (keys look like `sk-kimi-...`).

## Providing your API key

The scripts look for your key in two places, in order:

1. The `KIMI_API_KEY` environment variable, if set.
2. A file named `kimi_api_key.txt` in the same folder as the script.

For the file option, copy the example and paste your key in:

```sh
cp kimi_api_key.txt.example kimi_api_key.txt
# then edit kimi_api_key.txt and replace the placeholder with your sk-kimi-... key
```

> **Never commit `kimi_api_key.txt` to source control.** Add it to `.gitignore` if you keep these scripts inside a repository.

## Setup — Windows

1. Copy `claudekimi.cmd` (and optionally `kimi_api_key.txt.example`) to a folder, e.g. `C:\claudekimi`.
2. Create `kimi_api_key.txt` next to it with your key (or set `KIMI_API_KEY` in your user environment variables instead).
3. Add the folder to your user `PATH` (PowerShell):

   ```powershell
   [Environment]::SetEnvironmentVariable(
     'Path',
     [Environment]::GetEnvironmentVariable('Path','User') + ';C:\claudekimi',
     'User')
   ```

4. Open a **new** terminal and run:

   ```powershell
   claudekimi
   ```

Git Bash users on Windows can use the bash `claudekimi` script from the same folder instead — both read the same `kimi_api_key.txt`.

## Setup — macOS / Linux

1. Copy the `claudekimi` script (no extension) to a directory on your `PATH`, e.g. `~/.local/bin` or `/usr/local/bin`:

   ```sh
   mkdir -p ~/.local/bin
   cp claudekimi ~/.local/bin/
   chmod +x ~/.local/bin/claudekimi
   ```

2. Provide your key — either export it (add to `~/.bashrc` / `~/.zshrc` to persist):

   ```sh
   export KIMI_API_KEY="sk-kimi-..."
   ```

   or create `kimi_api_key.txt` in the same directory as the installed script.

3. If `~/.local/bin` isn't already on your `PATH`, add it in your shell profile:

   ```sh
   export PATH="$HOME/.local/bin:$PATH"
   ```

4. Run:

   ```sh
   claudekimi
   ```

## Verifying it works

Inside the launched Claude Code session, run:

```
/status
```

The Base URL should show `https://api.kimi.com/coding/`. If it shows an Anthropic URL, the environment variables didn't take effect — make sure you launched via `claudekimi`, not `claude`.

## What the scripts configure

| Variable | Value | Why |
|---|---|---|
| `ANTHROPIC_BASE_URL` | `https://api.kimi.com/coding/` | Kimi Code's Anthropic-compatible endpoint |
| `ANTHROPIC_API_KEY` | your key | Authentication |
| `ANTHROPIC_MODEL` | `k3[1m]` | Kimi K3 with the 1M-token context window |
| `ANTHROPIC_DEFAULT_FABLE_MODEL`, `ANTHROPIC_DEFAULT_OPUS_MODEL`, `ANTHROPIC_DEFAULT_SONNET_MODEL`, `ANTHROPIC_DEFAULT_HAIKU_MODEL`, `ANTHROPIC_SMALL_FAST_MODEL`, `CLAUDE_CODE_SUBAGENT_MODEL` | `k3[1m]` | Every model tier and subagent stays on the same Kimi model |
| `CLAUDE_CODE_MAX_CONTEXT_TOKENS` | `1048576` | Tell Claude Code the backend's context size (1M) |
| `CLAUDE_CODE_AUTO_COMPACT_WINDOW` | `1048576` | Auto-compaction calibrated to the 1M window (Claude Code compacts with built-in headroom below this) |
| `CLAUDE_CODE_EFFORT_LEVEL` | `high` | Kimi's recommended default |
| `ENABLE_TOOL_SEARCH` | `false` | Tool search is specific to Anthropic's backend |

## Using a different Kimi model

Kimi Code offers other model IDs — e.g. `k3-256k` (256K context) or `kimi-for-coding`. To switch, edit the model variables in the script and set the context values to match, e.g. for `k3-256k`:

- every model variable → `k3-256k`
- `CLAUDE_CODE_MAX_CONTEXT_TOKENS` and `CLAUDE_CODE_AUTO_COMPACT_WINDOW` → `262144`

## Troubleshooting

- **`ERROR: No Kimi API key found`** — set `KIMI_API_KEY` or create `kimi_api_key.txt` next to the script (the placeholder text from the example file doesn't count).
- **`claudekimi: command not found`** — the script's folder isn't on your `PATH`, or you haven't opened a new terminal since adding it.
- **Auth errors from the API** — confirm the key is active in the Kimi Code console and that your Kimi Code benefits/quota are current.

## License

[MIT](LICENSE)
