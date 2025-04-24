part of 'providers.dart';

/// Riverpod provider to use the dialog service
@Riverpod(keepAlive: true)
DialogService dialogService(Ref ref) {
  final rootContext = AppVars.appRootNavigatorKey.currentContext;

  if (rootContext == null) throw FlutterError('Root context not available');
  return DialogService(rootContext);
}

class DialogService {
  DialogService(BuildContext rootContext) : _rootContext = rootContext;

  final BuildContext _rootContext;
  BuildContext get rootContext => _rootContext;

  /// show snackbar
  void showSnackBar(String message, {String? actionText}) {
    return _rootContext.showSnackbar(message, actionText: actionText);
  }

  /// for info dialog
  Future<void> showInfoDialog(String message) {
    return _rootContext.showInfoDialog(message);
  }

  Future<void> showLoadingDialog<T>({
    required Future<T> Function() future,
    String? message,
  }) async {
    unawaited(
      showDialog<bool>(
        context: _rootContext,
        barrierDismissible: false,
        builder: (ctx) {
          return AlertDialog(
            content: Loading(
              text: message,
              showSpinner: true,
            ),
          );
        },
      ),
    );

    try {
      await future();
      if (_rootContext.mounted) {
        Navigator.of(_rootContext).pop();
      }
    } catch (e) {
      if (_rootContext.mounted) Navigator.of(_rootContext).pop();
      rethrow;
    }
  }

  /// confirm dialog
  Future<bool> showConfirmDialog(
    String message, {
    String? title,
    String? defaultActionText,
    String? cancelActionText,
  }) {
    return _rootContext.showConfirmDialog(
      message,
      title: title,
      defaultActionText: defaultActionText,
      cancelActionText: cancelActionText,
    );
  }

  /// open date picker
  Future<DateTime?> openDatePicker({
    required DateTime initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    DatePickerMode? initialDatePickerMode,
    Widget Function(BuildContext, Widget?)? builder,
  }) {
    return _rootContext.openDatePicker(
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      initialDatePickerMode: initialDatePickerMode,
      builder: builder,
    );
  }

  /// Form submit
  Future<T> runBusyResult<T extends Object>(
    Future<T> future, {
    String? message,
    int? delay,
  }) async {
    Timer? timer;

    final dialog = showModalBottomSheet<void>(
      isDismissible: false,
      context: _rootContext,
      builder: (context) {
        return LoadingBottomSheet(text: message ?? 'submitting..');
      },
    );

    /// start the timer
    timer = Timer(const Duration(seconds: 10), () {
      _rootContext.showSnackbar('Server request timed out');
      Navigator.of(_rootContext).pop();
    });

    if (delay != null) {
      await Future<void>.delayed(Duration(milliseconds: delay));
    }

    return future.then((result) {
      timer?.cancel();
      if (_rootContext.mounted) Navigator.of(_rootContext).pop();
      return dialog.then((_) async {
        await Future<void>.delayed(const Duration(milliseconds: 300));
        return result;
      });
    }).catchError((Object err, st) {
      if (_rootContext.mounted) Navigator.of(_rootContext).pop();
      if (_rootContext.mounted) _rootContext.showInfoDialog(err.toString());
      return Future<T>.error(err);
    });
  }

  /// share files
  Future<ShareResult> shareFile(
    List<String> filePaths,
    String title,
  ) {
    final xFiles = filePaths.map(XFile.new).toList();
    final shareParams = ShareParams(text: title, files: xFiles);
    return SharePlus.instance.share(shareParams);
  }

  /// Local auth dialog
  // Future<bool> localAuth() async {
  //   try {
  //     final localAuth = LocalAuthentication();
  //     final isAuthenticated = await localAuth.authenticate(
  //       localizedReason: S.current.biometricAuthMessage,
  //       options: const AuthenticationOptions(
  //         stickyAuth: true,
  //       ),
  //     );
  //     if (isAuthenticated) return true;
  //     return false;
  //   } on PlatformException catch (e) {
  //     await showInfoDialog(e.toString());
  //     return false;
  //   } catch (err) {
  //     showSnackBar(err.toString());
  //     return false;
  //   }
  // }
}
