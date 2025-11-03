import 'package:intl/intl.dart';

extension StringExtensionsX on String {
  /// Pluralizes the string with an optional custom suffix.
  /// Defaults to adding 's' if no suffix is provided.
  String pluralize({String suffix = 's'}) {
    return '$this$suffix';
  }

  String get sentenceCase => toBeginningOfSentenceCase(this);
  
  String get camelToSentenseCase {
    if (isEmpty) return this;
    // Insert spaces before uppercase letters, but not at the very beginning
  final withSpaces = replaceAllMapped(
    RegExp('(?<=[a-z])(?=[A-Z])'), // Lookbehind for lowercase, lookahead for uppercase
    (match) => ' ',
  );

  return withSpaces.titleCase;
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
