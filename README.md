# persona-review

An agent skill that finds the bugs your users would find, before they do.

Point your AI coding agent at any project (web app, site, mobile app, CLI, library, API, game, AI product) and it will:

1. **Analyse the project** — README, routes, pricing, docs, commands, issues — and write a short product profile.
2. **Work out the 5 personas most likely to use it**, from evidence in the project, scored by share of usage, value, coverage and breakage risk.
3. **Test the real product** as those personas: one deep shared pass with planted edge cases, then targeted missions per persona.
4. **Verify every bug** (reproduced twice, cause located when the code is there) and grade it Blocker / Major / Minor / Polish.
5. **Write a report** (`persona-review-report.md`) with per-persona feedback, a reproducible bug table, and what was and wasn't tested.
6. **Offer to fix the bugs**, one at a time, re-verifying each fix.

It catches the small stuff too: wrong counts, "1 items", stale pricing copy, overflowing buttons on phones, broken links, totals that don't add up.

## Install

### Claude Code — as a plugin

```
/plugin marketplace add ucarsarp/persona-review-skill
/plugin install persona-review@persona-review-skill
```

### Claude Code — as a plain skill

```bash
git clone https://github.com/ucarsarp/persona-review-skill.git
```

```bash
./persona-review-skill/install.sh
```

Use `./install.sh --project` to install into the current project's `.claude/skills/` instead (commit it so your team gets it too).

### Other agents

The skill is plain Markdown in the [Agent Skills](https://agentskills.io) format (`SKILL.md`), so it works with any agent that loads skills from a folder. Copy `skills/persona-review/` into that agent's skills directory, for example:

```bash
./install.sh --dir ~/.codex/skills
```

If your agent has no skills support, paste the contents of `skills/persona-review/SKILL.md` into its instructions file (`AGENTS.md`, `.cursorrules`, etc.).

## Use

In your project, ask your agent:

```
/persona-review
```

or in plain words:

- "Do a persona review of this app."
- "Test https://my-app.example as its users would and find bugs."
- "Review this CLI as the people who'd use it."
- "Persona review, but use these roles: teacher, student, school admin."

For the best results, give the agent a way to actually use the product: a live URL or a dev server it can start, and browser tools (built-in browser, Playwright MCP, Chrome DevTools MCP). Without a way to run it, the skill falls back to a clearly labelled code-reading review.

## Free core vs full version

This repo is the **free core version**: the full 7-phase workflow in one `SKILL.md`.

```
skills/persona-review/
└── SKILL.md                         # the workflow (7 phases)
```

The **full version** is on [Agensi](https://www.agensi.io/skills/persona-review-find-bugs-the-way-your-users-would) and adds:

- Test playbooks per interface: web, mobile, desktop, CLI, library/API, game, AI product, extension
- Persona design guide: signals, candidates, scoring and set checks for the final 5
- Project-analysis checklist per stack
- Edge-case catalog of inputs and behaviours to plant on purpose
- Bug-verification rules and severity guide
- Persona card and report templates

## Safety

The skill tells the agent never to enter real payment details or real credentials, never to run destructive actions against production data, not to load-test production, and to clean up any test data it creates.

## Contributing

Issues and PRs welcome.

## License

MIT
