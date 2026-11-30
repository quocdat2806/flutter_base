/// Design system built on Material 3 and design tokens exported from Figma.
///
/// Wrap the app with `AppTheme.light()` / `AppTheme.dark()` and use the
/// `App*` components. Read design tokens via `context.tokens`, Material
/// roles via `context.colors`, `context.textTheme`, `context.semanticColors`.
library;

// Tokens
export 'src/tokens/app_colors.dart';
export 'src/tokens/design/app_tokens.dart';
export 'src/tokens/app_motion.dart';
export 'src/tokens/app_radius.dart';
export 'src/tokens/app_shadows.dart';
export 'src/tokens/app_spacing.dart';
export 'src/tokens/app_typography.dart';

// Theme
export 'src/theme/app_theme.dart';

// Atoms
export 'src/atoms/app_avatar.dart';
export 'src/atoms/app_badge.dart';
export 'src/atoms/app_button.dart';
export 'src/atoms/app_checkbox.dart';
export 'src/atoms/app_divider.dart';
export 'src/atoms/app_field_label.dart';
export 'src/atoms/app_icon.dart';
export 'src/atoms/app_image.dart';
export 'src/atoms/app_loading.dart';
export 'src/atoms/app_radio.dart';
export 'src/atoms/app_switch.dart';
export 'src/atoms/app_text_field.dart';

// Molecules
export 'src/molecules/app_bottom_sheet.dart';
export 'src/molecules/app_dialog.dart';
export 'src/molecules/app_dropdown.dart';
export 'src/molecules/app_empty_state.dart';
export 'src/molecules/app_list_tile.dart';
export 'src/molecules/app_otp_input.dart';
export 'src/molecules/app_phone_input.dart';
export 'src/molecules/app_search_bar.dart';
export 'src/molecules/app_snackbar.dart';

// Organisms
export 'src/organisms/app_app_bar.dart';
export 'src/organisms/app_bottom_nav.dart';
export 'src/organisms/app_brand_header.dart';
export 'src/organisms/app_card.dart';
export 'src/organisms/app_drawer.dart';
export 'src/organisms/app_form.dart';
export 'src/organisms/app_login_form.dart';
export 'src/organisms/app_order_card.dart';
export 'src/organisms/app_product_card.dart';

// Animations
export 'src/animations/entrance_animation.dart';
export 'src/animations/fade_animation.dart';
export 'src/animations/scale_animation.dart';
export 'src/animations/slide_animation.dart';
