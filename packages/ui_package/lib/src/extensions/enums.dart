extension EnumIterableX<T extends Enum> on Iterable<T> {
  T? byName(String name) {
    for (final e in this) {
      if (e.name == name) return e;
    }
    return null;
  }

  T? byIndex(int index) {
    if (index >= 0 && index < length) {
      return elementAt(index);
    }
    return null;
  }
}

extension EnumX on Enum {
  String get titleCase {
    return name
        .replaceAllMapped(
          RegExp('([a-z])([A-Z])'),
          (m) => '${m[1]} ${m[2]}',
        )
        .replaceFirstMapped(
          RegExp(r'^\w'),
          (m) => m[0]!.toUpperCase(),
        );
  }
}
