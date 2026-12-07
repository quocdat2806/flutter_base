/// Design system built on Material 3 and design tokens exported from Figma.
///
/// Wrap the app with `AppTheme.light()` / `AppTheme.dark()` and use the
/// `App*` components. Read design tokens via `context.tokens`, Material
/// roles via `context.colors`, `context.textTheme`, `context.semanticColors`.
library;

// Tokens
export 'src/tokens/design/app_tokens.dart';
export 'src/tokens/app_colors.dart';

// Assets
export 'src/assets/app_assets.dart';

// Theme
export 'src/theme/app_theme.dart';

// Atoms
export 'src/atoms/app_badge.dart';
export 'src/atoms/app_button.dart';
export 'src/atoms/app_svg_icon.dart';

// Field label (shared by every form field)
export 'src/widgets/input/label_input.dart';

// Molecules
export 'src/molecules/app_dialog.dart';
export 'src/molecules/app_empty_state.dart';
export 'src/molecules/app_glass_card.dart';
export 'src/molecules/app_list_tile.dart';
export 'src/molecules/app_picker_field.dart';
export 'src/molecules/app_snackbar.dart';

// Organisms
export 'src/organisms/app_bottom_nav.dart';
export 'src/organisms/app_brand_header.dart';
export 'src/organisms/app_login_form.dart';
export 'src/organisms/app_login_scaffold.dart';

// Keyboard (iOS in-app keystroke UI for the password field)
export 'src/widgets/keyboard/in_app_keyboard.dart';
