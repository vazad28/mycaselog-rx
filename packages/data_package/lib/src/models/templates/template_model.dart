import 'package:json_annotation/json_annotation.dart';
import 'package:realm/realm.dart';
import '../model_utils.dart';
import 'template_field_model.dart';

part 'template_model.g.dart';
part 'template_model.realm.dart';

@RealmModel()
@JsonSerializable(explicitToJson: true)
class _TemplateModel {
  @PrimaryKey()
  late String id;
  late String? userID;
  late String speciality = 'none';
  late String? title;
  late String? desc;
  late String? type = 'surgery';
  late List<$TemplateFieldModel> fields = [];
  late bool shared = false;
  late int version = 1;
  late int? createdAt = 0;
  late int timestamp = 0;
  late int? removed = 0;

  TemplateModel toUnmanaged() {
    return TemplateModel(
      id,
      userID: userID,
      speciality: speciality,
      title: title,
      desc: desc,
      type: type,
      fields:
          fields.map((e) => TemplateFieldModelX.fromJson(e.toJson())).toList(),
      shared: shared,
      version: version,
      createdAt: createdAt,
      timestamp: timestamp,
      removed: removed,
    );
  }

  Map<String, dynamic> toJson() => _$TemplateModelToJson(this);
}

extension TemplateModelX on TemplateModel {
  static TemplateModel zero({required String userID}) {
    final timestamp = ModelUtils.getTimestamp;
    final templateModel = TemplateModel(
      ModelUtils.uniqueID,
      userID: userID,
      createdAt: timestamp,
      timestamp: timestamp,
    );

    return templateModel;
  }

  static TemplateModel fromJson(Map<String, dynamic> json) {
    json['fields'] ??= <dynamic>[];
    return _$TemplateModelFromJson(json).toUnmanaged();
  }

  Map<String, dynamic> toJson() => _$TemplateModelToJson(this);
}
