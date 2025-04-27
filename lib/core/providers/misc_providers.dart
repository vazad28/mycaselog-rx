part of 'providers.dart';

/// app dir path
@Riverpod(keepAlive: true)
String appDirPath(Ref ref) {
  throw UnimplementedError();
}

/// Provides the application's documents directory path.
@riverpod
Future<Directory> appDir(Ref ref) async {
  return getApplicationDocumentsDirectory();
}

// // Define a typedef for your callback function
// typedef CheckConnectivityCallback = Future<bool> Function();

@riverpod
class ConnectivityNotifier extends _$ConnectivityNotifier {
  late final StreamSubscription<InternetConnectionStatus> subscription;

  @override
  Future<InternetConnectionStatus> build() async {
    final connectionChecker = InternetConnectionChecker.instance;

    // Get the initial connection status
    final initialStatus = await connectionChecker.connectionStatus;

    // Start listening for subsequent changes
    subscription = connectionChecker.onStatusChange.listen((
      InternetConnectionStatus status,
    ) {
      state = AsyncValue.data(status);
    });

    // Remember to cancel the subscription when it's no longer needed
    ref.onDispose(() {
      subscription.cancel();
    });

    return initialStatus; // Return the initial state
  }

  // Method to expose the current connectivity status as a callback
  bool get isConnected {
    return state.value == InternetConnectionStatus.connected;
  }
}

/// ////////////////////////////////////////////////////////////////////
/// FORM SUBMIT GENERIC PROVIDER
/// ////////////////////////////////////////////////////////////////////
// @riverpod
// Future<T> formSubmit<T>(Ref ref, Future<T> Function() futureFn) {
//   return futureFn();
// }
