# Quickstart — Get running in 10 minutes

## You'll need
- A Claude Pro subscription (claude.ai)
- 5 markdown files customised for your company
- 10 minutes

## The 5 steps

### 1. Clone

```bash
git clone https://github.com/[your-org]/events-agent.git
cd events-agent
```

### 2. Pick an example to start from

```bash
# B2B SaaS / feedback tool template
cp -r examples/saas-feedback-tool/config/* config/

# Or the developer tools template
cp -r examples/dev-tools/config/* config/
```

### 3. Customise the 5 config files

Open each in your editor:

- `config/01-company.md` — Who you are, what you sell
- `config/02-icp.md` — Tier 1/2/3 buyer profiles + named target accounts
- `config/03-verticals.md` — Industries you sell into, ranked
- `config/04-competitors.md` — Tier 1/2/3 competitors to flag
- `config/05-priorities.md` — Budget, geography, already-evaluated events

Be concrete. Be ranked. The agent's quality is proportional to your config specificity.

### 4. Generate the system prompt

```bash
./scripts/build-prompt.sh
```

Output: `your-system-prompt.md`

### 5. Set up the Claude Project

1. Open **claude.ai/projects** → "Create Project"
2. Name it "[Your Company] Events Research Agent"
3. Open `your-system-prompt.md`, copy the entire contents
4. Paste into "Custom Instructions"
5. (Optional) Upload past event analysis docs to Project knowledge
6. Save

### Test it

In the project chat, type:

```
Find me 5 new events for next quarter that match our criteria.
```

You should get back a structured list of 5 events with verdicts, pipeline estimates, and competitor flags — all tailored to your config.

If it returns generic events that don't match your ICP, your config needs more specificity. Re-edit the config files and re-run `build-prompt.sh`.

## What good looks like

After the first run, you should be able to:

- Get 10 new events per query, 80%+ relevant to your ICP
- See competitor flags pull from your Tier 1/2/3 list
- Get pipeline estimates calibrated to your event size and audience
- Have CFP deadlines surfaced if any are within 30 days

## Going further

- **Daily automation:** see `claude-code/README.md` for cron-based daily runs
- **Team access:** see `docs/level-3-mcp-server.md` for MCP server setup
- **Custom output formats:** see `CONTRIBUTING.md` for Notion/Slack/Linear integrations
