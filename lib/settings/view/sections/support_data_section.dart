part of 'sections.dart';

const int _settingsCountPadding = 6;

class SupportDataSettingsSection extends ConsumerWidget {
  const SupportDataSettingsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        SettingsTile(
          title: S.of(context).template.pluralize(),
          subTitle: 'List of my templates',
          leading: const Icon(Icons.wysiwyg),
          trailing: const _TemplatesCount(),
          onTap: () {
            const TemplatesRoute().push<void>(context);
          },
        ),
        const SettingsTileDivider(),
        SettingsTile(
          title: S.of(context).assistant.pluralize(),
          subTitle: 'List of my asssitant'.hardcoded,
          leading: const Icon(Icons.person),
          trailing: const _AssistantsCount(),
          onTap: () {
            const AssistantsRoute().push<void>(context);
          },
        ),
        const SettingsTileDivider(),
        SettingsTile(
          title: S.of(context).anesthesiaBlocks,
          subTitle: 'Anesthesia blocks'.hardcoded,
          leading: const Icon(Icons.nat_rounded),
          trailing: const _AnesthesiaBlocksCount(),
          onTap: () {
            const AnesthesiaBlocksRoute().push<void>(context);
          },
        ),
        const SettingsTileDivider(),
        SettingsTile(
          title: S.of(context).location.pluralize(),
          subTitle: 'My surgery locations'.hardcoded,
          leading: const Icon(Icons.my_location_sharp),
          trailing: const _SurgeryLocationsCount(),
          onTap: () {
            const SurgeryLocationsRoute().push<void>(context);
          },
        ),
        const SettingsTileDivider(),
        SettingsTile(
          title: 'Activable fields'.hardcoded,
          subTitle: 'Activable fields sub title'.hardcoded,
          leading: const Icon(Icons.forum_sharp),
          onTap: () {
            const ActivableFieldsRoute().push<void>(context);
          },
        ),
        SettingsTile(
          title: S.of(context).search,
          subTitle: 'List of search synonyms',
          leading: const Icon(Icons.manage_search_rounded),
          //trailing: const _TemplatesCount(),
          onTap: () {
            const SearchSynonymRoute().push<void>(context);
          },
        ),
      ],
    );
  }
}

class _TemplatesCount extends ConsumerWidget {
  const _TemplatesCount();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templatesAsync = ref.watch(templatesGroupedProvider());

    return templatesAsync.when(
      data: (data) => SettingsTrailing(
        text: data.length.toString().padRight(_settingsCountPadding),
        icon: const Icon(Icons.navigate_next),
      ),
      loading: () => const SettingsTrailing(
        text: '...',
        icon: Icon(Icons.navigate_next),
      ),
      error: (err, _) => const SettingsTrailing(
        text: '0',
        icon: Icon(Icons.error),
      ),
    );
  }
}

class _AssistantsCount extends ConsumerWidget {
  const _AssistantsCount();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref
        .watch(supportDataNotifierProvider.select((e) => e.assistants.length));

    return SettingsTrailing(
      text: count.toString().padRight(_settingsCountPadding),
      icon: const Icon(Icons.navigate_next),
    );
  }
}

class _AnesthesiaBlocksCount extends ConsumerWidget {
  const _AnesthesiaBlocksCount();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(
      supportDataNotifierProvider.select((e) => e.anesthesiaBlocks.length),
    );

    return SettingsTrailing(
      text: count.toString().padRight(_settingsCountPadding),
      icon: const Icon(Icons.navigate_next),
    );
  }
}

/// Surgery locations count
class _SurgeryLocationsCount extends ConsumerWidget {
  const _SurgeryLocationsCount();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(
      supportDataNotifierProvider.select((e) => e.surgeryLocations.length),
    );

    return SettingsTrailing(
      text: count.toString().padRight(_settingsCountPadding),
      icon: const Icon(Icons.navigate_next),
    );
  }
}
