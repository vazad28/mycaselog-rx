import 'package:data_package/data_package.dart';
import 'package:flutter/material.dart';
import 'package:realm/realm.dart';

import '../search.dart';

/// Using this like a class
// ignore: non_constant_identifier_names
Widget ResultsView<T>(RealmResults<T>? results) {
  if (results == null || results.isEmpty) {
    return const Center(child: Text('No results found'));
  }

  return ListView(
    children: buildResultTiles<T>(results),
  );
}

List<Widget> buildResultTiles<T>(RealmResults<T> results) {
  return results.map((model) {
    if (T == CaseModel) {
      return CasesSearchResultTile(caseModel: model as CaseModel);
    } else {
      return MediaSearchResultTile(
        mediaModel: model as MediaModel,
        results: results as RealmResults<MediaModel>,
        width: 90,
      );
    }
  }).toList();
}

class CasesSearchResultTile extends StatelessWidget {
  const CasesSearchResultTile({super.key, required CaseModel caseModel});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

class MediaSearchResultTile extends StatelessWidget {
  const MediaSearchResultTile(
      {super.key,
      required MediaModel mediaModel,
      required RealmResults<MediaModel> results,
      required int width});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
