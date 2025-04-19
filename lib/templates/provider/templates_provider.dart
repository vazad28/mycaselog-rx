import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/failure/app_failure.dart';
import '../../core/providers/providers.dart';
import '../../core/utils/provider_mixin.dart';

part '../../generated/templates/provider/templates_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class TemplatesNotifier extends _$TemplatesNotifier with ProviderMixin {
  @override
  StateOf<TemplateModel> build() {
    return const StateOf<TemplateModel>.init();
  }

  ///  add template to the database
  Future<void> addTemplate(TemplateModel templateModel) {
    return guardedFuture(
        ref.read(templatesRepositoryProvider).save(templateModel),
        onAppFailure: (e) {
      e.showFailureDialog();
    });
  }
}
