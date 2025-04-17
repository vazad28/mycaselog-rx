import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_package/ui_package.dart';

import '../settings.dart';

class SettingsView extends ConsumerWidget {
  const SettingsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SectionTitle(title: 'Account'),
        const SectionDivider(),
        const SettingsTile(title: 'Edit profile', onTap: null),
        const SettingsTile(title: 'Change password'),
        const SettingsTile(title: 'Facebook'),

        const SizedBox(height: 24),
        const SectionTitle(title: 'Notifications'),
        const SectionDivider(),
        const ToggleTile(title: 'Notifications'),
        const ToggleTile(title: 'App notification', value: true),

        const SizedBox(height: 24),
        const SectionTitle(title: 'More'),
        const SectionDivider(),
        const SettingsTile(title: 'Language'),
        const SettingsTile(title: 'Country'),

        const SizedBox(height: 40),
        Center(
          child: OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ),
      ],
    );
  }
}
