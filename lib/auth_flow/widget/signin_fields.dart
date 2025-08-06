import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class EmailField extends StatelessWidget {
  const EmailField({required this.controlName, super.key});
  final String controlName;

  @override
  Widget build(BuildContext context) {
    return ReactiveTextField<String>(
      formControlName: controlName,
      decoration: const InputDecoration(
        labelText: 'Email',
        hintText: 'Enter your email',
      ),
      keyboardType: TextInputType.emailAddress,
      autofillHints: const [AutofillHints.email],
      validationMessages: {
        ValidationMessage.required: (_) => 'Email is required',
        ValidationMessage.email: (_) => 'Enter a valid email',
      },
    );
  }
}

class PasswordField extends StatefulWidget {
  const PasswordField({
    required this.controlName,
    super.key,
    this.label = 'Password',
  });
  final String controlName;
  final String label;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscure = true;

  void _toggleVisibility() {
    setState(() => _obscure = !_obscure);
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveTextField<String>(
      formControlName: widget.controlName,
      obscureText: _obscure,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: 'Enter your password',
        suffixIcon: IconButton(
          icon: Icon(
            _obscure ? Icons.visibility_off : Icons.visibility,
          ),
          onPressed: _toggleVisibility,
        ),
      ),
      validationMessages: {
        ValidationMessage.required: (_) => 'Password is required',
        ValidationMessage.minLength: (_) =>
            'Password must be at least 6 characters',
      },
    );
  }
}
