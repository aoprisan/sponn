# sponn

A tiny Blood library over `std.time.Duration`. It's a stopgap until `std.time` covers this, so
keep it small. See `README.md` for the API and `AGENTS.md` for the Blood guides.

Run `just ci` (check, lint, test) before you commit. Don't tag a release unless all three pass.

## Design rules

- Don't define a new duration type. Public signatures use `std.time.Duration` and
  `std.time.Instant`.
- Write free functions in `namespace sponn`. No operators: Blood has no arithmetic overloading.
- All access to `.ns` stays in the "Raw nanoseconds" section of `sponn.blood`. That includes
  `Duration { ns: .. }` and `Instant { ns: .. }` literals, and it includes tests, which call the
  section's private helpers. std plans to make the field private, so this must be the only place
  to fix.
- Overflow never wraps or traps. Use checked arithmetic that fails with `std.Overflow`.
- Keep `caps: []`: no clock, no FFI, no unsafe. Callers pass `now` in.
- Getters round toward zero, except `to_millis_ceil`, which rounds up.
- Out of scope: parsing, formatting, dates, time zones, and an infinite duration (use
  `Option<Duration>`).
- When std gains one of these helpers with the same overflow behaviour, point users to it.
