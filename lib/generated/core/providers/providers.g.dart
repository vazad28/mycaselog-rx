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
String _$authServiceHash() => r'9e9efb2e6bb52b378c7ae70647b6b3116194f473';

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
String _$realmDatabaseHash() => r'987951923361388712e0be666ea98e90af6bc249';

/// See also [realmDatabase].
@ProviderFor(realmDatabase)
final realmDatabaseProvider = FutureProvider<RealmDatabase>.internal(
  realmDatabase,
  name: r'realmDatabaseProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$realmDatabaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RealmDatabaseRef = FutureProviderRef<RealmDatabase>;
String _$dbHash() => r'acb4b5d97806975cbceb42e634f4c11c3630b119';

/// See also [db].
@ProviderFor(db)
final dbProvider = Provider<Collections>.internal(
  db,
  name: r'dbProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$dbHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DbRef = ProviderRef<Collections>;
String _$appStartUpHash() => r'2172483bf8cb3803005c42e9ac7da61720a7b22d';

/// See also [appStartUp].
@ProviderFor(appStartUp)
final appStartUpProvider = AutoDisposeFutureProvider<void>.internal(
  appStartUp,
  name: r'appStartUpProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appStartUpHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AppStartUpRef = AutoDisposeFutureProviderRef<void>;
String _$dialogServiceHash() => r'21511fc3836f57379a298b22021a124e6215cef2';

/// Riverpod provider to use the dialog service
///
/// Copied from [dialogService].
@ProviderFor(dialogService)
final dialogServiceProvider = Provider<DialogService>.internal(
  dialogService,
  name: r'dialogServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dialogServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DialogServiceRef = ProviderRef<DialogService>;
String _$imageUploadServiceHash() =>
    r'b90e0e27a293abbb65ee2daee83d24382d91b328';

/// Riverpod provider to use the dialog service
///
/// Copied from [imageUploadService].
@ProviderFor(imageUploadService)
final imageUploadServiceProvider = Provider<ImageUploadService>.internal(
  imageUploadService,
  name: r'imageUploadServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$imageUploadServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ImageUploadServiceRef = ProviderRef<ImageUploadService>;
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
String _$localStorageHash() => r'514af7b866efff611845be306dc038d7d17d4e9c';

/// SharedPreferences provider
///
/// Copied from [localStorage].
@ProviderFor(localStorage)
final localStorageProvider = AutoDisposeProvider<LocalStorage>.internal(
  localStorage,
  name: r'localStorageProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$localStorageHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef LocalStorageRef = AutoDisposeProviderRef<LocalStorage>;
String _$currentThemeHash() => r'187adac08c2e598525685246beeb5a80318d85a7';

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

String _$authStateHash() => r'27bd3bff8d301f48f2e5a6e7f2a49f50fe940b2a';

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
String _$caseModelSearchIndexerHash() =>
    r'ea665cca77d54a8d7a764eee2971648aaba7be83';

/// See also [CaseModelSearchIndexer].
@ProviderFor(CaseModelSearchIndexer)
final caseModelSearchIndexerProvider =
    AutoDisposeNotifierProvider<CaseModelSearchIndexer, void>.internal(
  CaseModelSearchIndexer.new,
  name: r'caseModelSearchIndexerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$caseModelSearchIndexerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CaseModelSearchIndexer = AutoDisposeNotifier<void>;
String _$themeConfigHash() => r'7c8b580b0fe337df3e3a5d85fb7141e00b474465';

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
