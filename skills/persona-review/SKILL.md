---
name: persona-review
description: Use when the user asks to test, try, QA or review a product "as" its users (personas, roles, "in their shoes"), asks for a user-test or bug hunt of an app, site, CLI, API, library, game or tool, or wants to find small mistakes before launch. First analyses the project to work out the 5 personas most likely to use it, then exercises the real product as each of them and reports liked / didn't like / would change per persona, plus a verified, reproducible list of bugs, and offers to fix them.
user-invocable: true
argument-hint: "[product URL, app, repo path or command] [optional: your own personas]"
---

# Persona review: find the users, then break the product the way they would

The goal is to find the real mistakes in a product, big and small, by using it the way the people most likely to use it will. Two rules hold the whole way through:

1. **Personas come from evidence about this product**, not from a generic list. Work out who actually uses it before you test anything.
2. **Every finding comes from something you did, saw, typed or measured.** No imagined feedback. If you didn't run it, it doesn't go in the report.

Track progress with the task list, one item per phase below.

## Phase 1: Analyse the project (build a product profile)

Before thinking about users, understand the thing. Spend real effort here; a wrong profile gives wrong personas, and wrong personas test the wrong things.

Collect evidence from whatever exists (see `references/project-analysis.md` for the full checklist and where to look per stack):

- **What it is:** README, landing page, app store text, `package.json` / `pyproject.toml` / `Cargo.toml` description, docs, CLI `--help`.
- **Interface type:** web app, marketing site, mobile app, desktop app, CLI, API/SDK/library, browser extension, game, AI/chat product, data pipeline. This decides how you test (Phase 4).
- **Core jobs:** the 3–6 things a user comes to do. Read routes/pages, commands, public functions, menu items, onboarding steps.
- **Audience signals:** copy and tone ("for teams", "for beginners", "enterprise"), pricing tiers and limits, integrations offered, import/export formats, i18n/locales, accessibility statements, platform targets, sample data, docs examples, issue tracker and changelog themes.
- **Business model:** free, freemium, paid tiers, open source, internal tool. Who pays vs who uses.
- **Risky areas:** payments, auth, data import, file handling, calculations, permissions, sync, anything irreversible.

Write the profile in 6–10 lines (what it is, interface, core jobs, audience signals with sources, model, risky areas). If it's unclear what the product is even after looking, ask the user one question; otherwise keep going.

## Phase 2: Derive the 5 personas who will use it most

If the user named their own personas, use theirs (fill to 5 only if they ask). Otherwise follow `references/persona-design.md`. In short:

1. **List 8–12 candidate user types** that the evidence supports. Each must cite a signal from Phase 1 ("pricing has a Team tier", "README shows a Docker setup", "copy says 'no coding needed'").
2. **Score each candidate** 1–5 on:
   - *Share*: how much of real usage they will be (weight ×3)
   - *Value*: how much they matter to the product's success (paying, influential, retention) (×2)
   - *Distinct coverage*: how much new surface or behaviour they exercise that others don't (×2)
   - *Breakage risk*: how likely their way of using it exposes bugs (×1)
3. **Pick the top 5, then check the set**, swapping in the next candidate if the set is lopsided. A good set:
   - covers every core job at least once,
   - spans skill levels (at least one newcomer and one power user),
   - spans scale (at least one small/light and one large/heavy usage),
   - includes the device/environment most users have (often a phone for consumer web),
   - includes one person who is plausibly *not* a fit, if that's a real segment, so the report can say who not to build for.
4. **Write each persona** with the card in `templates/persona-card.md`: name and one-line identity, why they're here (job to be done), context (device, skill, time pressure, environment), the evidence they come from, what they'll do (concrete missions), their stress profile (scale, odd inputs, speed), and what "this works for me" means to them.

Show the 5 persona cards and the one-line reason each was chosen. Do not wait for approval unless the user asked to approve personas first; carry on and let them correct you.

## Phase 3: Plan coverage

Build a small coverage matrix: rows are the core jobs and cross-cutting areas (onboarding, errors, outputs/exports, settings, mobile/responsive, accessibility, performance, copy accuracy), columns are the 5 personas. Mark which persona's missions cover which cell. Every row needs at least one mark; if a row has none, add a mission to the persona most likely to hit it.

