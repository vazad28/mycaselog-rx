import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../settings.dart';
import 'sections/general/general_section.dart';

class SettingsView extends ConsumerWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SliverList(
        delegate: SliverChildListDelegate(
      [
        VerticalSpacer.large,

        /// main setting - All theme and Templates setting
        SettingsTileHeader(title: S.of(context).general),
        const SettingsTileDivider(full: true),
        const GeneralSettingsSection(),

        VerticalSpacer.large,
        const SettingsTileDivider(full: true),
        VerticalSpacer.large,

        Center(
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ),
      ],
    ));
  }
}
