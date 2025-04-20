import 'package:formz/formz.dart';

enum UsernameValidationError { empty, length }

class UsernameInput extends FormzInput<String, UsernameValidationError> {
  const UsernameInput.pure() : super.pure('');
  const UsernameInput.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isPure || isValid) return null;
    if (displayError == UsernameValidationError.empty) return 'El nombre de usuario es requerido';
    if (displayError == UsernameValidationError.length) return 'El nombre de usuario debe tener al menos 6 caracteres';
    return null;
  }

  @override
  UsernameValidationError? validator(String value) {
    if (value.isEmpty) return UsernameValidationError.empty;
    if (value.trim().isEmpty) return UsernameValidationError.empty;
    if (value.trim().length < 6) return UsernameValidationError.length;
    return null;
  }
}
