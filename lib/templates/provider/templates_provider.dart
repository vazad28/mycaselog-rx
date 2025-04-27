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
class DefaultValueFieldType extends _$DefaultValueFieldType {
  @override
  FieldInputType build() {
    return FieldInputType.text;
  }

  void updateFieldType(FieldInputType type) => state = type;
}

@riverpod
class TemplatesNotifier extends _$TemplatesNotifier with ProviderMixin {
  @override
  Stream<Iterable<TemplateModel>> build() {
    final showActiveOnly = ref.watch(showActiveTemplatesProvider);

    return ref
        .watch(dbProvider)
        .templatesCollection
        .getAll()
        .changes
        .asyncMap((data) {
      return showActiveOnly
          ? data.results.where((e) => e.removed == 0)
          : data.results.where((e) => e.removed == 1);
    });
  }

  ///  add template to the database
  Future<void> addTemplate(TemplateModel templateModel) {
    return guardedFuture(
      ref.read(dbProvider).templatesCollection.add(templateModel),
      onAppFailure: (e) {
        e.showFailureDialog();
      },
    );
  }

  void changeTemplateStatus(
      {required int status, required TemplateModel templateModel}) {
    ref.read(dbProvider).templatesCollection.upsert(() {
      return templateModel..removed = status;
    });
  }

  void changeTemplateShareStatus(TemplateModel templateModel) {
    ref.read(dbProvider).templatesCollection.upsert(() {
      return templateModel..shared = !templateModel.shared;
    });
  }
}
