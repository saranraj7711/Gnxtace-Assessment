import 'package:flutter/material.dart';
import 'package:gnxtach/provider/password_toggle_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../widget/text_form_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController mailControl = TextEditingController();
  TextEditingController passWordControl = TextEditingController();
  GlobalKey<FormState> globalKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final passwordToggle = context.watch<PasswordToggleProvider>();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(right: 10, left: 10),
        child: Form(
          key: globalKey,
          child: Column(
            children: [
              Center(
                child: Container(
                  height: 300,
                  width: 400,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/one.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),

              // EMAIL FIELD
              CustomTextEditingControler(
                validator: (data) {
                  if (data == null || data.isEmpty) {
                    return 'please enter email';
                  }
                  return null;
                },
                controler: mailControl,
                hintText: 'Enter yout email',
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              SizedBox(height: 20),

              // PASSWORD FIELD
              CustomTextEditingControler(
                validator: (data) {
                  if (data == null || data.isEmpty) {
                    return 'Please enter password';
                  }
                  return null;
                },
                controler: passWordControl,
                obscureText: passwordToggle.hidepassword,
                hintText: 'Enter yout Password',
                labelText: 'Password',
                prefixIcon: Icon(Icons.password_outlined),
                suffixIconButton: IconButton(
                  onPressed: () {
                    passwordToggle.passToggle();
                  },
                  icon: passwordToggle.hidepassword
                      ? Icon(Icons.visibility_off_outlined)
                      : Icon(Icons.visibility_outlined),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(250, 55),
                  backgroundColor: Colors.orange[200],
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  if (globalKey.currentState!.validate()) {
                    context.go('/productscreen');
                  }
                },
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
