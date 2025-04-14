import 'package:flutter/widgets.dart';

import '../l10n_package.dart';

extension AppLocalizationsX on BuildContext {
  S get lang => S.of(this);
}