Plan **one deep shared pass** (setup, first-run, the hardest stress test) and then **persona missions** that only add what's new for that persona. This is much cheaper than five full walk-throughs and finds more, because each persona looks for different things.

## Phase 4: Test the real product

Use the playbook for the interface type in `references/test-playbooks.md` (web, mobile, desktop, CLI, API/library, game, AI product, extension). Common rules:

- **Use the real thing.** Live site or a local build/dev server; for libraries and CLIs, actually install and run them in a scratch folder. If nothing can run, say so and fall back to a code-reading review (clearly labelled as such in the report).
- **Start clean.** Fresh browser storage, new account or empty config, so you see what a new user sees.
- **Shared pass first:**
  1. First contact: landing page / README / install. Does the promise match what's there? Any stale claims, broken links, version or price mismatches?
  2. Happy path with a small, realistic input. Note what's genuinely good too.
  3. Stress pass at the scale of the heaviest persona, with edge cases **deliberately planted** from `references/edge-case-catalog.md` (empty, huge, unicode, duplicates, invalid, boundary values, slow network, back button, double submit...). Planted cases are how you find wrong detections and missing validation. Time it.
  4. Cross-check numbers: totals, counts, dates, units, estimates and summaries must agree with each other and with the input.
- **Then each persona's missions**, in character: the newcomer doesn't read docs and clicks the obvious thing; the power user uses keyboard, bulk actions and exports; the mobile user is on a narrow screen with a thumb; the team user shares and collaborates; the skeptic checks claims.
- **Keep an evidence log as you go** (exact values, screenshots, commands and their output, console errors). The report quotes it.
- **Safety:** never enter real payment details, real credentials of other services, or personal data; looking at a checkout page is fine, paying is not. Don't run destructive actions against production data. Don't hammer production with load tests. Clean up test data you created.

## Phase 5: Verify every bug before you report it

For each suspected bug, follow `references/bug-verification.md`:

- Reproduce it a second time from a clean state with minimal steps.
- Rule out your own mistake (wrong input, test data missing the feature, environment issue).
- When you have the code, find the likely cause (file and line) — it makes the fix fast.
- Assign severity: **Blocker** (core job impossible / data loss / security), **Major** (core job wrong or very painful for a main persona), **Minor** (works but wrong or confusing), **Polish** (copy, alignment, small inconsistencies). Small things count: typos, off-by-one counts, wrong plurals, misaligned buttons, stale copy are exactly what this review exists to catch.
- Mark anything you couldn't confirm as *Unverified* in a separate list, or drop it. Never present a guess as a bug.

## Phase 6: Write the report

Use `templates/report.md`. Save it as `persona-review-report.md` in the project (or the folder the user picked), and give the summary in chat. Structure:

1. **Bottom line** (2–3 sentences): who it's really for, who will love it, who will leave and why, and the single most important fix.
2. **Product profile and personas**: the short profile and the 5 personas with why each was chosen.
3. **Per persona** (in order of share): *Liked*, *Didn't like*, *Would change or remove* (the one or two changes that matter most to this person). Each point cites evidence. Different personas must care about different things; if two sections read the same, the personas were too similar.
4. **Bugs found**, sorted by severity, as a table: ID, severity, title, personas affected, steps to reproduce, expected vs actual, likely cause (file:line if known).
5. **Unverified / needs a decision**: things you suspect but couldn't confirm, and product questions that aren't bugs.
6. **Coverage**: what was tested, and what wasn't (and why), so nobody assumes more was checked than was.

## Phase 7: Offer to fix, then fix properly

End by offering to fix the bugs, blockers first. When fixing (and the user agrees):

- Fix one bug at a time; reproduce, fix, then re-run the exact reproduction steps to confirm.
- Add a regression test where the project has tests.
- After the batch, re-run the shared happy path to make sure nothing else broke.
- Update the report: mark each bug Fixed / Not fixed with a one-line note.

## Common mistakes to avoid

- Generic personas ("a student", "a busy professional") with no link to this product's evidence.
- Five shallow walkthroughs instead of one deep pass plus targeted missions.
- Feedback that could be written without opening the product.
- Reporting a bug you saw once and didn't reproduce.
- Only testing the happy path with tidy sample data.
- Forgetting mobile, empty states, error states and the copy.
- Hiding what you didn't test.
