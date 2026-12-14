# Edge-case catalog

Plant these on purpose during the stress pass. Pick the ones that fit the product's inputs; you don't need all of them.

## Text input
- Empty, only spaces, leading/trailing spaces
- Very long (10k+ characters), one very long word with no spaces (breaks layouts)
- Unicode: accents (é, ñ), CJK (漢字), RTL (العربية), emoji incl. combined ones (👩‍👩‍👧), zero-width characters
- Characters that break things: `' " < > & \ / %` , `<b>bold</b>`, `{{name}}`, `${x}`, newlines and tabs in single-line fields
- Look-alike duplicates: "Apple" vs "apple" vs "Apple " vs "Äpple"

## Numbers
- 0, negative, decimal, very large (1e12), many decimals, comma vs dot as decimal separator, thousands separators
- Boundaries: exactly at the limit, limit +1, limit −1
- Totals that should add up: check sums, rounding (0.1 + 0.2), percentages summing to 100, currency rounding

## Dates and time
- Today, past, far future, Feb 29, Dec 31 → Jan 1, daylight-saving change days, midnight, time zones far from UTC (UTC+14, UTC−12), different locale formats (03/04 is March or April?)
- Durations: zero, overnight spans, multi-day

## Lists and collections
- Zero items, one item, exactly the page size, page size +1, the documented maximum, far beyond it
- Duplicates, items with identical names, reordering, deleting the item currently selected, deleting the last item

## Files
- Empty file, huge file, wrong extension, right extension but wrong content, file name with spaces/unicode/very long name, same file twice, CSV with different delimiters/encodings/BOM/quoted commas/missing columns/extra columns

## Behaviour and timing
- Double click / double submit, rapid repeated actions
- Back button, refresh mid-flow, opening the same thing in two tabs and editing both
- Slow network, offline, request fails halfway
- Session expires mid-task
- Interrupt a long operation (cancel, close tab, Ctrl-C)

## People and permissions
- Logged out, wrong role, invited user before accepting, removed user with an open session, two users editing the same record

## Environment
- Narrow phone, small laptop, large monitor, zoom 200%, dark mode, reduced motion, non-English browser language, keyboard only, screen reader basics

## Domain-specific (derive from the product)
Think about what makes *this* product's data hard. Examples: a scheduling tool → overlapping events and time zones; a finance tool → refunds, partial payments, multi-currency; a media tool → odd aspect ratios and long durations; a detection/classification feature → inputs that look like a category but aren't, and inputs containing several categories at once.
