part of 'theme_mode_bloc.dart';

@freezed
sealed class ThemeModeEvent with _$ThemeModeEvent {
  const factory ThemeModeEvent.loaded() = ThemeModeLoaded;
  const factory ThemeModeEvent.changed(ThemeMode mode) = ThemeModeChanged;
}
