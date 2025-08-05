import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part '../../generated/auth_flow/provider/auth_form_group_provider.g.dart';

enum AuthFormProps { name, email, password }

@riverpod
FormGroup authFormGroup(Ref ref) {
  final controls = <String, AbstractControl<Object?>>{
    AuthFormProps.name.name: FormControl<String>(
      validators: [Validators.required],
    ),
    AuthFormProps.email.name: FormControl<String>(
      validators: [Validators.required],
    ),
    AuthFormProps.password.name: FormControl<String>(
      validators: [Validators.required],
    ),
  };
  return FormGroup(controls);
}
