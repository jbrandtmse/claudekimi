@echo off
setlocal
REM claudekimi - run Claude Code CLI against the Kimi Code backend (Kimi K3, 1M context)
REM Docs: https://www.kimi.com/code/docs/en/third-party-tools/claude-code.html

REM --- API key: use KIMI_API_KEY env var, else read from kimi_api_key.txt next to this script ---
if not "%KIMI_API_KEY%"=="" goto havekey
if exist "%~dp0kimi_api_key.txt" set /p KIMI_API_KEY=<"%~dp0kimi_api_key.txt"
:havekey
if "%KIMI_API_KEY%"=="" goto nokey
if "%KIMI_API_KEY%"=="PASTE-YOUR-KIMI-API-KEY-HERE" goto nokey

REM --- Kimi Code Anthropic-compatible endpoint ---
set ANTHROPIC_BASE_URL=https://api.kimi.com/coding/
set ANTHROPIC_API_KEY=%KIMI_API_KEY%

REM --- Kimi K3 with 1M context for every model tier ---
set ANTHROPIC_MODEL=k3[1m]
set ANTHROPIC_DEFAULT_FABLE_MODEL=k3[1m]
set ANTHROPIC_DEFAULT_OPUS_MODEL=k3[1m]
set ANTHROPIC_DEFAULT_SONNET_MODEL=k3[1m]
set ANTHROPIC_DEFAULT_HAIKU_MODEL=k3[1m]
set ANTHROPIC_SMALL_FAST_MODEL=k3[1m]
set CLAUDE_CODE_SUBAGENT_MODEL=k3[1m]

REM --- Context / compaction tuned for the 1M window ---
set CLAUDE_CODE_MAX_CONTEXT_TOKENS=1048576
set CLAUDE_CODE_AUTO_COMPACT_WINDOW=1048576
set CLAUDE_CODE_EFFORT_LEVEL=high

REM --- Tool search targets Anthropic's backend; disable for third-party providers ---
set ENABLE_TOOL_SEARCH=false

call claude %*
exit /b %errorlevel%

:nokey
echo ERROR: No Kimi API key found.
echo Set the KIMI_API_KEY environment variable, or paste your key (from
echo https://www.kimi.com/code console) into C:\claudekimi\kimi_api_key.txt
exit /b 1
