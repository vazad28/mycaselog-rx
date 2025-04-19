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
      ..defaultValueJson = json['defaultValueJson'] as String?
      ..fieldInputType =
          $enumDecode(_$FieldInputTypeEnumMap, json['fieldInputType'])
      ..fieldDataType =
          $enumDecode(_$FieldDataTypeEnumMap, json['fieldDataType']);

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
      'defaultValueJson': instance.defaultValueJson,
      'fieldInputType': _$FieldInputTypeEnumMap[instance.fieldInputType]!,
      'fieldDataType': _$FieldDataTypeEnumMap[instance.fieldDataType]!,
    };

const _$FieldInputTypeEnumMap = {
  FieldInputType.text: 'text',
  FieldInputType.dropdown: 'dropdown',
  FieldInputType.radio: 'radio',
  FieldInputType.toggle: 'toggle',
  FieldInputType.multiselect: 'multiselect',
  FieldInputType.modal: 'modal',
};

const _$FieldDataTypeEnumMap = {
  FieldDataType.string: 'string',
  FieldDataType.number: 'number',
  FieldDataType.boolean: 'boolean',
  FieldDataType.date: 'date',
  FieldDataType.list: 'list',
};
