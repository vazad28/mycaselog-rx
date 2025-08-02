// import 'package:auto_route/auto_route.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part '../../generated/router/provider/router_observers.g.dart';

// class RoutesObservers {
//   RoutesObservers()
//       : casesRouteObserver = AutoRouteObserver(),
//         mediaRouteObserver = AutoRouteObserver(),
//         notesRouteObserver = AutoRouteObserver(),
//         statsRouteObserver = AutoRouteObserver(),
//         settingsRouteObserver = AutoRouteObserver(),
//         menuRouteObserver = AutoRouteObserver() {
//     debugPrint('OBSERVERS CREATED');
//   }

//   final AutoRouteObserver casesRouteObserver;
//   final AutoRouteObserver mediaRouteObserver;
//   final AutoRouteObserver notesRouteObserver;
//   final AutoRouteObserver statsRouteObserver;
//   final AutoRouteObserver settingsRouteObserver;
//   final AutoRouteObserver menuRouteObserver;
// }

// /// Important to keep alive else a new instance of the observer is creared
// /// and the didPop will not be called on route aware pages
// @Riverpod(keepAlive: true)
// AutoRouteObserver autoRoutesObserver(Ref ref) {
//   return AutoRouteObserver();
// }

// extension RouteObserverExtension on RouteObserver {
//   void popUntil(String routeName) {
//     // ignore: unnecessary_this
//     this.navigator?.popUntil((route) {
//       return route.settings.name == routeName;
//     });
//   }
// }
