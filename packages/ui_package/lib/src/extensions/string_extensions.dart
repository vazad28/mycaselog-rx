import 'package:intl/intl.dart';

extension StringExtensionsX on String {
  /// Pluralizes the string with an optional custom suffix.
  /// Defaults to adding 's' if no suffix is provided.
  String pluralize({String suffix = 's'}) {
    return '$this$suffix';
  }

  String get sentenceCase => toBeginningOfSentenceCase(this);

  String get camelToTitleCase {
    // final result = replaceAll(RegExp('(?<!^)(?=[A-Z])'), ' ');
    // final finalResult = result[0].toUpperCase() + result.substring(1);
    // return finalResult;
    return replaceAllMapped(
      RegExp('([a-z])([A-Z])'),
      (m) => '${m[1]} ${m[2]}',
    ).replaceFirstMapped(
      RegExp(r'^\w'),
      (m) => m[0]!.toUpperCase(),
    );
  }

  String get titleCase {
    if (isEmpty) return this;

    // Basic implementation: capitalize first letter of each word
    return split(' ')
        .map(
          (word) => word.isNotEmpty
              ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
              : word,
        )
        .join(' ');
  }
}
