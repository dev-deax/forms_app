import 'package:formz/formz.dart';

enum EmailValidationError { empty, invalid }

class EmailInput extends FormzInput<String, EmailValidationError> {
  static final RegExp emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

  const EmailInput.pure() : super.pure('');
  const EmailInput.dirty([String value = '']) : super.dirty(value);

  String? get errorMessage {
    if (isPure || isValid) return null;
    if (displayError == EmailValidationError.empty) return 'El email es requerido';
    if (displayError == EmailValidationError.invalid) return 'El email es inválido';
    return null;
  }

  @override
  EmailValidationError? validator(String? value) {
    if (value == null) return EmailValidationError.empty;
    if (value.isEmpty) return EmailValidationError.empty;
    if (value.trim().isEmpty) return EmailValidationError.empty;
    if (!emailRegex.hasMatch(value)) return EmailValidationError.invalid;
    return null;
  }
}
