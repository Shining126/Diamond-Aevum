import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Route observer that also counts the routes still animating out.
///
/// `RouteAware.didPopNext` fires when a sheet *starts* closing. The native iOS
/// Liquid Glass bar must wait for [closingRoutes] to return to zero, otherwise
/// a slice of it is drawn through the sheet that is still sliding away.
class AppRouteObserver extends RouteObserver<ModalRoute<void>> {
  final ValueNotifier<int> _closingRoutes = ValueNotifier<int>(0);

  ValueListenable<int> get closingRoutes => _closingRoutes;

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (route is TransitionRoute<dynamic>) {
      _closingRoutes.value++;
      route.completed.whenComplete(() => _closingRoutes.value--);
    }
    super.didPop(route, previousRoute);
  }
}

final AppRouteObserver appRouteObserver = AppRouteObserver();
