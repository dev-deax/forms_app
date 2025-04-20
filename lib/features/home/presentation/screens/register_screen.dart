import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/features/home/presentation/blocs/blocs.dart';
import 'package:forms_app/features/home/presentation/widgets/widgets.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Nuevo usuario'),
        ),
        body: BlocProvider(
          create: (context) => RegisterCubit(),
          child: const _RegisterView(),
        ),
      );
}

class _RegisterView extends StatelessWidget {
  const _RegisterView();

  @override
  Widget build(BuildContext context) => const SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                _RegisterForm(),
              ],
            ),
          ),
        ),
      );
}

class _RegisterForm extends StatelessWidget {
  const _RegisterForm();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<RegisterCubit>();
    final usernameInput = cubit.state.username;
    final emailInput = cubit.state.email;
    final passwordInput = cubit.state.password;
    return Form(
      child: Column(
        children: [
          const SizedBox(height: 20),
          CustomTextFormField(
            label: 'Nombre de usuario',
            onChanged: cubit.usernameChanged,
            errorMessage: usernameInput.errorMessage,
          ),
          const SizedBox(height: 20),
          CustomTextFormField(
            label: 'Email',
            onChanged: cubit.emailChanged,
            errorMessage: emailInput.errorMessage,
          ),
          const SizedBox(height: 20),
          CustomTextFormField(
            label: 'Contraseña',
            obscureText: true,
            onChanged: cubit.passwordChanged,
            errorMessage: passwordInput.errorMessage,
          ),
          const SizedBox(height: 20),
          FilledButton.tonalIcon(
            onPressed: cubit.onSubmit,
            icon: const Icon(Icons.save),
            label: const Text('Crear usuario'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
