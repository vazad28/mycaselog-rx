extension StringExtensionsX on String {
  /// Pluralizes the string with an optional custom suffix.
  /// Defaults to adding 's' if no suffix is provided.
  String pluralize({String suffix = 's'}) {
    return '$this$suffix';
  }

  String get camelToTitleCase {
    final result = replaceAll(RegExp('(?<!^)(?=[A-Z])'), ' ');
    final finalResult = result[0].toUpperCase() + result.substring(1);
    return finalResult;
  }
}
