import 'dart:async';

import 'package:flutter/foundation.dart';

/// Notifies on every [stream] event, e.g. go_router's `refreshListenable`
/// re-running redirects when `SessionBloc.stream` emits.
final class StreamListenable extends ChangeNotifier {
  StreamListenable(Stream<Object?> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<Object?> _sub;

  @override
  void dispose() {
    unawaited(_sub.cancel());
    super.dispose();
  }
}
