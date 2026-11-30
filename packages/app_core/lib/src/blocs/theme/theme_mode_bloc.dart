import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:storage/storage.dart';

part 'theme_mode_bloc.freezed.dart';
part 'theme_mode_event.dart';

/// The user's light / dark / system choice, persisted in prefs.
///
/// ```dart
/// // Loads the saved choice by itself.
/// BlocBuilder<ThemeModeBloc, ThemeMode>(
///   builder: (context, mode) => MaterialApp(themeMode: mode, ...),
/// )
/// ```
final class ThemeModeBloc extends Bloc<ThemeModeEvent, ThemeMode> {
  ThemeModeBloc(this._prefs, {this.storageKey = 'app.theme_mode'})
    : super(ThemeMode.system) {
    on<ThemeModeLoaded>(_onLoaded);
    on<ThemeModeChanged>(_onChanged);
    add(const ThemeModeEvent.loaded());
  }

  final StorageService _prefs;
  final String storageKey;

  /// Restores the saved choice. Storage failures fall back to system mode.
  Future<void> _onLoaded(ThemeModeLoaded event, Emitter<ThemeMode> emit) async {
    try {
      final saved = await _prefs.get<String>(storageKey);
      emit(
        ThemeMode.values.firstWhere(
          (m) => m.name == saved,
          orElse: () => ThemeMode.system,
        ),
      );
    } on Exception catch (e, st) {
      addError(e, st);
    }
  }

  Future<void> _onChanged(
    ThemeModeChanged event,
    Emitter<ThemeMode> emit,
  ) async {
    emit(event.mode);
    try {
      await _prefs.set(storageKey, event.mode.name);
    } on Exception catch (e, st) {
      // The choice still applies for this session.
      addError(e, st);
    }
  }
}
