import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/providers/providers.dart';
import '../../core/utils/provider_mixin.dart';

part '../../generated/templates/provider/templates_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////
/// Flag to show only active templates or all templates
final showActiveTemplatesProvider =
    StateProvider.autoDispose<bool>((ref) => true);

/// Templates Events
enum TemplateEvent { deactivate, delete, reactivate, share, unShare }

@riverpod
Stream<Iterable<TemplateModel>> templateList(Ref ref) {
  final realm = ref.watch(realmNotifierProvider);
  final results = realm.query<TemplateModel>('removed == 0');
  return results.changes.map((event) => event.results);
}

@riverpod
class TemplatesNotifier extends _$TemplatesNotifier with ProviderMixin {
  @override
  Stream<Iterable<TemplateModel>> build() {
    final showActiveOnly = ref.watch(showActiveTemplatesProvider);

    return ref
        .read(repositoryProvider)
        .templatesRepository
        .getAll()
        .changes
        .asyncMap((data) {
      return showActiveOnly
          ? data.results.where((e) => e.removed == 0)
          : data.results.where((e) => e.removed == 1);
    });
  }

  Stream<Iterable<TemplateModel>> watchTemplates() {
    final realm = ref.watch(realmNotifierProvider);
    final results = realm.query<TemplateModel>('removed == 0');
    return results.changes.map((event) => event.results);
  }

  ///  add template to the database
  Future<void> addTemplate(TemplateModel templateModel) {
    return guardedFuture(
        ref.read(repositoryProvider).templatesRepository.save(templateModel),
        onAppFailure: (e) {
      e.showFailureDialog();
    });
  }
}
