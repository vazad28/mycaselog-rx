import 'package:cloud_firestore/cloud_firestore.dart';

import '../sources.dart';

class FirestoreCollections {
  FirestoreCollections({
    required this.firestore,
    required this.userID,
  });

  final FirebaseFirestore firestore;
  final String userID;

  CasesFirestoreCollection? _cases;
  CasesFirestoreCollection get cases =>
      _cases ??= CasesFirestoreCollection(firestore, userID);

  TemplatesFirestoreCollection? _templates;
  TemplatesFirestoreCollection get templates =>
      _templates ??= TemplatesFirestoreCollection(firestore, userID);

  SettingsFirestoreCollection? _settings;
  SettingsFirestoreCollection get settings =>
      _settings ??= SettingsFirestoreCollection(firestore, userID);

  UsersFirestoreCollection? _users;
  UsersFirestoreCollection get users =>
      _users ??= UsersFirestoreCollection(firestore, userID);

  MediaFirestoreCollection? _media;
  MediaFirestoreCollection get media =>
      _media ??= MediaFirestoreCollection(firestore, userID);

  NotesFirestoreCollection? _notes;
  NotesFirestoreCollection get notes =>
      _notes ??= NotesFirestoreCollection(firestore, userID);
}
