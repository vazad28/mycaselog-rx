part of 'providers.dart';

abstract class SharedPrefsKeys {
  static const hasOnboarded = 'hasOnboarded';
}

/// SharedPreferences provider
@Riverpod(keepAlive: true)
SharedPreferences sharedPrefs(Ref ref) {
  throw UnimplementedError();
}

/// SharedPreferences provider
@riverpod
LocalStorage localStorage(Ref ref) {
  final sharedPrefs = ref.watch(sharedPrefsProvider);
  return LocalStorage(sharedPrefs: sharedPrefs);
}

abstract class StorageKeys {
  static const lastSyncTime = '__last_sync_time__';
  static const lastSyncTimePrefix = '__last_sync_time_prefix__';
  static const lastFtsUpdateTime = '__last_fts_update_time__';
  static const themeSettings = '__theme_settings__';
  static const settings = '__app_settings__';
  static const caseTileNavigate = '__case_tile_navigate__';
  static const onboardedStatus = '__onboarded_tatus__';
  static const dbUpgradeVersion = '__db_upgrade_version__';
  static const caseListTileStyle = '__case_list_tile_style__';
  static const caseListTileBorderStyle = '__case_list_tile_border_style__';
  static const noteListTileStyle = '__note_list_tile_style__';
  static const mediaGridTileStyle = '__media_grid_tile_style__';
  static const defaultSurgeryLocation = '__default_surgery_location__';
  static const searchContentType = '__search_content_type__';
  static const notesRecentSearches = '__notes_recent_searches__';
  static const caseMediaRecentSearches = '__case_media_recent_searches__';
}

class LocalStorage {
  LocalStorage({required this.sharedPrefs});

  final SharedPreferences sharedPrefs;

  int getCaseTileNavigateTo() =>
      sharedPrefs.getInt(StorageKeys.caseTileNavigate) ?? 0;
  void setCaseTileNavigateTo(int value) =>
      sharedPrefs.setInt(StorageKeys.caseTileNavigate, value);

  /// Cases View tile style
  int getCasesTileStyle() =>
      sharedPrefs.getInt(StorageKeys.caseListTileStyle) ?? 0;
  void setCasesTileStyle(int value) =>
      sharedPrefs.setInt(StorageKeys.caseListTileStyle, value);

  int getCasesTileBorderStyle() =>
      sharedPrefs.getInt(StorageKeys.caseListTileBorderStyle) ?? 0;
  void setCasesTileBorderStyle(int value) =>
      sharedPrefs.setInt(StorageKeys.caseListTileBorderStyle, value);

  /// Media Tile style int 0 for list, 1 for grid
  int getMediaGridTileStyle() =>
      sharedPrefs.getInt(StorageKeys.mediaGridTileStyle) ?? 0;
  void setMediaGridTileStyle(int value) =>
      sharedPrefs.setInt(StorageKeys.mediaGridTileStyle, value);

  /// Notes title style int 0 for list, 1 for grid
  int noteListTileStyle() =>
      sharedPrefs.getInt(StorageKeys.noteListTileStyle) ?? 0;
  void setNoteListTileStyle(int value) =>
      sharedPrefs.setInt(StorageKeys.noteListTileStyle, value);

  /// case Media search
  List<String> getCaseMediaRecentSearches() {
    return sharedPrefs.getStringList(StorageKeys.caseMediaRecentSearches) ?? [];
  }

  void setCaseMediaRecentSearches(List<String> caseMediaRecentSearches) {
    sharedPrefs.setStringList(
      StorageKeys.caseMediaRecentSearches,
      caseMediaRecentSearches,
    );
  }
}
