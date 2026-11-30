import 'package:core/core.dart';

import 'analytics_event.dart';
import 'analytics_provider.dart';

/// Facade the app talks to. Fans out to every registered provider,
/// validates names, and isolates failures so analytics can never crash or
/// block a user flow.
final class AnalyticsService {
  AnalyticsService({
    List<AnalyticsProvider> providers = const [],
    bool enabled = false,
    AppLogger? logger,
    this.strictNames = true,
  }) : _providers = List.of(providers),
       _enabled = enabled,
       _logger = logger ?? log;

  final List<AnalyticsProvider> _providers;
  final AppLogger _logger;

  /// Throws in debug (assert) when an event / param / user property name or a
  /// param value type violates GA4 rules.
  final bool strictNames;
  bool _enabled;

  static final _validName = RegExp(r'^[a-zA-Z][a-zA-Z0-9_]{0,39}$');
  static final _validPropertyName = RegExp(r'^[a-zA-Z][a-zA-Z0-9_]{0,23}$');
  static const _reservedPrefixes = ['firebase_', 'google_', 'ga_'];

  bool get isEnabled => _enabled;

  /// Off by default: nothing is sent until the app calls this with `true`
  /// (after user consent). Disabling also resets identity.
  Future<void> setEnabled({required bool enabled}) async {
    if (_enabled == enabled) return;
    if (!enabled) await reset();
    _enabled = enabled;
  }

  void addProvider(AnalyticsProvider provider) => _providers.add(provider);

  Future<void> logEvent(AnalyticsEvent event) {
    if (strictNames) {
      assert(
        _isValid(event.name),
        'Invalid analytics event name "${event.name}"',
      );
      assert(
        event.params.keys.every(_isValid),
        'Invalid param name in ${event.params.keys}',
      );
      // Firebase rejects other types (bool, lists, maps) at runtime.
      assert(
        event.params.values.every((v) => v is String || v is num),
        'Analytics param values must be String or num: ${event.params}',
      );
    }
    return _dispatch('logEvent(${event.name})', (p) => p.logEvent(event));
  }

  /// Shortcut for ad-hoc events.
  Future<void> track(String name, [AnalyticsParams params = const {}]) =>
      logEvent(AnalyticsEvent(name, params));

  Future<void> logScreenView(String screenName, {String? screenClass}) =>
      _dispatch(
        'screen($screenName)',
        (p) => p.logScreenView(screenName, screenClass: screenClass),
      );

  Future<void> setUserId(String? userId) =>
      _dispatch('setUserId', (p) => p.setUserId(userId));

  Future<void> setUserProperty(String name, String? value) {
    if (strictNames) {
      assert(
        _isValid(name, _validPropertyName),
        'Invalid analytics user property name "$name"',
      );
    }
    return _dispatch(
      'setUserProperty($name)',
      (p) => p.setUserProperty(name, value),
    );
  }

  Future<void> reset() => _dispatch('reset', (p) => p.reset());

  bool _isValid(String name, [RegExp? pattern]) =>
      (pattern ?? _validName).hasMatch(name) &&
      !_reservedPrefixes.any(name.startsWith);

  Future<void> _dispatch(
    String label,
    Future<void> Function(AnalyticsProvider provider) call,
  ) async {
    if (!_enabled || _providers.isEmpty) return;
    await Future.wait(
      _providers.map((provider) async {
        try {
          await call(provider);
        } catch (e, st) {
          _logger.e(
            '[analytics] ${provider.name}.$label failed',
            error: e,
            stackTrace: st,
          );
        }
      }),
    );
  }
}
