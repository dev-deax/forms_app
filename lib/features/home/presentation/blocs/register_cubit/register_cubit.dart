import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/features/home/infrastructure/inputs/inputs.dart';
import 'package:formz/formz.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterFomState> {
  RegisterCubit() : super(const RegisterFomState());

  void onSubmit() {
    emit(
      state.copyWith(
        status: RegisterFormStatus.validating,
        username: UsernameInput.dirty(state.username.value),
        email: EmailInput.dirty(state.email.value),
        password: PasswordInput.dirty(state.password.value),
        isValid: Formz.validate([state.username, state.email, state.password]),
      ),
    );
  }

  void usernameChanged(String username) {
    final usernameInput = UsernameInput.dirty(username);
    emit(state.copyWith(
      username: usernameInput,
      isValid: Formz.validate([usernameInput]),
    ));
  }

  void emailChanged(String email) {
    final emailInput = EmailInput.dirty(email);
    emit(state.copyWith(
      email: emailInput,
      isValid: Formz.validate([emailInput]),
    ));
  }

  void passwordChanged(String password) {
    final passwordInput = PasswordInput.dirty(password);
    emit(state.copyWith(
      password: passwordInput,
      isValid: Formz.validate([passwordInput]),
    ));
  }
}
