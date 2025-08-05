part of 'sections.dart';

class SyncSettingsSection extends ConsumerWidget {
  const SyncSettingsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        SettingsTile(
          title: 'Sync Data'.hardcoded,
          subTitle: 'Sync Data',
          leading: const Icon(Icons.wysiwyg),
          onTap: () {
            AppVars.rootContext.openAnimationModal<void>(const SyncPage());
          },
        ),
        const SettingsTileDivider(),
      ],
    );
  }
}
