import 'package:flutter/widgets.dart';

/// Shared [RouteObserver] registered on [GoRouter] to trigger auto-refresh
/// whenever the user returns to a screen (`didPopNext`).
final RouteObserver<ModalRoute<void>> appRouteObserver =
    RouteObserver<ModalRoute<void>>();

/// Mixin that automatically invokes [onAutoRefresh] when returning to this
/// route from a pushed screen (`didPopNext`).
mixin AutoRefreshRouteMixin<T extends StatefulWidget> on State<T>
    implements RouteAware {
  ModalRoute<void>? _observedRoute;

  void onAutoRefresh();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route != null && route != _observedRoute) {
      if (_observedRoute != null) {
        appRouteObserver.unsubscribe(this);
      }
      _observedRoute = route;
      appRouteObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    if (_observedRoute != null) {
      appRouteObserver.unsubscribe(this);
    }
    super.dispose();
  }

  @override
  void didPopNext() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        onAutoRefresh();
      }
    });
  }

  @override
  void didPush() {}

  @override
  void didPop() {}

  @override
  void didPushNext() {}
}
