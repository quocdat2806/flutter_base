import 'generated/token_data.dart';

/// Spacing in logical pixels, independent of screen dimensions/ScreenUtil.
/// Step numbers are Figma identifiers, not a formula: 150 = 20, 200 = 24.
class TokenSpacing {
  const TokenSpacing();

  double call(int step) {
    final value = tokenSpacingSteps[step];
    if (value == null) {
      throw ArgumentError.value(step, 'step', 'Unknown spacing token');
    }
    return value;
  }

  double get none => call(0);
  double get xxs => call(12);
  double get xs => call(25);
  double get sm => call(50);
  double get md => call(100);
  double get lg => call(200);
  double get xl => call(300);
  double get xxl => call(400);
}
