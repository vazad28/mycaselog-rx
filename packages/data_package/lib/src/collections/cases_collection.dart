part of 'collections.dart';

class CasesCollection extends BaseCollection<CaseModel>
    with SyncManager<CaseModel> {
  CasesCollection(super.realmDatabase);

  /// The path to the cases collection in the Firestore database.
  @override
  String get path => '$root/$userID/${DbCollection.cases.name}';

  @override
  String getPrimaryKey(CaseModel model) => model.caseID;

  @override
  CaseModel mapToModel(Map<String, dynamic> json) => CaseModelX.fromJson(json);

  @override
  Map<String, dynamic> modelToMap(CaseModel model) => model.toJson();

  @override
  Future<void> addToFirestore(CaseModel model) => pushToFirestore(model);

  @override
  Future<void> add(CaseModel model) {
    return realm.writeAsync(() {
      model
        ..timestamp = ModelUtils.getTimestamp
        ..searchText = _buildSearchText(model);
      realm.add<CaseModel>(model, update: true);
      pushToFirestore(model);
    });
  }

  /// Retrieves the year of the first case in the database.
  int? firstCaseYear() {
    final cases = realm.query<CaseModel>('TRUEPREDICATE SORT(surgeryDate ASC)');
    return cases.isEmpty ? null : cases.first.surgeryDate;
  }

  /// Retrieves autocomplete data for a specific field in cases.
  ///
  /// Takes an optional query string and the field name as parameters.
  /// Performs a case-insensitive text search on the specified field.
  /// Returns a list of unique, non-null values for the field.
  /// Throws an exception if the provided field is not supported.
  Future<List<String>> getAutoCompleteData(String? query, String field) async {
    final list = _getAutoCompleteList(query, field);

    Iterable<String?> resList = [];

    if (field == BasicDataModelProps.diagnosis.name) {
      resList = list.map((e) => e.diagnosis);
    } else if (field == BasicDataModelProps.surgery.name) {
      resList = list.map((e) => e.surgery);
    } else {
      throw Exception('Unknown field for autocomplete');
    }
    return resList.nonNulls.toSet().toList()..sort();
  }

  /// Retrieves a RealmResults object containing cases used for autocomplete
  /// suggestions.
  ///
  /// Takes an optional query string and the field name as parameters.
  /// If no query is provided, retrieves the first 50 distinct values for the
  /// field.
  /// Otherwise, performs a case-insensitive text search on the specified field.
  /// Returns a RealmResults object containing the matching cases.
  RealmResults<CaseModel> _getAutoCompleteList(String? query, String field) {
    return (query == null)
        ? realm.query<CaseModel>('$field CONTAINS ALL[*] LIMIT(50)')
        : realm.query<CaseModel>('$field CONTAINS[c] \$0', [query]);
  }

  /// ////////////////////////////////////////////////////////////////////
  /// Search
  /// ////////////////////////////////////////////////////////////////////

  /// stats
  /// Get cases between two timestamps among caseIDs
  RealmResults<CaseModel> searchStats({
    required int fromTimestamp,
    required int toTimestamp,
    String? searchTerm,
  }) {
    // The base parameters for the query
    final params = <Object?>[0, fromTimestamp, toTimestamp];

    // Start with the base query string
    var queryString = r'removed == $0 AND surgeryDate BETWEEN {$1, $2}';

    // If a searchTerm is provided, modify the query
    if (searchTerm != null && searchTerm.isNotEmpty) {
      // Generate the search query
      final searchQuery = _createSearchQuery(searchTerm);

      // Append the search query to the main query string
      queryString += ' AND ($searchQuery)';
    }

    return realm.query<CaseModel>(queryString, params);
  }

  RealmResults<CaseModel> searchCases(String searchTerm) {
    // 1. Get the search-specific query string.
    final searchQuery = _createSearchQuery(searchTerm);

    // 2. Combine the static and dynamic parts of the query string.
    final fullQueryString = 'removed == \$0 AND ($searchQuery)';

    return realm.query<CaseModel>(fullQueryString, [0]);
  }

  Future<void> buildSearchIndex() async {
    await realm.writeAsync(() {
      for (final caseModel in realm.all<CaseModel>()) {
        final searchText = _buildSearchText(caseModel);
        if (caseModel.searchText != searchText) {
          caseModel.searchText = searchText;
        }
      }
    });
  }

  //searchMedia(String searchTerm) {}

  /// ////////////////////////////////////////////////////////////////////
  /// Local Methods
  /// ////////////////////////////////////////////////////////////////////
  String _createSearchQuery(String searchTerm) {
    try {
      // User's search input
      final normalizedInput = searchTerm.toLowerCase();

      // Query the Synonym table for a matching synonym.
      final synonymEntry = realm.query<SearchSynonym>(
        r'primaryTerm CONTAINS $0 OR synonymTerms CONTAINS $0',
        [normalizedInput],
      ).firstOrNull;

      // Build the list of all search terms, starting with the user's input.
      final allSearchTerms = <String>[normalizedInput];

      if (synonymEntry != null) {
        // If a synonym is found, add its synonyms to the list.
        allSearchTerms.addAll(
          synonymEntry.synonymTerms.map((term) => term.toLowerCase()),
        );
      }

      // Remove duplicates using a Set
      final uniqueSearchTerms = allSearchTerms.toSet().toList();

      // Split the input into individual words
      // final uniqueSearchTerms =
      //     normalizedInput.split(RegExp(r'\W+')).toSet().toList();

      // Create a list of 'searchText CONTAINS "word"' clauses
      final queryParts = uniqueSearchTerms.map((term) {
        final escapedTerm = term.trim().replaceAll("'", "''");
        return 'searchText CONTAINS "$escapedTerm"';
      }).join(' OR ');
      return queryParts;
    } on Exception catch (e) {
      print(e.toString());
      throw e;
    }
  }

  /// ////////////////////////////////////////////////////////////////////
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
