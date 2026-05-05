#!/bin/bash
# claude-code/run-daily.sh
# Cron-friendly daily run of the events agent
#
# Tested with Claude Code v2.1.111+ (Opus 4.7 / Sonnet 4.6)
# Requires: claude CLI installed (https://claude.ai/install.sh)

set -e

cd "$(dirname "$0")/.."

# Load environment from .env if present
if [ -f claude-code/.env ]; then
  set -a
  source claude-code/.env
  set +a
fi

# Verify the claude CLI is installed
if ! command -v claude &> /dev/null; then
  echo "❌ claude CLI not installed. Install: curl -fsSL https://claude.ai/install.sh | bash"
  exit 1
fi

# Auth: Claude Code supports subscription auth (`claude auth login`) OR
# ANTHROPIC_API_KEY env var. Either works — no need to enforce one here.

DATE=$(date +%Y-%m-%d)
REPORT_DIR="claude-code/daily-reports"
mkdir -p "$REPORT_DIR"
REPORT_FILE="$REPORT_DIR/$DATE.md"

# Make sure system prompt exists
if [ ! -f your-system-prompt.md ]; then
  echo "⚠️  your-system-prompt.md not found. Running build-prompt.sh..."
  ./scripts/build-prompt.sh
fi

# Make sure events database exists
if [ ! -f claude-code/analysed_events.json ]; then
  echo '{"events": []}' > claude-code/analysed_events.json
fi

echo "🤖 Running events agent for $DATE..."

# Build the daily query — combine the daily prompt with the events database
# so Claude has both task instructions and context about already-evaluated events.
# We pipe this to claude via stdin.
QUERY=$(cat <<EOF
$(cat claude-code/daily-prompt.md)

---

## Already-evaluated events (do not re-recommend)

\`\`\`json
$(cat claude-code/analysed_events.json)
\`\`\`

---

Today's date is $DATE. Please now perform today's research run as instructed above.
EOF
)

# Run Claude Code in non-interactive (-p) mode with our custom system prompt.
# Flags used (all verified in Claude Code v2.1+ docs at https://code.claude.com/docs/en/cli-reference):
#   -p                       : print mode (one-shot, non-interactive)
#   --system-prompt-file     : load custom system prompt from file
#   --output-format json     : structured output for parsing cost/duration
#   --max-turns 8            : cap agent loops to control cost
#   --permission-mode acceptEdits : auto-approve file writes (needed for daily reports)
#                              Alternatives: 'default' (interactive), 'plan' (read-only),
#                              'bypassPermissions' (sandboxed CI only — riskier)
echo "$QUERY" | claude \
  -p \
  --system-prompt-file your-system-prompt.md \
  --output-format json \
  --max-turns 8 \
  --permission-mode acceptEdits \
  > "$REPORT_FILE.json"

# Extract the Markdown report from the JSON wrapper.
# Claude Code's --output-format json returns:
#   {"result": "...", "session_id": "...", "total_cost_usd": ..., "duration_ms": ...}
if command -v jq &> /dev/null; then
  jq -r '.result' "$REPORT_FILE.json" > "$REPORT_FILE"
  COST=$(jq -r '.total_cost_usd // "unknown"' "$REPORT_FILE.json")
  DURATION=$(jq -r '.duration_ms // "unknown"' "$REPORT_FILE.json")
  echo "💰 Run cost: \$$COST  ⏱  Duration: ${DURATION}ms"
  rm "$REPORT_FILE.json"
else
  echo "⚠️  jq not installed — keeping raw JSON output. Install jq for clean Markdown:"
  echo "    brew install jq   # macOS"
  echo "    apt install jq    # Debian/Ubuntu"
  mv "$REPORT_FILE.json" "$REPORT_FILE"
fi

echo "✅ Report written to $REPORT_FILE"

# Optional integrations — only run if scripts and env vars are configured
if [ -n "$SLACK_WEBHOOK_URL" ] && [ -f claude-code/slack-webhook.sh ]; then
  ./claude-code/slack-webhook.sh "$REPORT_FILE"
fi

if [ -n "$EMAIL_TO" ] && [ -f claude-code/email-summary.sh ]; then
  ./claude-code/email-summary.sh "$REPORT_FILE"
fi

if [ -n "$NOTION_API_KEY" ] && [ -f claude-code/notion-sync.sh ]; then
  ./claude-code/notion-sync.sh "$REPORT_FILE"
fi

echo "🎉 Daily run complete: $REPORT_FILE"
