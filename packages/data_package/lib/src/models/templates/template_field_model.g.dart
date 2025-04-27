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
      ..idx = json['idx'] as int
      ..isRequired = json['isRequired'] as bool
      ..options =
          (json['options'] as List<dynamic>).map((e) => e as String).toList()
      ..defaultValue = json['defaultValue'] as String?
      ..fieldInputType =
          $enumDecode(_$FieldInputTypeEnumMap, json['fieldInputType']);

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
      'fieldInputType': _$FieldInputTypeEnumMap[instance.fieldInputType]!,
    };

const _$FieldInputTypeEnumMap = {
  FieldInputType.text: 'text',
  FieldInputType.number: 'number',
  FieldInputType.date: 'date',
  FieldInputType.toggle: 'toggle',
  FieldInputType.dropdown: 'dropdown',
  FieldInputType.radio: 'radio',
  FieldInputType.select: 'select',
};
