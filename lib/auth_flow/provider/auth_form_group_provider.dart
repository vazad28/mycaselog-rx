import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part '../../generated/auth_flow/provider/auth_form_group_provider.g.dart';

enum AuthFormProp { name, email, password }

@Riverpod(keepAlive: true)
Map<AuthFormProp, FormControl> authFormControls(Ref ref) {
  return {
    AuthFormProp.name: FormControl<String>(
      validators: [Validators.required],
    ),
    AuthFormProp.email: FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
    AuthFormProp.password: FormControl<String>(
      validators: [Validators.required, Validators.minLength(6)],
    ),
  };
}

FormGroup buildAuthFormGroup(
  WidgetRef ref,
  List<AuthFormProp> fields,
) {
  final allControls = ref.read(authFormControlsProvider);
  final selected = {
    for (final field in fields) field.name: allControls[field]!,
  };
  return FormGroup(selected);
}
