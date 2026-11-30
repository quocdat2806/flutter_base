# utils

Small helpers with no business logic: string and date extensions,
Vietnamese formatters, form validators, debounce / throttle / retry. Every
app and package may use it; pure Dart (only `intl`), depends on nothing in
the workspace.

```dart
import 'package:utils/utils.dart';
```

## Layout

```
lib/src/
  extensions/string_extensions.dart     StringX, NullableStringX
  extensions/date_time_extensions.dart  DateTimeX
  extensions/iterable_extensions.dart   IterableX, MapX
  formatters/currency_formatter.dart    CurrencyFormatter
  formatters/date_formatter.dart        DateFormatter, RelativeLabels
  formatters/phone_formatter.dart       PhoneFormatter
  validators/validators.dart            Validators, Validator
  async/debouncer.dart                  Debouncer, Throttler, retry
```

## Strings

```dart
'Đặng Thị Hà'.withoutDiacritics;              // 'Dang Thi Ha' (NFC or NFD input)
'Nguyễn Văn An'.containsIgnoringAccents('van an'); // true (search)
'Nguyễn Văn An'.initials();                   // 'NA' (avatar)
'nguyễn   văn a'.titleCase;                   // 'Nguyễn Văn A'
'0912345678'.masked();                        // '******5678'
'Một đoạn rất dài'.ellipsis(8);               // 'Một đoạn…' (never splits an emoji)
'  '.isBlank;                                 // true
formValue.nullIfBlank;                        // null for blank optional fields
```

## Dates

```dart
birthDate.age();                     // whole years
a.isSameDay(b); d.isToday; d.startOfDay; d.endOfDay;
a.daysUntil(b);                      // calendar days, DST-safe

DateFormatter.date(d);               // 14/11/2026
DateFormatter.time(d);               // 14:05
DateFormatter.dateTime(d);           // 14:05 14/11/2026
DateFormatter.apiDate(d);            // 2026-11-14
DateFormatter.relative(d);           // Vừa xong, 5 phút trước, Hôm qua 14:05...
```

`DateFormatter` uses numeric patterns only, which need no locale data: no
`initializeDateFormatting` call, nothing can throw. Labels of `relative` are
Vietnamese; pass `RelativeLabels(...)` for another language. Formats that
spell out month or weekday names would need `initializeDateFormatting` at
startup; none exist today.

Collections: `groupBy`, `distinctBy`, `chunked`, `separatedBy`, `withoutNulls`.
For `firstWhereOrNull` use `package:collection` (not duplicated here, to keep
imports unambiguous).

## Money and phones

```dart
CurrencyFormatter.vnd(150000);       // 150.000 ₫
CurrencyFormatter.plain(150000);     // 150.000
CurrencyFormatter.compact(1500000);  // 1,5 Tr
CurrencyFormatter.parse('150.000 ₫'); // 150000

PhoneFormatter.toLocal('+84 912-345-678'); // 0912345678
PhoneFormatter.toE164('0912345678');       // +84912345678
PhoneFormatter.isValidVnMobile('84912345678'); // true
PhoneFormatter.display('0912345678');      // 0912 345 678
```

## Form validators

Signature `String? Function(String?)`, so they plug into
`TextFormField.validator`. Messages are Vietnamese; pass `message:` (e.g. a
localized string) to override.

```dart
TextFormField(
  validator: Validators.compose([
    Validators.required(),
    Validators.vnPhone(),
  ]),
);

Validators.optional(Validators.email());        // empty is fine
Validators.password(minLength: 8);              // upper + lower + digit
Validators.match(() => passwordCtrl.text);      // confirmation
Validators.otp(length: 6);
Validators.vnNationalId();                      // CCCD (12) / CMND (9)
Validators.minLength(2); Validators.maxLength(50); Validators.digitsOnly();
```

## Async

```dart
final search = Debouncer(duration: const Duration(milliseconds: 400));
onChanged: (q) => search.run(() => bloc.add(SearchChanged(q)));
// dispose(): search.dispose();

final submit = Throttler();                     // one tap per 800 ms (clock-change safe)
onPressed: () => submit.run(() => bloc.add(const Submitted()));

final value = await retry(
  () => device.connect(),
  maxAttempts: 3,
  retryIf: (e) => e is TimeoutException,
);
```

HTTP calls already retry in `ApiClient`; use `retry` for other work
(devices, platform channels).

## Testing

```bash
cd packages/utils && fvm flutter test
```
