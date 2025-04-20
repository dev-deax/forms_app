import 'package:formz/formz.dart';

enum PasswordValidationError { empty, length }

class PasswordInput extends FormzInput<String, PasswordValidationError> {
  const PasswordInput.pure() : super.pure('');
  const PasswordInput.dirty([String value = '']) : super.dirty(value);

  String? get errorMessage {
    if (isPure || isValid) return null;
    if (displayError == PasswordValidationError.empty) return 'La contraseña es requerida';
    if (displayError == PasswordValidationError.length) return 'La contraseña debe tener al menos 6 caracteres';
    return null;
  }

  @override
  PasswordValidationError? validator(String? value) {
    if (value == null) return PasswordValidationError.empty;
    if (value.isEmpty) return PasswordValidationError.empty;
    if (value.trim().isEmpty) return PasswordValidationError.empty;
    if (value.trim().length < 6) return PasswordValidationError.length;
    return null;
  }
}
