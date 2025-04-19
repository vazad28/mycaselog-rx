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
