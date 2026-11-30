import 'generated/token_data.dart';

/// Radius in logical pixels. Step numbers are identifiers from Figma.
/// 175 = 28 and 200 = 24; do not calculate radii from the step number.
class TokenRadius {
  const TokenRadius();

  double call(int step) {
    final value = tokenRadiusSteps[step];
    if (value == null) {
      throw ArgumentError.value(step, 'step', 'Unknown radius token');
    }
    return value;
  }

  double get none => call(0);
  double get sm => call(25);
  double get md => call(50);
  double get lg => call(75);
  double get xl => call(100);
  double get full => tokenRadiusFull;
}
