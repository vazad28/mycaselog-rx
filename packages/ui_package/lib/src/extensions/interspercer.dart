import 'package:flutter/widgets.dart';

/// Puts [element] between every element in list.
///
/// Example:
///
///     final list1 = intersperse(2, <int>[]); // [];
///     final list2 = intersperse(2, [0]); // [0];
///     final list3 = intersperse(2, [0, 0]); // [0, 2, 0];
///
Iterable<T> intersperser<T>(T element, Iterable<T> iterable) sync* {
  final iterator = iterable.iterator;
  if (iterator.moveNext()) {
    yield iterator.current;
    while (iterator.moveNext()) {
      yield element;
      yield iterator.current;
    }
  }
}

extension IntersperseExtensions<T> on Iterable<T> {
  /// Puts [element] between every element in list.
  ///
  /// Example:
  ///
  ///     final list1 = <int>[].intersperse(2); // [];
  ///     final list2 = [0].intersperse(2); // [0];
  ///     final list3 = [0, 0].intersperse(2); // [0, 2, 0];
  ///
  Iterable<T> intersperse(T element) {
    return intersperser(element, this);
  }
}

// New extension for Widgets
extension IntersperseWidgetExtensions on Iterable<Widget> {
  /// Puts [element] (a Widget) between every Widget in the iterable.
  ///
  /// Example:
  ///
  ///     final list1 = <Widget>[].intersperseWidget(SizedBox(height: 16)); // [];
  ///     final list2 = [FormBuilderTextField()].intersperseWidget(SizedBox(height: 16)); // [FormBuilderTextField(), SizedBox(height: 16)];
  ///     final list3 = [FormBuilderTextField(), FormBuilderTextField()].intersperseWidget(SizedBox(height: 16)); // [FormBuilderTextField(), SizedBox(height: 16), FormBuilderTextField()];
  ///
  Iterable<Widget> intersperseWidget(Widget element) {
    return intersperser<Widget>(element, this);
  }
}
