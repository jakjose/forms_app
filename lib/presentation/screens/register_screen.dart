import 'package:flutter/material.dart';
import 'package:forms_app/presentation/widgets.dart';



class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Nuevo usuario'),
      ),
      body: _RegisterView(),
    );
  }
}


class _RegisterView extends StatelessWidget {
  const _RegisterView();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.end,
            children: const[

              FlutterLogo( size: 100 ),

              _RegisterForm(),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}


class _RegisterForm extends StatelessWidget {
  const _RegisterForm();

  @override
  Widget build(BuildContext context) {
    return Form(
        child: Column(
          children: [

            CustomTextFormField(
              label: 'Nombre de usuario',
              hint: 'Ingrese su nombre de usuario',
              errorMessage: 'El nombre de usuario es requerido',
              onChanged: (value) => print('Username: $value'),
              validator: (value) {
                if (value == null || value.isEmpty || value.trim().isEmpty) {
                  return 'El nombre de usuario es requerido';
                }
                return null;
              }
            ),

            SizedBox(height: 10),

            CustomTextFormField(

              label: 'correo electrónico',
              hint: 'Ingrese su correo electrónico',
              errorMessage: 'El correo electrónico es requerido',
              onChanged: (value) => print('Email: $value'),
              validator: (value) {
                if (value == null || value.isEmpty || value.trim().isEmpty) {
                  return 'El correo electrónico es requerido';
                }
                return null;
              }
            ),

            SizedBox(height: 20),

            FilledButton.tonalIcon(
              onPressed: () {},
              label: const Text('Crear Usuario'),
              icon: Icon(Icons.person_add_alt_1_outlined),
          ),

        ]
      )
      );
  }
}
