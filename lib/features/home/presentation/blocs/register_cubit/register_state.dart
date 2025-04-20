part of 'register_cubit.dart';

enum RegisterFormStatus {
  invalid,
  valid,
  validating,
  submitting,
}

class RegisterFomState extends Equatable {
  const RegisterFomState({
    this.username = const UsernameInput.pure(),
    this.email = const EmailInput.pure(),
    this.password = const PasswordInput.pure(),
    this.status = RegisterFormStatus.invalid,
    this.isValid = false,
  });
  final UsernameInput username;
  final EmailInput email;
  final PasswordInput password;
  final RegisterFormStatus status;
  final bool isValid;

  RegisterFomState copyWith({
    UsernameInput? username,
    EmailInput? email,
    PasswordInput? password,
    RegisterFormStatus? status,
    bool? isValid,
  }) =>
      RegisterFomState(
        username: username ?? this.username,
        email: email ?? this.email,
        password: password ?? this.password,
        status: status ?? this.status,
        isValid: isValid ?? this.isValid,
      );

  @override
  List<Object> get props => [username, email, password, status, isValid];
}
