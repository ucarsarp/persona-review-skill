# Test playbooks by interface type

Pick the playbook(s) that match the product. Many products are a mix (a web app with an API, a CLI with a library). Use whatever browser/automation tools your agent has: a built-in browser, Playwright, Chrome DevTools, a mobile simulator, or plain shell commands.

## Web app / website

1. **Clean start:** clear cookies/local storage, private window, no extensions.
2. **First contact:** landing, features, pricing, docs, footer links. Check every link and CTA lands somewhere real. Compare claims across pages (limits, prices, feature names).
3. **Sign-up / onboarding:** with test credentials only. Try: weak/invalid email, existing email, back button mid-flow, refresh mid-flow, closing and returning.
4. **Core jobs:** happy path, then the edge-case catalog. Watch the console and network panel for errors, 4xx/5xx, failed requests and slow calls.
5. **State coverage:** empty state, loading state, error state (go offline / block a request), partial data, very full state.
6. **Forms:** required fields, max lengths, paste, autofill, Enter key, double submit, validation messages that appear and clear correctly.
7. **Navigation:** deep links, refresh on every page, back/forward, opening in new tab, 404 page, logged-out access to logged-in URLs.
8. **Outputs:** exports, downloads, print, share links (open them logged out), emails sent (if testable).
9. **Responsive:** 375px phone, 768px tablet, wide desktop. Check horizontal overflow (`document.documentElement.scrollWidth > innerWidth`), cut-off buttons, tap target sizes, sticky elements covering content, the on-screen keyboard covering inputs.
10. **Accessibility quick pass:** tab through the main flow with keyboard only, visible focus, labels on inputs, alt text, contrast on key text, headings order, `prefers-reduced-motion`, zoom to 200%.
11. **Performance quick pass:** time first load and the heaviest action; note anything over ~3s with no feedback.
12. **Copy:** typos, inconsistent names for the same thing, wrong plurals ("1 items"), placeholder text, dates/currency in the wrong format.

## Mobile app

- Fresh install, permission prompts (deny them too), onboarding, rotate, background and resume, kill and relaunch (is state kept?), airplane mode, slow network, small and large phones, dynamic text size, dark mode, system back gesture, deep links, push notification taps.

## Desktop app

- First launch, window resize to small sizes, multiple windows, keyboard shortcuts and menus, file open/save dialogs, unsaved-changes prompts, quit with work in progress, relaunch state, high-DPI, dark mode, offline.

## CLI

- Install exactly as the README says, in a clean scratch folder.
- `--help` / `-h` / no arguments / unknown flag / `--version`.
- Happy path from the README, copied literally.
- Bad input: missing files, unreadable files, empty files, huge files, paths with spaces and unicode, stdin vs file.
- Exit codes (`echo $?`) on success and each failure; errors go to stderr; `--json` or quiet modes parse cleanly.
- Non-interactive use (piped, no TTY, CI env); Ctrl-C mid-run leaves no corrupt state; re-running is safe (idempotent?).
- Config: missing, malformed, conflicting env var and flag.

## Library / SDK / API

- Fresh project, install the package as documented, run the quickstart **exactly as written**. This alone finds many bugs.
- Each documented example: does it run, does the output match the docs?
- Types: do the published types match runtime behaviour? Optional vs required params.
- Bad input: null/undefined, wrong types, empty collections, huge inputs, concurrency, timeouts, retries.
- Error messages: are they actionable, typed, and do they leak secrets?
- For HTTP APIs: auth missing/expired, pagination edges (empty page, last page), rate limits, idempotency, invalid JSON, wrong content type, status codes matching the docs/schema.
- Versioning: does the upgrade guide from the previous major version actually work?

## Game

- First-time play without reading anything: is the goal clear in 30 seconds?
- Controls: keyboard, mouse, touch, controller if supported; remapping; pausing.
- Edge play: spam inputs, move into corners and walls, pause during transitions, lose on purpose, win as fast as possible.
- Save/load, quit mid-level, resolution and window changes, audio settings, frame rate under load.
- Difficulty curve for a casual player vs an expert.

## AI / LLM product

- Typical input, then messy input (typos, mixed languages, huge paste, empty), then adversarial-but-harmless input (contradictory instructions, asking for something out of scope).
- Check outputs against ground truth you know; count factual errors.
- Same input twice: is the variance acceptable?
- Long sessions: does it lose context, does cost/latency grow?
- How failures, refusals and timeouts are shown to the user; can they retry without losing work?

## Browser extension

- Install, permissions requested vs needed, behaviour on many kinds of sites (heavy SPA, plain page, PDF, internal browser pages), conflicts with page styles, update/disable/re-enable, multiple windows and incognito.

## When nothing can run

Say so clearly. Do a code-reading review instead: trace each persona's missions through the code paths, look for unhandled branches, missing validation, inconsistent copy and calculation errors. Label every finding as "found by reading code, not reproduced".
