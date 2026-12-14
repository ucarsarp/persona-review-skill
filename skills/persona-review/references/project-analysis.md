# Project analysis checklist

Goal: a short, evidence-backed product profile. Read broadly but quickly; you are looking for signals about *what the product does* and *who it's for*, not reviewing code quality.

## Where to look

### Any project
- `README*`, `docs/`, `CHANGELOG*`, `CONTRIBUTING*`, `examples/`, `samples/`
- Project manifest description and keywords: `package.json`, `pyproject.toml`, `setup.cfg`, `Cargo.toml`, `go.mod` + README, `*.gemspec`, `pubspec.yaml`, `composer.json`
- Issue tracker and discussions (`gh issue list --limit 50`, if it's a GitHub repo): recurring complaints point at who uses it and where it breaks
- Git log themes (`git log --oneline -50`): what's being worked on and what keeps getting fixed
- Tests: what the authors thought was important, and what has no tests at all

### Web apps and sites
- Routes/pages: `app/`, `pages/`, `src/routes/`, `urls.py`, `routes/*.rb`, router config
- Landing page copy, pricing page, FAQ, onboarding steps, empty states
- Auth and roles: who can sign up, team/org features, admin areas
- Integrations, import/export formats, webhooks, API docs
- `i18n` / `locales/` folders, `lang` attributes, currency and date handling
- Analytics or feature-flag names (often reveal key funnels)
- Meta tags, Open Graph text, app manifest

### Mobile and desktop apps
- Store listing text, screenshots, `Info.plist` / `AndroidManifest.xml` permissions, supported OS versions and device classes (phone/tablet), orientation settings
- Navigation structure (tabs, screens), onboarding, paywalls, offline handling

### CLIs
- `--help` for every command, man pages, shell completion files
- Config file formats and defaults, environment variables, exit codes
- Install methods (brew, npm, pipx, binary) hint at the audience

### Libraries, SDKs and APIs
- Public exports / API surface, typed signatures, OpenAPI/GraphQL schema
- Getting-started snippet: the first thing every user will copy
- Supported runtimes/versions, peer dependencies, framework adapters
- Error types and messages

### Games
- Controls, platforms, difficulty modes, save system, settings, tutorial
- Target session length and audience (casual, competitive, kids)

### AI / LLM products
- What the model is asked to do (system prompts, tool definitions), input limits, file types accepted, cost controls, how errors and refusals are surfaced, any human review step

## Product profile template

```
Product:        <one line: what it is, in plain words>
Interface:      <web app | site | mobile | desktop | CLI | library/API | game | AI product | extension | mix>
Core jobs:      1) ... 2) ... 3) ...
Audience signals: <signal> (source: <file/page>) ; <signal> (source) ; ...
Business model: <free / freemium tiers / paid / OSS / internal>  — who pays vs who uses
Platforms:      <browsers, devices, OS, runtimes>
Risky areas:    <payments, auth, imports, calculations, permissions, sync, destructive actions>
How I'll run it: <live URL | local dev server command | install command | code-reading only>
```

## Red flags worth noting already

Collect these during analysis; they often become bugs later:
- Claims in copy that contradict pricing, limits or features actually present
- Version numbers or screenshots that don't match the current product
- Features listed in docs with no matching route/command/export
- Example code in README that wouldn't run against the current API
- Dead links, TODOs in user-facing text, placeholder text ("Lorem ipsum", "TBD")
