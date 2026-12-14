# Designing the 5 personas

Personas are a testing tool here, not a marketing exercise. A good persona makes you *do something different* to the product than the other four would. If two personas would click the same things and care about the same results, merge them and pick another.

## 1. Generate candidates from evidence

Look at the product profile and ask, for each signal, "who does this exist for?"

| Signal in the project | Candidate it suggests |
|---|---|
| Free tier / generous trial | Price-sensitive individual, student, hobbyist |
| Team / Org / seats pricing, invites, roles | Team lead who sets it up, team member who was invited and didn't choose it |
| Enterprise tier, SSO, audit logs, SOC2 page | IT/admin evaluating it, procurement skeptic |
| "No code needed", templates, wizards | Non-technical newcomer |
| API, CLI, webhooks, keyboard shortcuts | Power user / developer integrating it |
| Import from X / export to Y | User migrating from competitor X; user whose workflow continues in Y |
| Mobile app, responsive layout, PWA | On-the-go phone user |
| Locales, currencies, RTL | Non-English user, user in another region |
| Accessibility statement, ARIA work | Screen-reader or keyboard-only user |
| Large limits ("up to 10,000 rows") | Heavy user at the top of the limit |
| Kids/education wording | Teacher, learner, parent |
| Marketplace / two-sided | Both sides: buyer and seller, host and guest |
| Library/SDK | First-time adopter copying the quickstart; maintainer upgrading from the last major version; contributor |
| CLI | Interactive user at a terminal; CI/script user who needs exit codes and machine-readable output |
| Game | First-time player, completionist/speedrunner, casual short-session player, player using a controller or remapped keys |
| AI product | Trusting user who takes output at face value; expert who checks the output; user who pastes messy/huge input |

Also consider: the person who **administers** it vs **uses** it, the person who **receives** its output (a client reading an exported report), and the **returning** user (day 30, with lots of existing data) vs the **first-day** user.

Each candidate needs at least one cited signal. No signal, no candidate.

## 2. Score and choose

| Criterion | Question | Weight |
|---|---|---|
| Share | What fraction of real usage will this person be? | ×3 |
| Value | How much does their success matter (they pay, they decide, they bring others)? | ×2 |
| Distinct coverage | How much surface/behaviour do they test that the others don't? | ×2 |
| Breakage risk | How likely is their usage to expose bugs (scale, odd inputs, unusual devices)? | ×1 |

Score 1–5 each, compute the weighted sum, take the top 5, then run the set check:

- [ ] Every core job is used by at least one persona
- [ ] At least one newcomer and one expert
- [ ] At least one light and one heavy/large-scale user
- [ ] The dominant device/environment is represented
- [ ] No two personas have the same missions
- [ ] Optional: one plausible non-fit, if that segment is real (useful for "who not to build for")

Swap the lowest scorer for the next candidate until the set passes.

## 3. Make them concrete

Vague: "Maria, a busy marketer." Useful: "Maria, marketing lead at a 12-person agency, imports a 900-row client CSV exported from HubSpot on Monday morning, on a laptop, with 20 minutes before a client call, and needs a shareable PDF at the end."

Concrete details produce concrete tests: the 900-row CSV, the HubSpot export format, the 20-minute limit, the PDF.

For each persona, write 3–6 **missions**: specific things they'll try, phrased as actions with a success condition. Include at least one mission that pushes an edge (scale, odd input, interruption, wrong order, going back).

## 4. Keep them honest

- Don't make personas that love everything. Each has a reason to leave.
- Don't write feedback in the persona's "voice" that you didn't earn by testing. The voice is for *what they care about*, the evidence is from you.
- If the evidence shows the product clearly isn't for someone, it's fine to say so and recommend not building for them.
