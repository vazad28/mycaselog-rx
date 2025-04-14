import 'package:flutter/material.dart';

extension StreamBuilderX on Widget {
  StreamBuilder streamBuilder<T>({
    required Stream<T> stream,
    required Widget Function(T? data) childBuilder,
  }) =>
      StreamBuilder<T>(
        stream: stream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator.adaptive());
          } else if (snapshot.hasError) {
            return ErrorWidget(snapshot.error ?? 'Unknown Error');
          } else if (!snapshot.hasData) {
            return const SizedBox(child: Text('No data'));
          } else {
            // Display your UI with the data
            return childBuilder(snapshot.data);
          }
        },
      );
}
