import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../settings.dart';
import 'sections/sections.dart';

class SettingsView extends ConsumerWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SliverList(
      delegate: SliverChildListDelegate(
        [
          /// main setting
          SettingsTileHeader(title: S.of(context).general.toUpperCase()),
          const SettingsTileDivider(full: true),
          const GeneralSettingsSection(),

          /// Support Data setting
          SettingsTileHeader(title: S.of(context).supportData.toUpperCase()),
          const SettingsTileDivider(full: true),
          const SupportDataSettingsSection(),

          /// Search Data setting
          SettingsTileHeader(title: S.of(context).search.toUpperCase()),
          const SettingsTileDivider(full: true),
          const SearchSettingsSection(),

          /// Sync Data setting
          SettingsTileHeader(title: S.of(context).sync.toUpperCase()),
          const SettingsTileDivider(full: true),
          const SyncSettingsSection(),

          VerticalSpacer.lg,
          // const SettingsTileDivider(full: true),
          // VerticalSpacer.lg,
          // Center(
          //   child: OutlinedButton.icon(
          //     onPressed: () {},
          //     icon: const Icon(Icons.logout),
          //     label: const Text('Logout'),
          //   ),
          // ),
        ],
      ),
    );
  }
}
