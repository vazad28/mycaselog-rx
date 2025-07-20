import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';

import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../core/app_vars.dart';
import '../user_profile.dart';

class UserSpecialityWidget extends ConsumerWidget with UserProfileMixin {
  const UserSpecialityWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final speciality = userSpeciality(ref);

    final specialitiesMap = SurgicalSpeciality.values.asNameMap();

    return TextButton(
      child: Text(
        specialitiesMap[speciality]?.name.titleCase ?? 'Select speciality',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      onPressed: () async {
        final items = specialitiesMap.entries
            .map(
              (e) => RadioSelectOption(
                  title: e.value.name.titleCase, value: e.key),
            )
            .toList();

        final selectedSpeciality =
            await AppVars.rootContext.openRadioSelectModal(
          value:
              speciality == null ? null : RadioSelectOption(value: speciality),
          options: items,
          title: '${S.of(context).select} ${S.of(context).speciality}',
        );

        if (selectedSpeciality == null) return;

        final selectedSpecialityEnum =
            SurgicalSpeciality.values.byName(selectedSpeciality);
        if (selectedSpecialityEnum == null) return;

        updateUserSpeciality(ref, selectedSpecialityEnum);
      },
    );
  }
}
