extension StringExtensionsX on String {
  /// Pluralizes the string with an optional custom suffix.
  /// Defaults to adding 's' if no suffix is provided.
  String pluralize({String suffix = 's'}) {
    return '$this$suffix';
  }
}
