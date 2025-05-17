import 'package:data_package/data_package.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../core/providers/providers.dart';

part '../../generated/case_details/provider/case_details_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////
final caseIdProvider = StateProvider.autoDispose<String?>((ref) => null);

@riverpod
class CaseDetailsNotifier extends _$CaseDetailsNotifier {
  @override
  AsyncValue<CaseModel> build() {
    ref.listen<String?>(caseIdProvider, (_, next) {
      if (next != null) seed(next);
    });

    return const AsyncValue.loading();
  }

  void seed(String caseID) {
    final caseModel = ref.watch(dbProvider).casesCollection.getSingle(caseID);

    if (caseModel == null) {
      state = AsyncValue.error('No case', StackTrace.current);
    } else {
      state = AsyncValue.data(caseModel);
    }
  }
}

// @riverpod
// class CaseDetailsNotifier extends _$CaseDetailsNotifier {
//   @override
//   AsyncValue<CaseModel> build() {
//     final caseID = ref.watch(caseDetailsSeederProvider);

//     if (caseID == null) return const AsyncLoading();

//     final sub = ref
//         .watch(dbProvider)
//         .casesCollection
//         .getSingle(caseID)
//         ?.changes
//         .listen((data) {
//       state = AsyncData(data.object);
//     });

//     ref.onDispose(() => sub?.cancel());

//     return const AsyncLoading();
//   }
// }
