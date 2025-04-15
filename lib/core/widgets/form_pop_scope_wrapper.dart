import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

typedef CanPop = bool Function();

class FormPopScopeWrapper extends StatefulWidget {
  const FormPopScopeWrapper({
    super.key,
    required this.child,
    required this.canPop,
    required this.visibilitySwitcher,
    this.warningText,
  });

  final Widget child;
  final CanPop canPop;
  final void Function(bool visible) visibilitySwitcher;
  final String? warningText;

  @override
  State<FormPopScopeWrapper> createState() => _FormPopScopeWrapperState();
}

class _FormPopScopeWrapperState extends State<FormPopScopeWrapper>
    with AutoRouteAware {
  bool _canPop = false;
  RouteData? _routeData;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _routeData ??= AutoRouter.of(context).routeData;
    AutoRouteObserver().subscribe(this, _routeData!);
  }

  @override
  void dispose() {
    if (_routeData != null) {
      AutoRouteObserver().unsubscribe(this);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _canPop,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          _showBottomBar(true);
          return;
        }

        _canPop = widget.canPop();

        if (_canPop) {
          Navigator.of(context).pop();
          return;
        }

        WidgetsBinding.instance.addPostFrameCallback((_) {
          showDialog<bool>(
            context: context,
            builder:
                (ctx) => AlertDialog(
                  content: Text(
                    widget.warningText ?? 'You have unsaved changes.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      child: const Text('Ok'),
                    ),
                  ],
                ),
          ).then((confirmed) {
            if (confirmed == true && context.mounted) {
              _canPop = true;
              Navigator.of(context).pop();
            }
          });
        });
      },
      child: widget.child,
    );
  }

  void _showBottomBar(bool visible) {
    Future<void>.delayed(
      Duration.zero,
    ).then((_) => widget.visibilitySwitcher.call(visible));
  }

  // ✅ AutoRoute lifecycle hooks
  void didPush() => _showBottomBar(false);
  void didPopNext() => _showBottomBar(false);
  void didPop() => _showBottomBar(true);
  void didPushNext() => _showBottomBar(true);
}
