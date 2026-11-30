import 'package:flutter_test/flutter_test.dart';
import 'package:utils/utils.dart';

void main() {
  group('StringX', () {
    test('removes Vietnamese diacritics', () {
      expect('Đặng Thị Hà ước mơ'.withoutDiacritics, 'Dang Thi Ha uoc mo');
      expect('Nguyễn Văn An'.containsIgnoringAccents('van an'), isTrue);
    });
    test('initials, masked, titleCase', () {
      expect('Nguyễn Văn An'.initials(), 'NA');
      expect('0912345678'.masked(), '******5678');
      expect('nguyễn   văn a'.titleCase, 'Nguyễn Văn A');
      expect('  '.isBlank, isTrue);
      expect((null as String?).nullIfBlank, isNull);
    });
  });

  group('PhoneFormatter', () {
    test('normalizes and validates', () {
      expect(PhoneFormatter.toLocal('+84 912-345-678'), '0912345678');
      expect(PhoneFormatter.toE164('0912345678'), '+84912345678');
      expect(PhoneFormatter.isValidVnMobile('84912345678'), isTrue);
      expect(PhoneFormatter.isValidVnMobile('0212345678'), isFalse);
      expect(PhoneFormatter.display('0912345678'), '0912 345 678');
    });
  });

  group('Validators', () {
    test('compose returns first error', () {
      final v = Validators.compose([
        Validators.required(message: 'req'),
        Validators.vnPhone(message: 'phone'),
      ]);
      expect(v(''), 'req');
      expect(v('123'), 'phone');
      expect(v('0912345678'), isNull);
    });
    test('password, otp, optional email', () {
      expect(Validators.password()('Abcdefg1'), isNull);
      expect(Validators.password()('abcdefgh'), isNotNull);
      expect(Validators.otp()('123456'), isNull);
      expect(Validators.otp()('12a456'), isNotNull);
      expect(Validators.optional(Validators.email())(''), isNull);
      expect(Validators.email()('a@b.vn'), isNull);
    });
  });

  test('CurrencyFormatter', () {
    expect(CurrencyFormatter.vnd(150000), contains('150.000'));
    expect(CurrencyFormatter.parse('150.000 ₫'), 150000);
  });

  test('DateTimeX.age', () {
    expect(DateTime(2000, 6, 15).age(at: DateTime(2026, 6, 14)), 25);
    expect(DateTime(2000, 6, 15).age(at: DateTime(2026, 6, 15)), 26);
  });

  test('IterableX', () {
    expect([1, 2, 3, 4, 5].chunked(2).toList(), [
      [1, 2],
      [3, 4],
      [5],
    ]);
    expect([1, 2, 3].separatedBy(0).toList(), [1, 0, 2, 0, 3]);
    expect(['a', 'bb', 'cc'].groupBy((s) => s.length), {
      1: ['a'],
      2: ['bb', 'cc'],
    });
  });

  test('retry stops after maxAttempts', () async {
    var calls = 0;
    await expectLater(
      retry<void>(() async {
        calls++;
        throw Exception('x');
      }, initialDelay: Duration.zero),
      throwsException,
    );
    expect(calls, 3);
  });

  group('added coverage', () {
    test('withoutDiacritics handles decomposed (NFD) text', () {
      expect('Hà Nội'.withoutDiacritics, 'Ha Noi');
      expect('Hà Nội'.containsIgnoringAccents('ha noi'), isTrue);
    });

    test('capitalized / ellipsis never split an emoji', () {
      expect('😀 vui'.ellipsis(1), '😀…');
      expect('éa'.capitalized, 'Éa');
      expect(''.capitalized, '');
      expect('Một đoạn rất dài'.ellipsis(8), 'Một đoạn…');
    });

    test('DateFormatter works without locale initialization', () {
      final d = DateTime(2026, 11, 14, 14, 5);
      expect(DateFormatter.date(d), '14/11/2026');
      expect(DateFormatter.time(d), '14:05');
      expect(DateFormatter.dateTime(d), '14:05 14/11/2026');
      expect(DateFormatter.apiDate(d), '2026-11-14');
    });

    test('DateFormatter.relative', () {
      final now = DateTime(2026, 11, 14, 12);
      String rel(Duration ago) =>
          DateFormatter.relative(now.subtract(ago), now: now);
      expect(rel(const Duration(seconds: 10)), 'Vừa xong');
      expect(rel(const Duration(minutes: 5)), '5 phút trước');
      expect(rel(const Duration(hours: 2)), '2 giờ trước');
      expect(rel(const Duration(hours: 20)), 'Hôm qua 16:00');
      expect(rel(const Duration(days: 3)), '3 ngày trước');
      expect(rel(const Duration(days: 30)), '15/10/2026');
      expect(
        DateFormatter.relative(
          now.subtract(const Duration(seconds: 1)),
          now: now,
          labels: const RelativeLabels(justNow: 'Just now'),
        ),
        'Just now',
      );
    });

    test('daysUntil, distinctBy, withoutNulls', () {
      expect(DateTime(2026, 3, 28, 23).daysUntil(DateTime(2026, 3, 30, 1)), 2);
      expect([1, 2, 1, 3].distinctBy((e) => e), [1, 2, 3]);
      expect({'a': 1, 'b': null}.withoutNulls, {'a': 1});
    });

    test('CurrencyFormatter plain / compact', () {
      expect(CurrencyFormatter.plain(150000), '150.000');
      expect(CurrencyFormatter.compact(1500000), isNotEmpty);
      expect(CurrencyFormatter.parse('abc'), isNull);
    });

    test('vnNationalId, match, length validators', () {
      expect(Validators.vnNationalId()('001234567890'), isNull);
      expect(Validators.vnNationalId()('123456789'), isNull);
      expect(Validators.vnNationalId()('12345'), isNotNull);
      var pass = 'a';
      final confirm = Validators.match(() => pass);
      expect(confirm('a'), isNull);
      pass = 'b';
      expect(confirm('a'), isNotNull);
      expect(Validators.minLength(2)('a'), isNotNull);
      expect(Validators.maxLength(2)('abc'), isNotNull);
    });

    test('Debouncer runs only the last call', () async {
      final d = Debouncer(duration: const Duration(milliseconds: 20));
      final calls = <int>[];
      d
        ..run(() => calls.add(1))
        ..run(() => calls.add(2));
      expect(d.isPending, isTrue);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(calls, [2]);
      d.dispose();
    });

    test('Throttler drops calls inside the window', () async {
      final t = Throttler(duration: const Duration(milliseconds: 30));
      var n = 0;
      expect(t.run(() => n++), isTrue);
      expect(t.run(() => n++), isFalse);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(t.run(() => n++), isTrue);
      expect(n, 2);
    });
  });
}
