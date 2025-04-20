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

class _RegisterForm extends StatefulWidget {
  const _RegisterForm();

  @override
  State<_RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<_RegisterForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<RegisterCubit>();
    return Form(
      key: _formKey,
      child: Column(
        children: [
          const SizedBox(height: 20),
          CustomTextFormField(
            label: 'Nombre de usuario',
            onChanged: cubit.usernameChanged,
            validator: (value) {
              if (value == null) return 'El nombre de usuario es requerido';
              if (value.isEmpty) return 'El nombre de usuario es requerido';
              if (value.trim().isEmpty) return 'El nombre de usuario es requerido';
              if (value.trim().length < 6) return 'El nombre de usuario debe tener al menos 6 caracteres';
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomTextFormField(
            label: 'Email',
            onChanged: cubit.emailChanged,
            validator: (value) {
              if (value == null) return 'El email es requerido';
              if (value.isEmpty) return 'El email es requerido';
              if (value.trim().isEmpty) return 'El email es requerido';
              final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
              if (!emailRegex.hasMatch(value)) return 'El email no es válido';
              if (value.trim().length < 6) return 'El email debe tener al menos 6 caracteres';
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomTextFormField(
            label: 'Contraseña',
            obscureText: true,
            onChanged: cubit.passwordChanged,
            validator: (value) {
              if (value == null) return 'La contraseña es requerida';
              if (value.isEmpty) return 'La contraseña es requerida';
              if (value.length < 8) return 'La contraseña debe tener al menos 8 caracteres';
              return null;
            },
          ),
          const SizedBox(height: 20),
          FilledButton.tonalIcon(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                _formKey.currentState!.save();
                cubit.onSubmit();
              }
            },
            icon: const Icon(Icons.save),
            label: const Text('Crear usuario'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
