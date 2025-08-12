import 'package:realm/realm.dart';

part 'search_synonym.realm.dart';

enum SearchSynonymProps { primaryTerm, synonymTerms }

@RealmModel()
class _SearchSynonym {
  @PrimaryKey()
  late String primaryTerm;
  late List<String> synonymTerms;
}
