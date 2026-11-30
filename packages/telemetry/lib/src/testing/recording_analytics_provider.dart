import '../analytics/analytics_event.dart';
import '../analytics/analytics_provider.dart';

/// Records calls in memory – for unit tests asserting tracking.
class RecordingAnalyticsProvider implements AnalyticsProvider {
  final List<AnalyticsEvent> events = [];
  final List<String> screens = [];
  final Map<String, String?> userProperties = {};
  String? userId;

  @override
  String get name => 'recording';

  @override
  Future<void> logEvent(AnalyticsEvent event) async => events.add(event);

  @override
  Future<void> logScreenView(String screenName, {String? screenClass}) async =>
      screens.add(screenName);

  @override
  Future<void> setUserId(String? userId) async => this.userId = userId;

  @override
  Future<void> setUserProperty(String name, String? value) async =>
      userProperties[name] = value;

  @override
  Future<void> reset() async {
    userId = null;
    userProperties.clear();
  }
}
