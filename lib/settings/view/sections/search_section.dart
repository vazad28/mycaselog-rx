part of 'sections.dart';

class SearchSettingsSection extends ConsumerWidget {
  const SearchSettingsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        SettingsTile(
          title: S.of(context).search,
          subTitle: 'List of search synonyms',
          leading: const Icon(Icons.saved_search),
          onTap: () {
            const SearchSynonymRoute().push<void>(context);
          },
        ),
        const SettingsTileDivider(),
        SettingsTile(
          title: '${S.of(context).search.titleCase} index',
          subTitle: 'Re index search',
          leading: const Icon(Icons.manage_search_rounded),
          trailing: const _SearchIndexerStatus(),
          onTap: () =>
              ref.watch(searchIndexerStatusProvider.notifier).createIndex(),
        ),
      ],
    );
  }
}

class _SearchIndexerStatus extends ConsumerWidget {
  const _SearchIndexerStatus();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncValueWidget(
      value: ref.watch(searchIndexerStatusProvider),
      data: (_) => const SizedBox.shrink(),
    );
  }
}
