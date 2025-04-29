import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/providers/providers.dart';
import '../../core/utils/provider_mixin.dart';

part '../../generated/templates/provider/templates_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Templates Provider
/// ////////////////////////////////////////////////////////////////////
/// Templates Events enum
enum TemplateEvent { deactivate, delete, reactivate, share, unShare }

/// Flag to show only active templates or all templates
final showActiveTemplatesProvider =
    StateProvider.autoDispose<bool>((ref) => true);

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

/// ////////////////////////////////////////////////////////////////////
/// Add Template
/// ////////////////////////////////////////////////////////////////////
@riverpod
class AddTemplateSeeder extends _$AddTemplateSeeder {
  @override
  TemplateModel? build() => null;

  /// called by view with passed param caseID to load case model
  void seed(TemplateModel? templateModel, String speciality) {
    final userID = ref.read(authUserProvider).id;

    final model = templateModel ??
        TemplateModelX.zero(userID: userID, speciality: speciality);

    state = model;
  }

  void seedWithImportedTemplate(TemplateModel templateModel) {
    state = templateModel;
  }
}

@riverpod
class AddTemplateNotifier extends _$AddTemplateNotifier {
  late TemplateModel _templateModel;
  late Map<String, dynamic> _originalModelJson;
  late FormGroup _formGroup;

  @override
  StateOf<TemplateModel> build() {
    final model = ref.watch(addTemplateSeederProvider);
    if (model == null) return const StateOf<TemplateModel>.init();

    _initialize(model);
    return const StateOf<TemplateModel>.initialized();
  }

  FormGroup _createFormGroup(TemplateModel templateModel) {
    return FormGroup({
      TemplateModelProps.title.name:
          FormControl<String>(value: templateModel.title),
      TemplateModelProps.desc.name:
          FormControl<String>(value: templateModel.desc),
    });
  }

  void _initialize(TemplateModel model) {
    _templateModel = model;
    _originalModelJson = model.toJson();
    _createFormGroup(model);
  }

  TemplateModel get templateModel => _templateModel;
}
