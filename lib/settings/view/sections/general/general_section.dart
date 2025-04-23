import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recase/recase.dart';
import 'package:ui_package/ui_package.dart';

import '../../../../core/providers/providers.dart';
import '../../../settings.dart';
import '../../../widget/settings_tile.dart';

part './theme_mode_tile.dart';
part './case_navigate_to_tile.dart';

class GeneralSettingsSection extends ConsumerWidget {
  const GeneralSettingsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Column(
      children: [
        VerticalSpacer.normal,
        ThemeModeSettingTile()
        // SyncDataOnAppStartTile(),
        // LocalAuthEnabledTile(),
        // CaseNavigateToTile(),
      ],
    );
  }
}
