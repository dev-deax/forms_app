part of 'register_cubit.dart';

enum RegisterFormStatus {
  invalid,
  valid,
  validating,
  submitting,
}

class RegisterFomState extends Equatable {
  const RegisterFomState({
    this.username = '',
    this.email = '',
    this.password = '',
    this.status = RegisterFormStatus.invalid,
  });
  final String username;
  final String email;
  final String password;
  final RegisterFormStatus status;

  RegisterFomState copyWith({
    String? username,
    String? email,
    String? password,
    RegisterFormStatus? status,
  }) =>
      RegisterFomState(
        username: username ?? this.username,
        email: email ?? this.email,
        password: password ?? this.password,
        status: status ?? this.status,
      );

  @override
  List<Object> get props => [username, email, password, status];
}
 