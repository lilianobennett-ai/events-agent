# Claude Code Daily Automation

This directory contains scripts to run the events agent on a schedule using Claude Code (claude.ai/code).

## Why Claude Code?

The Claude Project (Level 1) requires you to manually open it each day. Claude Code lets you schedule the agent to run automatically and write reports to disk, Notion, Slack, or email.

## What it does

Each morning at 8am (configurable via cron):

1. Reads `your-system-prompt.md` for context
2. Reads `analysed_events.json` for the running database of events already evaluated
3. Searches the web for new events matching your ICP
4. Scores each new event using the verdict framework
5. Appends to `analysed_events.json`
6. Writes a daily Markdown report to `daily-reports/YYYY-MM-DD.md`
7. (Optional) Posts summary to Slack or sends email

## Setup (~30 minutes)

### Install Claude Code

```bash
# macOS / Linux
curl -fsSL https://claude.ai/code/install | sh

# Verify
claude --version
```

### Configure

```bash
# From project root
cp claude-code/.env.example claude-code/.env
# Edit .env with your ANTHROPIC_API_KEY
```

### Test the daily run manually

```bash
cd claude-code
./run-daily.sh
```

This should produce a new file in `daily-reports/`.

### Schedule with cron

```bash
crontab -e
```

Add:

```cron
0 8 * * * cd /path/to/events-agent && ./claude-code/run-daily.sh >> ./claude-code/cron.log 2>&1
```

This runs at 8am every day. Logs go to `cron.log` for debugging.

## Cost estimate

Each daily run uses roughly:
- 10 web searches @ ~$0.05 each = $0.50
- 1 Claude API call with full context (~30K tokens input, ~5K output) = ~$0.50
- Total: **~$1.00/day** ($30/month)

Heavy weeks with deep dives can hit $3-5/day.

## Files

| File | Purpose |
|---|---|
| `run-daily.sh` | The daily cron entry point |
| `daily-prompt.md` | The instruction Claude Code follows each day |
| `analysed_events.json` | Running database of events (don't edit by hand) |
| `daily-reports/` | Output directory — one Markdown file per day |
| `slack-webhook.sh` | (Optional) post daily summary to Slack |
| `email-summary.sh` | (Optional) email daily summary |

## Slack integration

To post the daily summary to a Slack channel:

1. Create a Slack incoming webhook: https://api.slack.com/messaging/webhooks
2. Add to `.env`: `SLACK_WEBHOOK_URL=https://hooks.slack.com/services/...`
3. Uncomment the Slack call in `run-daily.sh`

## Email integration

For email, install `mail` (Linux) or use SendGrid/SES. See `email-summary.sh` for an SMTP-based example.

## Notion integration

To write daily reports as Notion pages, set `NOTION_API_KEY` and `NOTION_DATABASE_ID` in `.env`. See `notion-sync.sh`.
