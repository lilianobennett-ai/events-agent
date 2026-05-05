# Daily Run — Instructions for Claude

Today's date: (Claude will infer from system date)

## Task

You are the events research agent for this company (full context in your system prompt).

Read `analysed_events.json` to understand which events have already been evaluated. Do NOT re-recommend any event listed there.

Then perform the following workflow:

### Step 1 — Discover (5-10 web searches)

Search for new events matching the company's ICP, verticals, and priority regions. Search sources include:

- General web search ("agentic AI conferences 2026", "[priority vertical] events 2026")
- Sessionize (CFP listings)
- Linux Foundation events calendar
- Luma (https://lu.ma)
- AAIF (Agentic AI Foundation events)
- Bond AI city newsletters (London, NYC, SF, Berlin, Paris)
- Industry-specific aggregators (e.g., Reuters Events, Hyve Group, Informa)

Find 10-15 candidate events for the next 6 months that AREN'T already in `analysed_events.json`.

### Step 2 — Evaluate (deep research per event)

For each candidate event:

1. **Visit the official event page** to get exact dates, location, ticket prices
2. **Check the sponsor list** — cross-reference against the competitor list in your system prompt
3. **Check the speaker list / agenda** — note any named target accounts
4. **Check CFP status** — open / closed / paid sponsor only
5. **Check startup tier** — does the event offer a discount tier?

### Step 3 — Score

Apply the verdict framework from your system prompt:

- **GO** = Tier 1 ICP density, no Tier 1 competitors, geographic preference match, budget fit
- **SPONSOR** = Tier 1 ICP density justifies paid sponsorship despite cost
- **SPEAKER-FIRST** = Worth attending if speaker submission accepted, skip if not
- **WATCH** = Conditional on a pending decision (vertical priority, budget approval)
- **SKIP** = Tier 1 competitor density, off-strategy vertical, or already covered by better event

### Step 4 — Output

Write a Markdown report with the following structure:

```markdown
# Daily Events Report — [DATE]

## 30-second summary

- 2-3 events to act on most urgently
- Any competitor flags warranting CEO conversation
- Any CFP deadlines closing within 14 days

## Top recommendations (sorted: GO → SPONSOR → SPEAKER-FIRST → WATCH → SKIP)

[Full event evaluations using the format from your system prompt]

## Already-evaluated events surfaced this run (skipped per database)

[Brief list — useful for confirming the agent is working]

## Action items

- [List of CFP submissions due, urgent decisions, outreach to send]
```

### Step 5 — Update database

Append new evaluated events to `analysed_events.json` in this structure:

```json
{
  "events": [
    {
      "name": "Event name",
      "date": "2026-XX-XX",
      "location": "City",
      "verdict": "GO|SPONSOR|SPEAKER-FIRST|WATCH|SKIP",
      "evaluated_on": "YYYY-MM-DD",
      "icp_match": "HIGH|MEDIUM|LOW",
      "competitor_severity": "HOSTILE|CONTESTED|CLEAR",
      "url": "https://..."
    }
  ]
}
```

This ensures tomorrow's run won't re-evaluate today's events.

## Constraints

- Be honest about uncertainty — if sponsor list isn't public, say so
- Never invent prices or dates
- If web search rate-limits, fall back to the 5-10 events you have full data on
- Keep the daily report under 3,000 words
