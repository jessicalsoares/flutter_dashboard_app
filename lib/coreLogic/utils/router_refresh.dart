import 'dart:async';
import 'package:flutter/foundation.dart';

/// Notifica o GoRouter quando há mudanças no Stream
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyOn(stream);
  }

  /// Escuta o Stream e chama notifyListeners a cada evento
  void notifyOn(Stream<dynamic> stream) {
    _subscription = stream.asBroadcastStream().listen((_) {
      notifyListeners();
    });
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
