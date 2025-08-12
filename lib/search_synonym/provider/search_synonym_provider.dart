import 'package:data_package/data_package.dart';
import 'package:realm/realm.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/providers/providers.dart';

part '../../generated/search_synonym/provider/search_synonym_provider.g.dart';

/// ////////////////////////////////////////////////////////////////////
/// Main Provider
/// ////////////////////////////////////////////////////////////////////

@riverpod
class SearchSynonymNotifier extends _$SearchSynonymNotifier {
  Realm get realm => ref.read(realmDatabaseProvider).requireValue.realm;

  @override
  RealmResults<SearchSynonym>? build() {
    final sub = realm.all<SearchSynonym>().changes.listen((data) {
      state = data.results;
    });

    ref.onDispose(sub.cancel);

    return null;
  }

  void addSynonym(String primaryTerm, List<String> terms) {
    //final realm = ref.read(realmDatabaseProvider).requireValue.realm;
    realm.write(() {
      realm.add(SearchSynonym(primaryTerm, synonymTerms: terms));
    });
  }

  void updateSynonym(SearchSynonym synonym, List<String> newTerms) {
    realm.write(() {
      // Clear the existing RealmList
      synonym.synonymTerms.clear();
      // Add all the new terms from the standard Dart list
      synonym.synonymTerms.addAll(newTerms);
    });
  }

  void deleteSynonym(SearchSynonym synonym) {
    //final realm = ref.read(realmDatabaseProvider).requireValue.realm;
    realm.write(() {
      realm.delete(synonym);
    });
  }
}
