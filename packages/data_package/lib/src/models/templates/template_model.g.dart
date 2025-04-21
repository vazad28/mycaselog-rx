// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TemplateModel _$TemplateModelFromJson(Map<String, dynamic> json) =>
    _TemplateModel()
      ..id = json['id'] as String
      ..userID = json['userID'] as String?
      ..speciality = json['speciality'] as String
      ..title = json['title'] as String?
      ..desc = json['desc'] as String?
      ..type = json['type'] as String?
      ..fields = (json['fields'] as List<dynamic>)
          .map((e) => $TemplateFieldModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..shared = json['shared'] as bool
      ..version = json['version'] as int
      ..createdAt = json['createdAt'] as int?
      ..timestamp = json['timestamp'] as int
      ..removed = json['removed'] as int?;

Map<String, dynamic> _$TemplateModelToJson(_TemplateModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userID': instance.userID,
      'speciality': instance.speciality,
      'title': instance.title,
      'desc': instance.desc,
      'type': instance.type,
      'fields': instance.fields.map((e) => e.toJson()).toList(),
      'shared': instance.shared,
      'version': instance.version,
      'createdAt': instance.createdAt,
      'timestamp': instance.timestamp,
      'removed': instance.removed,
    };
