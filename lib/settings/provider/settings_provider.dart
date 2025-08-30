import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/failure/app_failures.dart';
import '../../core/providers/providers.dart';

part '../../generated/settings/provider/settings_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class SettingsNotifier extends _$SettingsNotifier {
  @override
  SettingsModel build() {
    return SettingsModelX.zero(ref.read(authUserProvider).id);
  }

  Future<void> init() async {
    final settings = ref
        .watch(dbProvider)
        .settingsCollection
        .getSingle(ref.read(authUserProvider).id);
    state = settings?.toUnmanaged() ??
        SettingsModelX.zero(ref.read(authUserProvider).id);
  }

  /// Update settings
  void _updateSettings(SettingsModel settingsModel) {
    try {
      ref
          .watch(dbProvider)
          .settingsCollection
          .upsert(
            () => settingsModel..timestamp = ModelUtils.getTimestamp,
          )
          .then((res) {
        state = res.toUnmanaged();
      });
    } on Exception catch (e, st) {
      e.toAppFailure(stackTrace: st).showSnackBar();
    }
  }

  /// Update settings public method
  void updateSettings(
    SettingsModel Function(SettingsModel) updateCallback,
  ) =>
      _updateSettings(updateCallback(state));
}

/// Template count provider
@riverpod
class TemplatesCount extends _$TemplatesCount {
  @override
  int build() {
    final sub =
        ref.watch(dbProvider).templatesCollection.getAll().changes.listen(
              (items) => state = items.results
                  .groupLatestBy(
                    (t) => t.templateID,
                    (t) => t.versionID,
                  )
                  .length,
            );

    ref.onDispose(sub.cancel);
    return 0;
  }
}

@riverpod
class SearchIndexerStatus extends _$SearchIndexerStatus {
  @override
  Future<void> build() async {
    return;
  }

  Future<void> createIndex() async {
    state = const AsyncLoading();
    try {
      await delay(1000);
      await ref.read(dbProvider).casesCollection.buildSearchIndex();
      await delay(1000);
      ref
          .watch(dialogServiceProvider)
          .showSnackBar('Search index created successfully');
      state = const AsyncData(null);
    } on Exception catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }
}
