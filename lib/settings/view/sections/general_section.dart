part of 'sections.dart';

class GeneralSettingsSection extends ConsumerWidget {
  const GeneralSettingsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Column(
      children: [
        //VerticalSpacer.sm,
        _ThemeModeSettingTile(),
        SettingsTileDivider(),
        _ThemeContrastTile(),
        SettingsTileDivider(),
        _CaseNavigateToTile(),

        // SyncDataOnAppStartTile(),
        // LocalAuthEnabledTile(),
      ],
    );
  }
}

class _ThemeModeSettingTile extends ConsumerWidget {
  const _ThemeModeSettingTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeConfigProvider).themeMode;

    return SettingsTile(
      title: 'Change theme'.hardcoded,
      subTitle: 'Choose app theme',
      leading: const Icon(Icons.language),
      trailing: DropdownButton<ThemeMode>(
        value: themeMode,
        underline: const SizedBox.shrink(),
        onChanged: (value) {
          if (value == null) return;
          ref.watch(themeConfigProvider.notifier).setThemeMode(value);
        },
        items: [
          DropdownMenuItem(
            value: ThemeMode.system,
            child: Text(ThemeMode.system.name.titleCase),
          ),
          DropdownMenuItem(
            value: ThemeMode.light,
            child: Text(ThemeMode.light.name.titleCase),
          ),
          DropdownMenuItem(
            value: ThemeMode.dark,
            child: Text(ThemeMode.dark.name.titleCase),
          ),
        ],
      ),
    );
  }
}

class _ThemeContrastTile extends ConsumerWidget {
  const _ThemeContrastTile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeContrast = ref.watch(themeConfigProvider).themeContrast;

    return SettingsTile(
      title: 'Theme contrast'.hardcoded,
      subTitle: 'Choose app theme contrast',
      leading: const Icon(Icons.contrast),
      trailing: DropdownButton<ThemeContrast>(
        value: themeContrast,
        underline: const SizedBox.shrink(),
        onChanged: (value) {
          if (value == null) return;
          ref.watch(themeConfigProvider.notifier).setThemeContrast(value);
        },
        items: [
          DropdownMenuItem(
            value: ThemeContrast.standard,
            child: Text(ThemeContrast.standard.name.titleCase),
          ),
          DropdownMenuItem(
            value: ThemeContrast.medium,
            child: Text(ThemeContrast.medium.name.titleCase),
          ),
          DropdownMenuItem(
            value: ThemeContrast.high,
            child: Text(ThemeContrast.high.name.titleCase),
          ),
        ],
      ),
    );
  }
}

class _CaseNavigateToTile extends ConsumerWidget {
  const _CaseNavigateToTile();

  static List<RadioSelectOption> items = [
    RadioSelectOption(
      title: CaseDetailsTabsEnum.basic.name.titleCase,
      subTitle: Text('Basic case data tab'.hardcoded),
      value: CaseDetailsTabsEnum.basic.name,
    ),
    RadioSelectOption(
      title: CaseDetailsTabsEnum.template.name.titleCase,
      subTitle: Text('Template case data tab'.hardcoded),
      value: CaseDetailsTabsEnum.template.name,
    ),
    RadioSelectOption(
      title: CaseDetailsTabsEnum.timeline.name.titleCase,
      subTitle: Text('Case timeline data tab'.hardcoded),
      value: CaseDetailsTabsEnum.timeline.name,
    ),
    RadioSelectOption(
      title: CaseDetailsTabsEnum.dynamic.name.titleCase,
      subTitle: Text('Last case details tab used'.hardcoded),
      value: CaseDetailsTabsEnum.dynamic.name,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caseTileNavigate = ref.watch(
      settingsNotifierProvider.select((value) => value.caseTileNavigate),
    );

    final caseTileNavigateTo = CaseDetailsTabsEnum.values[caseTileNavigate];

    return SettingsTile(
      leading: const Icon(Icons.menu_open_sharp),
      title: 'On surgery case tap',
      subTitle: caseTileNavigateTo.name.titleCase,
      onTap: () {
        // AppVars.rootContext
        //     .openAnimationModal<CaseDetailsTabsEnum>(
        //   SelectionList<CaseDetailsTabsEnum>(
        //     title: 'On Surgery Navigate',
        //     options: CaseDetailsTabsEnum.values.map((e) {
        //       return SelectOption<CaseDetailsTabsEnum>(
        //         value: e,
        //         title: e.name,
        //       );
        //     }).toList(),
        //   ),
        // )
        //     .then((result) {
        //   if (result == null) return;
        //   final newCaseTileNavigate =
        //       CaseDetailsTabsEnum.values.indexWhere((i) => i == result);

        //   ref.watch(settingsNotifierProvider.notifier).updateSettings(
        //         (e) => e
        //           ..caseTileNavigate =
        //               newCaseTileNavigate == -1 ? 0 : newCaseTileNavigate,
        //       );
        // });

        AppVars.rootContext
            .openAnimationModal<String>(RadioSelectModal(
          options: items,
          title: 'On surgery case tap',
          selectedOption: [caseTileNavigateTo.name],
        ),)
            .then((result) {
          if (result == null) return;
          final newCaseTileNavigate =
              items.indexWhere((i) => i.value == result);

          ref.watch(settingsNotifierProvider.notifier).updateSettings(
                (e) => e
                  ..caseTileNavigate =
                      newCaseTileNavigate == -1 ? 0 : newCaseTileNavigate,
              );
        });
      },
    );
  }
}
