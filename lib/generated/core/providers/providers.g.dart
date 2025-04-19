// GENERATED CODE - DO NOT MODIFY BY HAND

part of '../../../core/providers/providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$firebaseAuthInstanceHash() =>
    r'0a1672f0a5f440d77d91dd9c493967c47d27c4cb';

/// Firebase Auth Instance for use all through the app
///
/// Copied from [firebaseAuthInstance].
@ProviderFor(firebaseAuthInstance)
final firebaseAuthInstanceProvider = Provider<FirebaseAuth>.internal(
  firebaseAuthInstance,
  name: r'firebaseAuthInstanceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$firebaseAuthInstanceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FirebaseAuthInstanceRef = ProviderRef<FirebaseAuth>;
String _$authServiceHash() => r'ed0872794ec8e4cb3f50cb37b9c0b9467eb51ddb';

/// See also [authService].
@ProviderFor(authService)
final authServiceProvider = AutoDisposeProvider<AuthService>.internal(
  authService,
  name: r'authServiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$authServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AuthServiceRef = AutoDisposeProviderRef<AuthService>;
String _$authUserStreamHash() => r'3ece9a23aa1c25a94e47ed1fdb338e2481eccfaa';

/// See also [authUserStream].
@ProviderFor(authUserStream)
final authUserStreamProvider = AutoDisposeStreamProvider<AuthUser>.internal(
  authUserStream,
  name: r'authUserStreamProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authUserStreamHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AuthUserStreamRef = AutoDisposeStreamProviderRef<AuthUser>;
String _$authUserHash() => r'5634bce7cbc0a3ad21b38a28d9bf2e52314cb351';

/// See also [authUser].
@ProviderFor(authUser)
final authUserProvider = AutoDisposeProvider<AuthUser>.internal(
  authUser,
  name: r'authUserProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$authUserHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AuthUserRef = AutoDisposeProviderRef<AuthUser>;
String _$dataConfigHash() => r'd537c858682ba8ffe7ae0da4f77599e6b145786a';

/// See also [dataConfig].
@ProviderFor(dataConfig)
final dataConfigProvider = AutoDisposeProvider<DataConfig>.internal(
  dataConfig,
  name: r'dataConfigProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$dataConfigHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DataConfigRef = AutoDisposeProviderRef<DataConfig>;
String _$firestoreHash() => r'0e25e335c5657f593fc1baf3d9fd026e70bca7fa';

/// firestore instance provider
///
/// Copied from [firestore].
@ProviderFor(firestore)
final firestoreProvider = AutoDisposeProvider<FirebaseFirestore>.internal(
  firestore,
  name: r'firestoreProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$firestoreHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FirestoreRef = AutoDisposeProviderRef<FirebaseFirestore>;
String _$appDirPathHash() => r'14a17662bd0eaccbffc8ed81e35e1860b968cbeb';

/// app dir path
///
/// Copied from [appDirPath].
@ProviderFor(appDirPath)
final appDirPathProvider = Provider<String>.internal(
  appDirPath,
  name: r'appDirPathProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appDirPathHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AppDirPathRef = ProviderRef<String>;
String _$appDirHash() => r'9e6e1df33029d23384e9c5046d397aa2f1b28ea0';

/// Provides the application's documents directory path.
///
/// Copied from [appDir].
@ProviderFor(appDir)
final appDirProvider = AutoDisposeFutureProvider<Directory>.internal(
  appDir,
  name: r'appDirProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appDirHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AppDirRef = AutoDisposeFutureProviderRef<Directory>;
String _$realmCollectionsHash() => r'bba3dfe2058d8114e071a3aa112a573f8d2b07c5';

/// ////////////////////////////////////////////////////////////////////
/// Data Sources
/// ////////////////////////////////////////////////////////////////////
///
/// Copied from [realmCollections].
@ProviderFor(realmCollections)
final realmCollectionsProvider = AutoDisposeProvider<RealmCollections>.internal(
  realmCollections,
  name: r'realmCollectionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$realmCollectionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RealmCollectionsRef = AutoDisposeProviderRef<RealmCollections>;
String _$firestoreCollectionsHash() =>
    r'74e2d53c3b828a281df2a92b8bcda53b7b103efb';

/// See also [firestoreCollections].
@ProviderFor(firestoreCollections)
final firestoreCollectionsProvider =
    AutoDisposeProvider<FirestoreCollections>.internal(
  firestoreCollections,
  name: r'firestoreCollectionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$firestoreCollectionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FirestoreCollectionsRef = AutoDisposeProviderRef<FirestoreCollections>;
String _$dataSourceHash() => r'573c19cbfd7753153e7241d5e0f77fa64dfa81f5';

/// See also [dataSource].
@ProviderFor(dataSource)
final dataSourceProvider = AutoDisposeProvider<DataSource>.internal(
  dataSource,
  name: r'dataSourceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$dataSourceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DataSourceRef = AutoDisposeProviderRef<DataSource>;
String _$repositoryHash() => r'05d0a9a900b3c65a6660aa138c38f6060bb735c5';

/// See also [repository].
@ProviderFor(repository)
final repositoryProvider = AutoDisposeProvider<RepositoryRegistry>.internal(
  repository,
  name: r'repositoryProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$repositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RepositoryRef = AutoDisposeProviderRef<RepositoryRegistry>;
String _$sharedPrefsHash() => r'1fdd0079e02fc97b3f57735c5d6f007185909d5b';

/// SharedPreferences provider
///
/// Copied from [sharedPrefs].
@ProviderFor(sharedPrefs)
final sharedPrefsProvider = Provider<SharedPreferences>.internal(
  sharedPrefs,
  name: r'sharedPrefsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$sharedPrefsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SharedPrefsRef = ProviderRef<SharedPreferences>;
String _$currentThemeHash() => r'b4b9845f192febf9d1f57add5bf9e5d7cac45d29';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [currentTheme].
@ProviderFor(currentTheme)
const currentThemeProvider = CurrentThemeFamily();

/// See also [currentTheme].
class CurrentThemeFamily extends Family<ThemeData> {
  /// See also [currentTheme].
  const CurrentThemeFamily();

  /// See also [currentTheme].
  CurrentThemeProvider call(
    BuildContext context,
  ) {
    return CurrentThemeProvider(
      context,
    );
  }

  @override
  CurrentThemeProvider getProviderOverride(
    covariant CurrentThemeProvider provider,
  ) {
    return call(
      provider.context,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'currentThemeProvider';
}

/// See also [currentTheme].
class CurrentThemeProvider extends AutoDisposeProvider<ThemeData> {
  /// See also [currentTheme].
  CurrentThemeProvider(
    BuildContext context,
  ) : this._internal(
          (ref) => currentTheme(
            ref as CurrentThemeRef,
            context,
          ),
          from: currentThemeProvider,
          name: r'currentThemeProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$currentThemeHash,
          dependencies: CurrentThemeFamily._dependencies,
          allTransitiveDependencies:
              CurrentThemeFamily._allTransitiveDependencies,
          context: context,
        );

  CurrentThemeProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.context,
  }) : super.internal();

  final BuildContext context;

  @override
  Override overrideWith(
    ThemeData Function(CurrentThemeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CurrentThemeProvider._internal(
        (ref) => create(ref as CurrentThemeRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        context: context,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<ThemeData> createElement() {
    return _CurrentThemeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CurrentThemeProvider && other.context == context;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, context.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CurrentThemeRef on AutoDisposeProviderRef<ThemeData> {
  /// The parameter `context` of this provider.
  BuildContext get context;
}

class _CurrentThemeProviderElement extends AutoDisposeProviderElement<ThemeData>
    with CurrentThemeRef {
  _CurrentThemeProviderElement(super.provider);

  @override
  BuildContext get context => (origin as CurrentThemeProvider).context;
}

String _$authStateHash() => r'8b03ecdb72b3cf75c16e2209992cabf774e9093c';

/// See also [AuthState].
@ProviderFor(AuthState)
final authStateProvider = NotifierProvider<AuthState, AuthStatus>.internal(
  AuthState.new,
  name: r'authStateProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$authStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AuthState = Notifier<AuthStatus>;
String _$authStateListenerHash() => r'4ddc8f434f6e6bfa3836a9f29ad252aff5a62d94';

/// See also [AuthStateListener].
@ProviderFor(AuthStateListener)
final authStateListenerProvider =
    NotifierProvider<AuthStateListener, void>.internal(
  AuthStateListener.new,
  name: r'authStateListenerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authStateListenerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AuthStateListener = Notifier<void>;
String _$realmNotifierHash() => r'de391588b44337c2c49d3181b93ddaf9ec8e29b0';

/// Provides a Realm instance based on the current DataConfig and allows updating.
///
/// Copied from [RealmNotifier].
@ProviderFor(RealmNotifier)
final realmNotifierProvider =
    AutoDisposeNotifierProvider<RealmNotifier, Realm>.internal(
  RealmNotifier.new,
  name: r'realmNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$realmNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$RealmNotifier = AutoDisposeNotifier<Realm>;
String _$appInitializerHash() => r'a3b66c88d015c65ce1d64fc5cef03e86774b609b';

/// Provides the AppInitializer for managing app startup and user changes.
///
/// Copied from [AppInitializer].
@ProviderFor(AppInitializer)
final appInitializerProvider =
    AsyncNotifierProvider<AppInitializer, void>.internal(
  AppInitializer.new,
  name: r'appInitializerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$appInitializerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AppInitializer = AsyncNotifier<void>;
String _$connectivityNotifierHash() =>
    r'1d9ec74e671a2f973ba69674b2ea446697390a44';

/// See also [ConnectivityNotifier].
@ProviderFor(ConnectivityNotifier)
final connectivityNotifierProvider = AutoDisposeAsyncNotifierProvider<
    ConnectivityNotifier, InternetConnectionStatus>.internal(
  ConnectivityNotifier.new,
  name: r'connectivityNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$connectivityNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ConnectivityNotifier
    = AutoDisposeAsyncNotifier<InternetConnectionStatus>;
String _$themeConfigHash() => r'b7f289edb7e1d1a7da62b8ae10fd755f243e43ef';

/// See also [ThemeConfig].
@ProviderFor(ThemeConfig)
final themeConfigProvider =
    AutoDisposeNotifierProvider<ThemeConfig, AppThemeConfig>.internal(
  ThemeConfig.new,
  name: r'themeConfigProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$themeConfigHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ThemeConfig = AutoDisposeNotifier<AppThemeConfig>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
