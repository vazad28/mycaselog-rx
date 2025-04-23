import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:realm/realm.dart';
import 'package:recase/recase.dart';

import '../../domain/annotations.dart';
import '../model_utils.dart';

part 'template_field_model.g.dart';
part 'template_field_model.realm.dart';

@RealmModel()
@JsonSerializable(explicitToJson: true)
class $TemplateFieldModel {
  late String fieldID; // Unique key per field
  late String? title; // Display label
  String? description; // Optional help text
  String? suffixText; // Unit or label (e.g. "cm", "ml")
  late int idx = 0; // index of field in template to save fields by order
  // late String dataType; // "string", "number", "boolean", "date", etc.
  // late String inputType; // "text", "dropdown", "radio", "switch", "multiselect"
  bool isRequired = false;
  List<String> options = []; // For dropdown, radio, multiselect
  String? defaultValue; // Serialized value for default value

  @Ignored()
  String get slug {
    return title?.snakeCase ?? 'slug${ModelUtils.uniqueID}';
  }

  /// FieldType
  @MapTo('fieldType')
  late String? _fieldInputType;

  @Ignored()
  FieldInputType get fieldInputType {
    return FieldInputType.values
        .byName(_fieldInputType ?? FieldInputType.text.name);
  }

  @Ignored()
  set fieldInputType(FieldInputType value) => _fieldInputType = value.name;

  /// FieldType
  @MapTo('fieldDataType')
  late String? _fieldDataType;

  @Ignored()
  FieldDataType get fieldDataType {
    return FieldDataType.values
        .byName(_fieldDataType ?? FieldDataType.string.name);
  }

  @Ignored()
  set fieldDataType(FieldDataType value) => _fieldDataType = value.name;

  // @MapTo('defaultValueJson')
  // @DefaultValueConverter()
  // final String _defaultValueJson;

  // @Ignored()
  // FieldDataType get fieldDataType {
  //   return FieldDataType.values
  //       .byName(_fieldDataType ?? FieldDataType.string.name);
  // }

  TemplateFieldModel toUnmanaged() {
    return TemplateFieldModel(
      fieldID,
      title: title,
      description: description,
      idx: idx,
      isRequired: isRequired,
      fieldInputType: _fieldInputType,
      fieldDataType: _fieldDataType,
      options: options,
      defaultValue: defaultValue,
      suffixText: suffixText,
    );
  }

  static TemplateFieldModel fromJson(Map<String, dynamic> json) {
    return TemplateFieldModelX.fromJson(json);
  }

  Map<String, dynamic> toJson() => _$$TemplateFieldModelToJson(this);

  // Helper to parse the stored default value
  dynamic get parsedDefaultValue {
    if (defaultValue == null) return null;
    try {
      final value = jsonDecode(defaultValue!);
      switch (fieldDataType) {
        case FieldDataType.string:
          return value.toString();
        case FieldDataType.number:
          return value is num ? value : num.tryParse(value.toString());
        case FieldDataType.boolean:
          return value == true || value == 'true';
        case FieldDataType.date:
          value is String ? DateTime.tryParse(value) : value.toString();
        case FieldDataType.list:
          if (value is List<String>) return value;
          return value.toString().split(',');
      }
    } catch (e) {
      return null;
    }
  }

  // Helper to set default value
  void setDefaultValue(dynamic value) {
    defaultValue = value.toString();
  }
}

extension TemplateFieldModelX on TemplateFieldModel {
  static TemplateFieldModel zero() {
    final templateFieldModel =
        TemplateFieldModel(ModelUtils.uniqueID, options: <String>[]);

    return templateFieldModel;
  }

  static TemplateFieldModel fromJson(Map<String, dynamic> json) {
    json['options'] ??= <String>[];
    return _$$TemplateFieldModelFromJson(json).toUnmanaged();
  }
}

class DefaultValueConverter implements JsonConverter<dynamic, String?> {
  const DefaultValueConverter();

  @override
  dynamic fromJson(String? json) {
    if (json == null) return null;
    return jsonDecode(json);
  }

  @override
  String? toJson(dynamic value) {
    if (value == null) return null;
    return jsonEncode(value);
  }
}
