import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterFomState> {
  RegisterCubit() : super(const RegisterFomState());

  void onSubmit() {
    log('onSubmit ${state.username} ${state.email} ${state.password}');
    emit(state.copyWith(status: RegisterFormStatus.submitting));
  }

  void usernameChanged(String username) {
    emit(state.copyWith(username: username));
  }

  void emailChanged(String email) {
    emit(state.copyWith(email: email));
  }

  void passwordChanged(String password) {
    emit(state.copyWith(password: password));
  }
}
