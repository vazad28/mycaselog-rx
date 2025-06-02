import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../support_data/support_data.dart';

mixin AppMixins {
  /// Active fields list to watch in multiple pages
  List<ActivableCaseField> watchActiveFieldsList(WidgetRef ref) {
    return ref.watch(
      supportDataNotifierProvider.select((supportData) {
        return supportData.activeBasicFields.isEmpty
            ? ActivableCaseField.values
            : supportData.activeBasicFields
                .map((name) => ActivableCaseField.values.byName(name))
                .whereType<ActivableCaseField>()
                .toList();
      }),
    );
  }
}
