import 'package:data_package/data_package.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:utils_package/utils_package.dart';

part '../../generated/notes/provider/notes_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class NotesNotifier extends _$NotesNotifier {
  @override
  AsyncState<NoteModel> build() {
    return const AsyncStateInit<NoteModel>();
  }
}
