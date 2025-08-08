// import 'package:data_package/data_package.dart';
// import 'package:reactive_forms/reactive_forms.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:utils_package/utils_package.dart';

// import '../../core/providers/providers.dart';
// import '../../core/utils/surgical_specialities.dart';

// part '../../generated/templates/provider/add_template_provider.g.dart';

// /// ////////////////////////////////////////////////////////////////////
// /// Add Template
// /// ////////////////////////////////////////////////////////////////////
// @riverpod
// class AddTemplateSeeder extends _$AddTemplateSeeder {
//   @override
//   AsyncValue<TemplateModel> build() {
//     return const AsyncValue.loading();
//   }

//   /// called by view with passed param caseID to load case model
//   void seed(String templateID) {
//     final userID = ref.watch(authUserProvider).id;
//     final templateModel =
//         ref.watch(dbProvider).templatesCollection.getSingle(templateID);

//     final model = templateModel ??
//         TemplateModelX.zero(
//           userID: userID,
//           speciality: SurgicalSpeciality.noSpeciality.name,
//         );
//     originalModelJson = model.toJson();

//     state = AsyncValue.data(model);
//   }

//   Map<String, dynamic> originalModelJson = {};
// }

// @riverpod
// class AddTemplateNotifier extends _$AddTemplateNotifier {
//   late TemplateModel _templateModel;

//   @override
//   AsyncState<TemplateModel> build() {
//     final model = ref.watch(addTemplateSeederProvider);
//     if (model == null) return const AsyncStateInit<TemplateModel>();

//     _initialize(model);
//     return const AsyncStateInit<TemplateModel>();
//   }

//   FormGroup _createFormGroup(TemplateModel templateModel) {
//     return FormGroup({
//       TemplateModelProps.title.name:
//           FormControl<String>(value: templateModel.title),
//       TemplateModelProps.speciality.name:
//           FormControl<String>(value: templateModel.speciality),
//       TemplateModelProps.desc.name:
//           FormControl<String>(value: templateModel.desc),
//     });
//   }

//   void _initialize(TemplateModel model) {
//     _templateModel = model;
//     _createFormGroup(model);
//   }

//   TemplateModel get templateModel => _templateModel;
// }
