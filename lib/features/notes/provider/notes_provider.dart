import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

import '../../../core/exceptions/exceptions.dart';

part '../../../generated/features/notes/provider/notes_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class NotesNotifier extends _$NotesNotifier with ExceptionHandlingMixin {
  @override
  StateOf<NoteModel> build() {
    return const StateOf<NoteModel>.init();
  }
}
