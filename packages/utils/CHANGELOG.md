## 0.2.0

* `DateFormatter` uses numeric patterns without a locale: no more
  `LocaleDataException` when `initializeDateFormatting` was not called. The
  `locale` parameters and `defaultLocale` are removed; formats are created
  once.
* `withoutDiacritics` also strips combining marks (decomposed / NFD text).
* `capitalized` and `ellipsis` work on runes (no split emoji).
* Removed `IterableX.firstWhereOrNull` (use `package:collection`).
* `Throttler` measures with a `Stopwatch` (immune to clock changes).
* `Validators.password` regexes are created once.
* Pure Dart: no Flutter SDK dependency.
* Tests for dates, formatters, validators, debounce / throttle.

## 0.1.0

* Extensions: `StringX` (diacritics, search, initials, mask), `NullableStringX`,
  `DateTimeX`, `IterableX`, `MapX`.
* Formatters: `CurrencyFormatter` (VND), `DateFormatter` (+ relative labels),
  `PhoneFormatter` (Vietnamese numbers).
* Composable form `Validators` (Vietnamese messages, overridable).
* `Debouncer`, `Throttler`, `retry`.
