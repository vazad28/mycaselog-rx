part of 'sections.dart';

class SupportDataSettingsSection extends ConsumerWidget {
  const SupportDataSettingsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      spacing: AppSpacing.md,
      children: [
        VerticalSpacer.sm,
        SettingsTile(
          title: S.of(context).template.pluralize(),
          subTitle: 'List of my templates',
          leading: const Icon(Icons.wysiwyg),
          trailing: const _TemplatesCount(),
          onTap: () {
            const TemplatesRoute().push<void>(context);
          },
        ),
        SettingsTile(
          title: S.of(context).assistant.pluralize(),
          subTitle: 'List of my asssitant'.hardcoded,
          leading: const Icon(Icons.person),
          onTap: () {
            const AssistantsListRoute().push<void>(context);
          },
        ),
        // SettingsTile(
        //   title: S.of(context).activeBasicDataFields.titleCase,
        //   subTitle: S.of(context).activeBasicDataFieldsSubTitle,
        //   leading: const Icon(Icons.local_activity_rounded),
        //   onTap: () {
        //     const ActivableFieldsRoute().push<void>(context);
        //   },
        // ),
      ],
    );
  }
}

class _TemplatesCount extends ConsumerWidget {
  const _TemplatesCount({this.padCount = 4});

  final int padCount;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(templatesCountProvider);

    return SettingsTrailing(
      text: count.toString().padRight(padCount),
      icon: const Icon(Icons.navigate_next),
    );
  }
}
