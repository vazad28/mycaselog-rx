import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../router/app_router.gr.dart';
import '../settings.dart';

class SettingsView extends ConsumerWidget {
  const SettingsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 4, 16),
      children: [
        const SectionTitle(title: 'Account'),
        const SectionDivider(),
        const SettingsTile(title: 'Edit profile', onTap: null),
        const SettingsTile(title: 'Change password'),
        SettingsTile(
          title: 'Templates',
          onTap: () {
            context.router.push(const TemplatesRoute());
          },
        ),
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
