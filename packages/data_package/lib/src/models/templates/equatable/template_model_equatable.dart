import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'template_model_equatable.g.dart';

@JsonSerializable(explicitToJson: true)
class TemplateModelEquatable extends Equatable {
  const TemplateModelEquatable({
    required this.id,
    required this.userID,
    this.speciality = 'none',
    this.title,
    this.desc,
    this.type = 'surgery',
    this.fields = const [],
    this.shared = false,
    this.version = 1,
    this.createdAt = 0,
    this.timestamp = 0,
    this.removed = 0,
  });

  final String id;
  final String speciality;
  final String userID;
  final String? title;
  final String? desc;
  final String type;
  final List<TemplateFieldModelEquatable> fields;
  final bool shared;
  final int version;
  final int createdAt;
  final int timestamp;
  final int removed;

  factory TemplateModelEquatable.fromJson(Map<String, dynamic> json) {
    return _$TemplateModelEquatableFromJson(json);
  }

  /// usinf it for comparing if we need to update version value
  @override
  List<Object?> get props => [
        id,
        speciality,
        // title,
        // desc,
        type,
        fields,
        userID,
        //shared,
        //createdAt,
        //timestamp,
        //removed,
      ];
}

@JsonSerializable(explicitToJson: false)
class TemplateFieldModelEquatable extends Equatable {
  const TemplateFieldModelEquatable({
    required this.id,
    required this.title,
    required this.idx,
    required this.isRequired,
    required this.options,
    this.defaultValue,
    this.value,
    this.inputMask,
    this.suffixText,
  });

  factory TemplateFieldModelEquatable.fromJson(Map<String, dynamic> json) {
    return _$TemplateFieldModelEquatableFromJson(json);
  }

  final String id;
  final String? title;
  final int idx;
  final bool isRequired;
  final List<String> options;
  final String? defaultValue;
  final String? value;
  final String? inputMask;
  final String? suffixText;

  @override
  List<Object?> get props => [
        id,
        title,
        idx,
        isRequired,
        options,
        defaultValue,
        value,
        inputMask,
        suffixText,
      ];
}
