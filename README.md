# sponn

Small helpers for `std.time.Duration` in [Blood](https://github.com/anomalyco/blood):
checked constructors and arithmetic, getters, predicates and a `Deadline`.

It's a stopgap. **sponn gets retired once `std.time` covers this**, so it adds no duration type
of its own: everything takes and returns `std.time.Duration` and `std.time.Instant`, and moving
to std later means renaming calls, not converting values.

It's pure (`caps: []`): no clock, no FFI and no unsafe code.

## Use it

```sh
blood pkg add github:aoprisan/sponn@v0.1.1
```

This adds to `package.blood`:

```blood
deps: [Dep { name: "sponn", source: .Git { url: "https://github.com/aoprisan/sponn.git", tag: "v0.1.1" } }]
```

sponn never reads the clock, so you pass `now` in:

```blood
let now = std.time.Instant { ns: std.sys.Clock.now() }
let deadline = sponn.Deadline.after(now, sponn.seconds(15)?)?
// later, with a fresh `now`:
let timeout_ms = sponn.to_millis_ceil(deadline.remaining(now))
```

## Status

The API is complete for what sponn sets out to do. Blood itself is
[early pre-alpha](https://github.com/anomalyco/blood#readme), with no backward compatibility
before 1.0, so sponn is only tested with the compiler version in `package.blood`.

## API

| Call | Result |
|---|---|
| `micros(n)`, `millis(n)`, `seconds(n)`, `minutes(n)`, `hours(n)`, `days(n)` | `Duration` from an `i64`; a day is exactly 24 hours |
| `plus(a, b)`, `minus(a, b)`, `times(d, n)` | `Duration` |
| `to_nanos(d)` | `i64`, exact |
| `to_micros(d)`, `to_millis(d)`, `to_seconds(d)` | `i64`, rounded toward zero: -1.9 ms is `-1` |
| `to_millis_ceil(d)` | `i64`, rounded up: 1.1 ms is `2`, -1.9 ms is `-1` |
| `is_zero(d)`, `is_negative(d)` | `bool` |
| `Deadline.after(now, d)` | `Deadline { at: Instant }` |
| `deadline.remaining(now)` | `Duration`, zero once expired |
| `deadline.is_expired(now)` | `bool`, true from the exact instant `at` |

The constructors, the arithmetic and `Deadline.after` fail with `std.Overflow` when the result
doesn't fit. `std.time.millis` and `std.time.seconds` trap instead.

Not included: parsing, formatting, dates, time zones, or an infinite duration (use
`Option<Duration>`).

## Develop

`just ci` runs `blood check`, `blood lint` and `blood test`, and GitHub Actions runs it on every
push. `package.blood` pins the compiler. The tests cover each limit by hand, and property tests
compare every operation with exact 128-bit arithmetic on random input.

## Licence

MIT, see [LICENSE](LICENSE).
