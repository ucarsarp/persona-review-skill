# Verifying a bug before reporting it

A report full of false alarms gets ignored. Each bug must pass these checks.

## Checklist

1. **Reproduce twice.** Once where you found it, once from a clean state (fresh storage / new scratch folder / restarted server) with the shortest steps you can find.
2. **Is it really the product?** Rule out: your test input not containing the thing you expected, a typo in your input, a browser extension, a stale build or cache, a dev-only setting, rate limiting caused by your own testing.
3. **Is it really wrong?** Compare against something objective: the docs, the product's own copy, the input data, arithmetic, platform conventions, another screen of the same product. "I would have designed it differently" is feedback, not a bug.
4. **Find the cause if you have the code.** Search for the message, component, route or function; note `file:line` and a one-line hypothesis. Don't fix during the review unless asked.
5. **Record it** with the fields below.

## Bug record

```
ID:          B-01
Severity:    Blocker | Major | Minor | Polish
Title:       <what's wrong, in one line>
Personas:    <who hits it>
Steps:       1. ... 2. ... 3. ...
Expected:    <what should happen, and why (source)>
Actual:      <what happens, with the exact value / message / screenshot>
Frequency:   always | intermittent (n of m tries)
Likely cause: <file:line — hypothesis>   (optional)
```

## Severity guide

- **Blocker:** a core job can't be done, data is lost or corrupted, money is mis-charged, a security/privacy problem.
- **Major:** a core job gives a wrong result, or is so painful a main persona would give up; a main persona's device or environment is broken.
- **Minor:** works, but something is wrong or confusing: a wrong count, a misleading message, a missing validation that the user can recover from.
- **Polish:** typos, wrong plurals, alignment, inconsistent naming, stale copy, small visual glitches.

Polish bugs are worth listing. A product with many small mistakes feels untrustworthy, and they're usually the quickest to fix.

## Unverified

If you can't confirm something after a reasonable try, put it under "Unverified" with what you saw and what would confirm it. Never promote it to the bug table.
