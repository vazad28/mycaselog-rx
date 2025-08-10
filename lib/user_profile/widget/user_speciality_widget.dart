import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/enums/app_enums.dart';
import '../../core/app_mixins.dart';
import '../user_profile.dart';

class UserSpecialityWidget extends ConsumerWidget
    with UserProfileMixin, AppMixins {
  const UserSpecialityWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final speciality = userSpeciality(ref);

    final specialitiesMap = SurgicalSpeciality.values.asNameMap();

    return TextButton(
      child: Text(
        specialitiesMap[speciality]?.titleCase ?? 'Select speciality',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      onPressed: () async {
        final specialityEnum =
            await showSpecialityPicker(context: context, ref: ref);
        if (specialityEnum == null) return;
        updateUserSpeciality(ref, specialityEnum);
      },
    );
  }
}
