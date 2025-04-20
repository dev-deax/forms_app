import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    this.label,
    this.hint,
    this.errorMessage,
    this.validator,
    this.onChanged,
    this.obscureText = false,
    super.key,
  });
  final String? label;
  final String? hint;
  final String? errorMessage;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
    );
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: errorMessage,
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: colorScheme.primary),
        ),
        errorBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: colorScheme.error),
        ),
        focusedErrorBorder: inputBorder.copyWith(
          borderSide: BorderSide(color: colorScheme.error),
        ),
        isDense: true,
        focusColor: colorScheme.primary,
      ),
      obscureText: obscureText,
      validator: validator,
      onChanged: onChanged,
    );
  }
}
