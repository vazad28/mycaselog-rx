import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
import 'package:realm/realm.dart';
import 'package:recase/recase.dart';

import '../model_utils.dart';

part 'template_field_model.g.dart';
part 'template_field_model.realm.dart';

enum FieldDataType {
  string,
  number,
  boolean,
  date,
  list,
}

// enum FieldInputType {
//   text,
//   dropdown,
//   radio,
//   toggle,
//   multiselect,
//   modal,
// }

enum FieldInputType {
  text('Single line Text'),
  number('Numerical data'),
  toggle('True or False'), // will use dropdown in UI
  radio('Single Select'), // use modal custom widget
  select('Multi select'); // use modal custom widget

  const FieldInputType(this.description);
  final String description;

  // ignore: unnecessary_this
  String get title => '$description (${this.name})';
}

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
  String? defaultValueJson; // Serialized value for default value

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
      defaultValueJson: defaultValueJson,
      suffixText: suffixText,
    );
  }

  static TemplateFieldModel fromJson(Map<String, dynamic> json) {
    return TemplateFieldModelX.fromJson(json);
  }

  Map<String, dynamic> toJson() => _$$TemplateFieldModelToJson(this);

  // Helper to parse the stored default value
  dynamic get parsedDefaultValue {
    if (defaultValueJson == null) return null;
    try {
      final value = jsonDecode(defaultValueJson!);
      switch (fieldDataType.name) {
        case 'number':
          return value is num ? value : num.tryParse(value.toString());
        case 'boolean':
          return value == true || value == 'true';
        case 'string':
          return value.toString();
        case 'list':
          return value is List ? value : [value];
        default:
          return value;
      }
    } catch (e) {
      return null;
    }
  }

  // Helper to set default value
  void setDefaultValue(dynamic value) {
    defaultValueJson = jsonEncode(value);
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
