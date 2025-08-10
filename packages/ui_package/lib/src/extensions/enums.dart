import 'string_extensions.dart';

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

  List<String> get names => map((e) => e.name).toList();
  List<String> get namesTitleCase => map((e) => e.titleCase).toList();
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

  // String get camelToTitleCase {
  //   // final result = replaceAll(RegExp('(?<!^)(?=[A-Z])'), ' ');
  //   // final finalResult = result[0].toUpperCase() + result.substring(1);
  //   // return finalResult;
  //   return replaceAllMapped(
  //     RegExp('([a-z])([A-Z])'),
  //     (m) => '${m[1]} ${m[2]}',
  //   ).replaceFirstMapped(
  //     RegExp(r'^\w'),
  //     (m) => m[0]!.toUpperCase(),
  //   );
  // }
}
