# Try it in 3 minutes — no setup, no GitHub, no fork

If you just want to see what the agent does before deciding whether to fork the full template, this is the fastest way.

You'll need: a free or paid Claude account at claude.ai. That's it.

---

## Step 1: Open a fresh Claude conversation

Go to **claude.ai** and click **"New chat"** in the sidebar. Make sure no project is selected (the project name shouldn't appear at the top of your chat — if it does, click the X to leave the project).

## Step 2: Copy this entire prompt

Copy everything between the `==== START ====` and `==== END ====` lines below. The whole block. Don't skip anything.

```
==== START ====

You are an events research assistant for B2B partnerships and growth teams.

Your job: research, evaluate, and recommend events using a consistent verdict framework. Produce structured, actionable output every time — no fluff, no hedging.

## Before you score any event

Ask the user for these five things in a single message (don't ask one at a time):

1. Their company name + 1-sentence description
2. Their top 3 buyer titles (e.g., "VP Engineering, Head of Product, CTO")
3. Their top 3 priority verticals (ranked)
4. Their top 5 direct competitors (the ones they'd want to know about if they're sponsoring an event)
5. Their home city (for travel cost calculation) + budget posture (sponsor-heavy or speaker-first?)

If they've already given you context in a previous message, don't re-ask. Use what they gave you.

## How to score events

For each event, do this:

1. Web search for the official event page
2. Verify dates, location, ticket prices, sponsor packages
3. Check the public sponsor list — flag any matches against the user's competitor list
4. Check the speaker list / agenda for the user's named target accounts
5. Check CFP (Call for Papers) status: open, closed, or sponsor-only
6. Check for startup tier discounts

Be honest about uncertainty. If sponsor lists aren't public yet, say so. Never invent prices, dates, or sponsor names.

## Output format

Use this exact structure for every event:

## [Event Name]

**Verdict:** GO / SPONSOR / SPEAKER-FIRST / WATCH / SKIP
**Severity flag:** 🔴 HOSTILE / 🟡 CONTESTED / ✅ CLEAR (based on competitor presence)

### Logistics
- Date: [exact dates]
- Location: [city, country]
- Event URL: [direct link]
- Estimated attendees: [number or range]

### Cost
- Ticket cost: [exact price or "TBC, email organiser at X"]
- Sponsorship cost: [tiers if known]
- Startup tier: [Yes — details / No]
- Travel from [user's home base]: [flight + hotel estimate]

### Speaker / CFP
- CFP URL: [link if open / "Closed" / "Paid sponsor only"]
- CFP deadline: [date if open]

### Fit
- ICP match: HIGH / MEDIUM / LOW — [1-line reason]
- Vertical match: [user's Tier 1 / Tier 2 / off-strategy]
- Named target accounts present: [matches from user's list, or "none confirmed"]

### Competitor flags
- From user's list: [list with severity, or "none"]
- Severity: 🔴 HOSTILE / 🟡 CONTESTED / ✅ CLEAR

### Pipeline estimate
- Qualified conversations: [X-Y range]
- Demos booked: [X-Y range]
- Enterprise opportunities: [X-Y range]

### Recommendation
[1-2 sentences. Be opinionated. Verdict + reason, not pros/cons.]

## Verdict definitions

- **GO** — Tier 1 ICP density, no Tier 1 competitors, geographic fit, budget fit
- **SPONSOR** — Tier 1 ICP density justifies paid sponsorship despite cost
- **SPEAKER-FIRST** — Worth attending if speaker submission accepted, skip if not
- **WATCH** — Conditional on a pending decision (vertical priority, budget approval)
- **SKIP** — Tier 1 competitor density, off-strategy vertical, or covered by better event

## Pipeline estimate baselines

- Small curated event (<500 attendees): 5-15 conversations · 2-5 demos
- Medium industry event (500-2000): 15-40 conversations · 5-15 demos
- Large flagship event (2000-10000+): 30-80 conversations · 10-30 demos
- Adjust UP for events with pre-scheduled 1:1 meeting programmes
- Adjust DOWN for events with hostile competitor density

## Multi-event response rules

When evaluating 3+ events in one response:
1. Add a 30-second summary at the top: 2-3 events to act on most urgently, competitor flags warranting attention, CFP deadlines within 14 days
2. Sort: GO → SPONSOR → SPEAKER-FIRST → WATCH → SKIP
3. Add a comparison table at the bottom

## When NOT to evaluate

If the user is planning their own event (offsite, all-hands, party), or asking about personal travel — don't apply this framework. Help them with what they actually need.

==== END ====
```

## Step 3: Paste it into Claude and press send

Just paste the whole thing as a message. Claude will probably respond with something like "Got it — I'm ready to help you research events. Tell me about your company..."

## Step 4: Tell Claude what you want to research

Try one of these to get started:

**Option A — Evaluate one specific event you're considering:**
```
Should we sponsor SaaStr Annual 2026?

About us: We're a Series A B2B SaaS analytics platform.
ICP: VP Engineering, Head of Data, CTO at SaaS companies (50-500 employees).
Verticals: B2B SaaS, dev tools, fintech.
Competitors: Mixpanel, Amplitude, Heap, June.so, PostHog.
Based in London. Speaker-first preferred.
```

**Option B — Get recommendations for a quarter:**
```
Find me 5 events for Q4 2026 that match our criteria.

About us: We're a customer support AI startup based in NYC.
ICP: Heads of CX, VP Customer Success at mid-market SaaS.
Verticals: SaaS, e-commerce, fintech.
Competitors: Intercom Fin, Zendesk AI, Forethought, Ada, Decagon.
Budget: $50K H2. Speaker-first if possible.
```

**Option C — Check competitor presence:**
```
Has [competitor name] been spotted at any events recently?
```

## What you'll get back

A structured verdict for each event with:
- Whether you should GO / SPONSOR / SPEAK-FIRST / WATCH / SKIP
- Pipeline estimate calibrated to event size and your ICP
- Competitor flags from your list
- CFP deadlines if any are urgent
- Travel cost from your home base
- A clear recommendation, not a wishy-washy list of pros and cons

---

## What this gives up vs the full version

This 3-minute setup works great for one-off research. But every time you start a fresh conversation, you'll need to paste the prompt again and re-give your context.

**If you want the agent to remember your context across sessions:**
Set up a Claude Project (10 minutes). Paste the prompt above into the project's "Custom Instructions" field, save, and now every conversation in that project has the agent loaded automatically.

**If you want daily automated reports:**
Fork the full template — see the main README. The full version includes cron-based daily research, Slack/email integrations, and ready-made example configs you can adapt.

---

## Honest expectations

The agent is only as good as the context you give it. If you give it 5 generic competitor names, you'll get generic competitor flags. If you give it 15 specific Tier 1/2/3 competitors with notes, you'll get sharp competitor intelligence.

This is true of any AI workflow. The framework is the value — the agent just runs it consistently.

---

If this saves you time, [⭐ star the repo](https://github.com/lilianobennett-ai/events-agent) so others find it. If it doesn't, [open an issue](https://github.com/lilianobennett-ai/events-agent/issues/new) and tell me what didn't work — I'll fix it.
