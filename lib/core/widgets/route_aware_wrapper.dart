import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

enum RouteStatus { pushed, popped, pushedNext, poppedNext }

class BottomNavbarAwareWrapper extends StatefulWidget {
  const BottomNavbarAwareWrapper({
    required this.child,
    required this.onRouteStatus,
    super.key,
  });

  final Widget child;
  final void Function(RouteStatus status) onRouteStatus;

  @override
  State<BottomNavbarAwareWrapper> createState() => _RouteAwareWrapperState();
}

class _RouteAwareWrapperState extends State<BottomNavbarAwareWrapper>
    with AutoRouteAware {
  AutoRouteObserver? _routeObserver;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final observer =
        RouterScope.of(context).firstObserverOfType<AutoRouteObserver>();
    if (observer != null) {
      _routeObserver = observer;
      _routeObserver!.subscribe(this, AutoRouter.of(context).routeData);
    } else {
      debugPrint('No AutoRouteObserver found');
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;

  void _showBottomBarNav(RouteStatus routeStatus) {
    Future.microtask(() => widget.onRouteStatus(routeStatus));
  }

  @override
  void didPush() {
    _showBottomBarNav(RouteStatus.pushed);
    super.didPush();
  }

  @override
  void didPopNext() {
    _showBottomBarNav(RouteStatus.poppedNext);
    super.didPopNext();
  }

  @override
  void didPushNext() {
    _showBottomBarNav(RouteStatus.pushedNext);
    super.didPushNext();
  }

  @override
  void didPop() {
    _showBottomBarNav(RouteStatus.popped);
    super.didPop();
  }

  @override
  void dispose() {
    _routeObserver?.unsubscribe(this);
    super.dispose();
  }
}
