// lib/src/domain/db_collection.dart
enum DbCollection {
  cases,
  media,
  notes,
  timelineNotes,
  templates,
  supportData,
  settings,
  user
}

enum OrderByType {
  descending('DESC'),
  ascending('ASC');

  const OrderByType(this.type);
  final String type;
}

//enum FieldDataType { string, number, date }

enum FieldInputType {
  text('Single line Text'),
  number('Field for number'),
  date('Field for date'),
  toggle('True or False'), // will use dropdown in UI
  dropdown('Quick single select'),
  radio('Single Select'), // use modal custom widget
  select('Multi select'); // use modal custom widget

  const FieldInputType(this.description);
  final String description;

  // ignore: unnecessary_this
  String get title => '$description (${this.name})';
}
