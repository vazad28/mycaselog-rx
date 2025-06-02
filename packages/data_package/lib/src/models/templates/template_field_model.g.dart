// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template_field_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

$TemplateFieldModel _$$TemplateFieldModelFromJson(Map<String, dynamic> json) =>
    $TemplateFieldModel()
      ..fieldID = json['fieldID'] as String
      ..title = json['title'] as String?
      ..description = json['description'] as String?
      ..suffixText = json['suffixText'] as String?
      ..idx = (json['idx'] as num).toInt()
      ..isRequired = json['isRequired'] as bool
      ..options =
          (json['options'] as List<dynamic>).map((e) => e as String).toList()
      ..defaultValue = json['defaultValue'] as String?
      ..fieldType = $enumDecode(_$FieldTypeEnumMap, json['fieldType']);

Map<String, dynamic> _$$TemplateFieldModelToJson(
        $TemplateFieldModel instance) =>
    <String, dynamic>{
      'fieldID': instance.fieldID,
      'title': instance.title,
      'description': instance.description,
      'suffixText': instance.suffixText,
      'idx': instance.idx,
      'isRequired': instance.isRequired,
      'options': instance.options,
      'defaultValue': instance.defaultValue,
      'fieldType': _$FieldTypeEnumMap[instance.fieldType]!,
    };

const _$FieldTypeEnumMap = {
  FieldType.text: 'text',
  FieldType.number: 'number',
  FieldType.date: 'date',
  FieldType.toggle: 'toggle',
  FieldType.dropdown: 'dropdown',
  FieldType.radio: 'radio',
  FieldType.select: 'select',
};
