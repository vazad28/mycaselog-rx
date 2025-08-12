import 'package:flutter/material.dart';
import 'package:ui_package/ui_package.dart';

import '../autocomplete.dart';
import 'highlight_text.dart';

class AutoCompleteResults extends StatelessWidget {
  const AutoCompleteResults({
    required this.suggestions,
    required this.query,
    required this.onSelect,
    super.key,
    this.onAppend,
  });

  final ValueChanged<String>? onAppend;
  final ValueChanged<String> onSelect;
  final String query;
  final List<AutoCompleteItem>? suggestions;

  @override
  Widget build(BuildContext context) {
    if (suggestions?.isEmpty ?? true) {
      return const Loading(
        text: 'No suggestions',
      );
    }

    return ListView.separated(
      itemCount: suggestions!.length,
      itemBuilder: (context, i) {
        final suggestion = suggestions![i];

        return ListTile(
          dense: true,
          contentPadding: const EdgeInsets.fromLTRB(16, 0, 4, 0),
          leading: Icon(
            Icons.history,
            color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
          ),
          title:
              HighlightMatchingText(suggestion: suggestion.value, query: query),
          onTap: () => onSelect(suggestion.value),
          trailing: onAppend == null
              ? null
              : IconButton(
                  icon: const Icon(Icons.call_missed_outgoing),
                  onPressed: () => onAppend!.call(suggestion.value),
                ),
        );
      },
      separatorBuilder: (_, index) {
        return const Divider(
          height: 0.5,
          indent: 56,
        );
      },
    );
  }
}

// class SuggestionListForMapEntry extends StatelessWidget {
//   const SuggestionListForMapEntry({
//     required this.suggestions,
//     required this.query,
//     required this.onSelect,
//     super.key,
//     this.onAppend,
//   });

//   final ValueChanged<String>? onAppend;
//   final ValueChanged<String> onSelect;
//   final String query;
//   final List<MapEntry<String, String>>? suggestions;

//   @override
//   Widget build(BuildContext context) {
//     if (suggestions?.isEmpty ?? true) {
//       return const Loading(
//         text: 'No suggestions',
//       );
//     }

//     return ListView.separated(
//       itemCount: suggestions!.length,
//       itemBuilder: (context, i) {
//         final suggestion = suggestions![i];
//         final title = '${suggestion.key} - ${suggestion.value}';

//         return ListTile(
//           dense: true,
//           contentPadding: const EdgeInsets.fromLTRB(16, 0, 4, 0),
//           leading: Icon(
//             Icons.history,
//             color: Theme.of(context).colorScheme.shadow,
//           ),
//           title: HighlightMatchingText(suggestion: title, query: query),
//           onTap: () => onSelect(suggestion.key),
//           trailing: onAppend == null
//               ? null
//               : IconButton(
//                   icon: const Icon(Icons.keyboard_arrow_up_sharp),
//                   onPressed: () => onAppend!.call(suggestion.key),
//                 ),
//         );
//       },
//       separatorBuilder: (_, index) {
//         return const Divider(
//           height: 0.5,
//           indent: 56,
//         );
//       },
//     );
//   }
// }
