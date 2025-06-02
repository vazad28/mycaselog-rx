// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template_model_equatable.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TemplateModelEquatable _$TemplateModelEquatableFromJson(
        Map<String, dynamic> json) =>
    TemplateModelEquatable(
      id: json['id'] as String,
      userID: json['userID'] as String,
      speciality: json['speciality'] as String? ?? 'none',
      title: json['title'] as String?,
      desc: json['desc'] as String?,
      type: json['type'] as String? ?? 'surgery',
      fields: (json['fields'] as List<dynamic>?)
              ?.map((e) => TemplateFieldModelEquatable.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          const [],
      shared: json['shared'] as bool? ?? false,
      version: (json['version'] as num?)?.toInt() ?? 1,
      createdAt: (json['createdAt'] as num?)?.toInt() ?? 0,
      timestamp: (json['timestamp'] as num?)?.toInt() ?? 0,
      removed: (json['removed'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$TemplateModelEquatableToJson(
        TemplateModelEquatable instance) =>
    <String, dynamic>{
      'id': instance.id,
      'speciality': instance.speciality,
      'userID': instance.userID,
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

TemplateFieldModelEquatable _$TemplateFieldModelEquatableFromJson(
        Map<String, dynamic> json) =>
    TemplateFieldModelEquatable(
      id: json['id'] as String,
      title: json['title'] as String?,
      idx: (json['idx'] as num).toInt(),
      isRequired: json['isRequired'] as bool,
      options:
          (json['options'] as List<dynamic>).map((e) => e as String).toList(),
      defaultValue: json['defaultValue'] as String?,
      value: json['value'] as String?,
      inputMask: json['inputMask'] as String?,
      suffixText: json['suffixText'] as String?,
    );

Map<String, dynamic> _$TemplateFieldModelEquatableToJson(
        TemplateFieldModelEquatable instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'idx': instance.idx,
      'isRequired': instance.isRequired,
      'options': instance.options,
      'defaultValue': instance.defaultValue,
      'value': instance.value,
      'inputMask': instance.inputMask,
      'suffixText': instance.suffixText,
    };
