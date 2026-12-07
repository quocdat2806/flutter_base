import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

Widget _app(Widget child, {ThemeData? theme}) => MaterialApp(
  theme: theme ?? AppTheme.light(),
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

void main() {
  group('theme', () {
    test('light and dark are Material 3 with semantic colors', () {
      for (final t in [AppTheme.light(), AppTheme.dark()]) {
        expect(t.useMaterial3, isTrue);
        expect(t.extension<AppSemanticColors>(), isNotNull);
        expect(t.extension<AppTokens>(), isNotNull);
      }
      expect(AppTheme.dark().brightness, Brightness.dark);
    });
  });

  testWidgets('every component renders in light and dark without errors', (tester) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    for (final theme in [AppTheme.light(), AppTheme.dark()]) {
      await tester.pumpWidget(
        _app(
          theme: theme,
          Column(
            children: [
              for (final v in AppButtonVariant.values)
                AppButton(label: v.name, variant: v, onPressed: () {}, icon: Icons.add),
              const AppButton(label: 'loading', onPressed: null, isLoading: true),
              for (final v in AppIconButtonVariant.values)
                AppIconButton(icon: Icons.favorite, variant: v, onPressed: () {}),
              const AppBadge(count: 120, child: Icon(Icons.mail)),
              for (final tone in AppTone.values) AppStatusBadge(label: tone.name, tone: tone),
              const AppListTile(title: 'Hồ sơ', leadingIcon: Icons.person, showChevron: true),
              const SizedBox(height: 300, child: AppEmptyState(title: 'Trống')),
            ],
          ),
        ),
      );
      // Indeterminate spinners never settle; advance past entrance animations.
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('AppButton shows spinner and ignores taps while loading', (tester) async {
    var taps = 0;
    await tester.pumpWidget(_app(AppButton(label: 'Gửi', onPressed: () => taps++, isLoading: true)));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Gửi'), findsNothing);
    await tester.tap(find.byType(FilledButton));
    expect(taps, 0);
  });

  testWidgets('AppDialog.confirm returns true on confirm', (tester) async {
    bool? result;
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async => result = await AppDialog.confirm(context, title: 'Xoá?'),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Xác nhận'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  testWidgets('AppSnackbar shows message with tone icon', (tester) async {
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) =>
              TextButton(onPressed: () => AppSnackbar.success(context, 'Đã lưu'), child: const Text('go')),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pump();
    expect(find.text('Đã lưu'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
  });

  testWidgets('AppBottomNav reports tapped index', (tester) async {
    int? tapped;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          bottomNavigationBar: AppBottomNav(
            currentIndex: 0,
            onTap: (i) => tapped = i,
            items: [
              AppNavItem(
                label: 'Trang chủ',
                iconBuilder: (context, color) => Icon(Icons.home, color: color),
              ),
              AppNavItem(
                label: 'Thông báo',
                badgeCount: 3,
                iconBuilder: (context, color) => Icon(Icons.notifications, color: color),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.tap(find.text('Thông báo'));
    expect(tapped, 1);
    expect(find.text('3'), findsWidgets);
    // Selected item: primary block, filled icon.
    expect(find.byIcon(Icons.home), findsOneWidget);
    final selected = tester.widget<Material>(
      find.ancestor(of: find.text('Trang chủ'), matching: find.byType(Material)).first,
    );
    expect(selected.color, AppTokens.light.color.interactivePrimary);
  });

  testWidgets('AppBrandHeader shows title, back and actions', (tester) async {
    var backs = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: AppBrandHeader(
          title: 'Lịch hẹn',
          subtitle: 'Xin chào',
          showBack: true,
          onBack: () => backs++,
          actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search))],
          child: const Text('body'),
        ),
      ),
    );
    expect(find.text('Lịch hẹn'), findsOneWidget);
    expect(find.text('Xin chào'), findsOneWidget);
    expect(find.text('body'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back));
    expect(backs, 1);
  });

  testWidgets('AppBrandHeader hides back on a root route', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppBrandHeader(title: 'Trang chủ', child: SizedBox()),
      ),
    );
    expect(find.byIcon(Icons.arrow_back), findsNothing);
  });

  testWidgets('AppLoginForm validates then submits trimmed username', (tester) async {
    (String, String)? submitted;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: AppLoginForm(
              usernameValidator: (v) => (v ?? '').isEmpty ? 'Bắt buộc' : null,
              onSubmit: (u, p) => submitted = (u, p),
              errorText: 'Sai mật khẩu',
            ),
          ),
        ),
      ),
    );
    expect(find.text('Sai mật khẩu'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Đăng nhập'));
    await tester.pump();
    expect(find.text('Bắt buộc'), findsOneWidget);
    expect(submitted, isNull);

    await tester.enterText(find.byType(EditableText).first, ' 0912345678 ');
    await tester.enterText(find.byType(EditableText).last, 'secret');
    await tester.tap(find.widgetWithText(FilledButton, 'Đăng nhập'));
    expect(submitted, ('0912345678', 'secret'));
  });

  test('AppAssets paths exist in ui_kit/assets', () {
    for (final path in [
      AppImages.background,
      AppImages.launchIcon,
      AppImages.logo,
      AppImages.onboarding,
      AppImages.otp,
      AppSvgs.home,
      AppSvgs.calendar,
      AppSvgs.notification,
      AppSvgs.notiHeader,
      AppSvgs.userSquare,
    ]) {
      expect(File(path).existsSync(), isTrue, reason: path);
    }
  });

  test('token text styles use the bundled font', () {
    expect(AppTokens.light.text.body.fontFamily, 'packages/ui_kit/Roboto');
    expect(AppTheme.light().textTheme.bodyLarge?.fontFamily, 'packages/ui_kit/Roboto');
  });

  test('empty-field label is light, floating label is emphasised', () {
    final theme = AppTheme.light();
    final t = AppTokens.light;
    final input = theme.inputDecorationTheme;
    final resting = WidgetStateProperty.resolveAs(input.labelStyle!, {});
    final floating = WidgetStateProperty.resolveAs(input.floatingLabelStyle!, {});
    expect(resting.fontWeight, FontWeight.w400);
    expect(resting.color, t.color.inputPlaceholder);
    expect(floating.fontWeight, FontWeight.w500);
    expect(floating.color, t.color.inputLabel);
  });

  testWidgets('AppPickerField picks, clears, follows loading, pages', (tester) async {
    String? value;
    var more = 0;
    Widget field(List<String> items, {bool loading = false}) => MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(
        body: StatefulBuilder(
          builder: (context, setState) => AppPickerField<String>(
            label: 'Bác sĩ',
            items: items,
            isLoading: loading,
            hasMore: true,
            onLoadMore: () => more++,
            itemTitle: (s) => s,
            value: value,
            onChanged: (v) => setState(() => value = v),
          ),
        ),
      ),
    );

    await tester.pumpWidget(field(const [], loading: true));
    await tester.tap(find.byType(InputDecorator));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Items arrive while the sheet is open.
    await tester.pumpWidget(field([for (var i = 0; i < 40; i++) 'BS $i']));
    await tester.pumpAndSettle();
    expect(find.text('BS 0'), findsOneWidget);

    await tester.drag(find.text('BS 3'), const Offset(0, -3000));
    // The footer spinner (more pages) never settles.
    await tester.pump(const Duration(seconds: 1));
    expect(more, greaterThan(0));

    await tester.tap(find.text('BS 39'));
    await tester.pumpAndSettle();
    expect(value, 'BS 39');
    expect(find.text('BS 39'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();
    expect(value, isNull);
  });
}
