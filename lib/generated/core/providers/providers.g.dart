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
String _$authStateHash() => r'33d48471769798faf6bf1cacd24d7a4258bb76ac';

/// See also [authState].
@ProviderFor(authState)
final authStateProvider = AutoDisposeStreamProvider<AuthUser>.internal(
  authState,
  name: r'authStateProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$authStateHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AuthStateRef = AutoDisposeStreamProviderRef<AuthUser>;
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
String _$syncServiceHash() => r'33e3fe1a475402fd34aa8ba08629383067d4c8cd';

/// See also [syncService].
@ProviderFor(syncService)
final syncServiceProvider = AutoDisposeProvider<SyncService>.internal(
  syncService,
  name: r'syncServiceProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$syncServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SyncServiceRef = AutoDisposeProviderRef<SyncService>;
String _$dataConfigHash() => r'c11018927f5103bc9f359cdedb38e7a19fc40762';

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
String _$currentThemeHash() => r'4c3c33debb75c18bc8ad0dd4315954bd43353a46';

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

String _$mycaselogRouterHash() => r'6124b220148f46bbf859da754d39fff75f31ed19';

/// See also [mycaselogRouter].
@ProviderFor(mycaselogRouter)
final mycaselogRouterProvider = Provider<AppRouter>.internal(
  mycaselogRouter,
  name: r'mycaselogRouterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$mycaselogRouterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MycaselogRouterRef = ProviderRef<AppRouter>;
String _$mycaselogAuthRouterHash() =>
    r'b5d94df7498fb086bfbbd780aca4299ed80d943e';

/// See also [mycaselogAuthRouter].
@ProviderFor(mycaselogAuthRouter)
final mycaselogAuthRouterProvider = Provider<AuthRouter>.internal(
  mycaselogAuthRouter,
  name: r'mycaselogAuthRouterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$mycaselogAuthRouterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MycaselogAuthRouterRef = ProviderRef<AuthRouter>;
String _$authFlowHash() => r'43c8cd3cf8ae1635f22abd6c129f71c6381fd317';

/// See also [AuthFlow].
@ProviderFor(AuthFlow)
final authFlowProvider =
    AutoDisposeNotifierProvider<AuthFlow, AuthFlowState>.internal(
  AuthFlow.new,
  name: r'authFlowProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$authFlowHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AuthFlow = AutoDisposeNotifier<AuthFlowState>;
String _$authStateListenerHash() => r'6b8ff4c641de942b79f733081b02d2a7bedb0e3c';

/// See also [AuthStateListener].
@ProviderFor(AuthStateListener)
final authStateListenerProvider =
    AutoDisposeNotifierProvider<AuthStateListener, void>.internal(
  AuthStateListener.new,
  name: r'authStateListenerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$authStateListenerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AuthStateListener = AutoDisposeNotifier<void>;
String _$realmNotifierHash() => r'210d07e9901bedd43a0e2976bb56af1678e9236a';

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
String _$themeNotifierHash() => r'9b82fba4ad77f80b68ad109c2a46f9e2ebbcb5f4';

/// See also [ThemeNotifier].
@ProviderFor(ThemeNotifier)
final themeNotifierProvider =
    AutoDisposeNotifierProvider<ThemeNotifier, CurrentTheme>.internal(
  ThemeNotifier.new,
  name: r'themeNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$themeNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ThemeNotifier = AutoDisposeNotifier<CurrentTheme>;
String _$appInitializerHash() => r'a9378c315ce12f4e141591306cb2217c1a44f4f0';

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
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
