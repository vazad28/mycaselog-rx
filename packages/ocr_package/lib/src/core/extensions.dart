extension NameInitialsOcrX on String? {
  String get nameInitials {
    final name = this?.trim();
    if (name == null || name.isEmpty) return '';

    // Split into words by whitespace
    final words = name.split(RegExp(r'\s+'));

    // Take up to first 3 words and map to uppercase initials
    final initials = words
        .where((word) => word.isNotEmpty)
        .take(3)
        .map((word) => word[0].toUpperCase())
        .join();

    return initials;
  }
}
