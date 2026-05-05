# Contributing

Thanks for considering a contribution! This template is useful in proportion to how many use cases it covers.

## Easy ways to contribute

### 1. Add a new industry config example

We have:
- `examples/saas-feedback-tool/` — generic B2B SaaS / feedback platform
- `examples/dev-tools/` — Developer tools / git workflow company

We'd love:
- Fintech / payments company
- Dev tools company
- Cybersecurity company
- DevOps / observability company
- Marketing tech / adtech
- Hardware / IoT
- Healthcare tech
- E-commerce platforms

To add one:

```bash
cp -r examples/saas-feedback-tool examples/your-industry
# Edit the 5 config files for that industry
# Submit a PR
```

### 2. Improve the verdict framework

Found a verdict category we're missing? File an issue with:
- The category name (e.g., "OBSERVE" — show up but no booth/speak)
- When it applies
- Example events where it would be the right call

### 3. Add a new event source integration

The agent currently searches generally. We'd love source-specific integrations for:

- **Sessionize API** — pull open CFPs by track/topic
- **Luma API** — pull upcoming events by city + tag
- **AAIF event calendar** — pull all Agentic AI Foundation events
- **Linux Foundation events** — KubeCon, AAIF, MCPCon, AGNTCon

If you build one, drop it in `claude-code/sources/` with a README.

### 4. Improve Claude Code automation

The `run-daily.sh` is intentionally simple. Improvements welcome:

- Better error handling when Claude API rate-limits
- Retry logic for failed web searches
- Token budget optimisation
- Diff-aware reporting (only show events that changed verdict)

### 5. Add output formats

Currently outputs Markdown. Pull requests for:
- Notion API sync
- Linear ticket creation for action items
- Google Calendar event drafts (book travel)
- Hubspot deal creation for "GO" events

## Style guide for configs

Keep configs **concrete and ranked**, not aspirational. Examples:

❌ Bad: "We sell to enterprises in many verticals"
✅ Good: "Tier 1: B2B SaaS (50% of pipeline). Tier 2: Fintech (30%). Tier 3: Dev tools (15%). Skip: Healthcare, Government, Education."

❌ Bad: "Our competitors are companies in our space"
✅ Good: "Tier 1 hostile direct: [3-5 specific companies]. Tier 2 legacy incumbents pivoting into our space: [2-3 named]. Tier 3 adjacent watch-list: [3-5 named]"

The agent's quality depends entirely on config specificity.

## PR process

1. Fork → branch → commit → PR
2. Title PRs as `[example] Add fintech config` or `[feature] Add Sessionize source`
3. Include before/after if you're modifying core templates
4. Keep PRs focused — one example or one feature per PR

## Code of conduct

Be kind. This is volunteer work building a tool to save people time. Assume good faith, ask questions, ship improvements.
