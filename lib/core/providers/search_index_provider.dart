part of 'providers.dart'; // Your Realm models

@Riverpod(keepAlive: true)
class CaseModelSearchIndexer extends _$CaseModelSearchIndexer {
  @override
  void build() {
    // Get the Realm instance from your main provider
    final realm = ref.watch(realmDatabaseProvider).requireValue.realm;

    // Listen for changes to the entire CaseModel collection
    realm.all<CaseModel>().changes.listen((changes) {
      print('case indexer atched');
      if (changes.inserted.isNotEmpty) {
        _handleNewCases(realm, changes.inserted);
      }
      if (changes.modified.isNotEmpty) {
        _handleModifiedCases(realm, changes.modified);
      }
    });
  }

  void _handleNewCases(Realm realm, List<int> insertedIndexes) {
    realm.write(() {
      for (final index in insertedIndexes) {
        final newCase = realm.all<CaseModel>()[index];
        newCase.searchText = _buildSearchText(newCase);
      }
    });
  }

  void _handleModifiedCases(Realm realm, List<int> modifiedIndexes) {
    realm.write(() {
      for (final index in modifiedIndexes) {
        final modifiedCase = realm.all<CaseModel>()[index];
        // Rebuild the search text if any of the source fields have changed
        modifiedCase.searchText = _buildSearchText(modifiedCase);
      }
    });
  }

  // This method is public so you can manually rebuild the search text if needed.
  // This could be useful for a one-time migration of existing data.
  void rebuildAllSearchTexts() {
    final realm = ref.watch(realmDatabaseProvider).requireValue.realm;
    realm.write(() {
      for (final caseModel in realm.all<CaseModel>()) {
        caseModel.searchText = _buildSearchText(caseModel);
      }
    });
  }

  // The helper method to combine searchable fields
  String _buildSearchText(CaseModel caseModel) {
    final searchableFields = <String?>[
      caseModel.diagnosis,
      caseModel.surgery,
      caseModel.comments,
      caseModel.patientModel?.initials,
      caseModel.patientModel?.name,
    ];

    // Concatenate and normalize the non-null fields
    return searchableFields
        .where((e) => e != null && e.isNotEmpty)
        .join(' ')
        .toLowerCase();
  }
}
