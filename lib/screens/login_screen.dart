import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_input_field.dart';
import 'dashboard_screen.dart';
import '../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final authService = AuthService();
  bool loading = false;
  String? error;

  void login() async {
    setState(() {
      loading = true;
      error = null;
    });
    final success = await authService.login(
      emailController.text,
      passwordController.text,
    );
    setState(() {
      loading = false;
    });
    if (success)
      Navigator.pushReplacementNamed(context, '/dashboard');
    else
      setState(() {
        error = 'Invalid credentials';
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomInputField(controller: emailController, hintText: 'Email'),
            SizedBox(height: 16),
            CustomInputField(
              controller: passwordController,
              hintText: 'Password',
              obscureText: true,
            ),
            SizedBox(height: 16),
            if (error != null)
              Text(error!, style: TextStyle(color: Colors.red)),
            SizedBox(height: 16),
            loading
                ? CircularProgressIndicator()
                : CustomButton(text: 'Login', onPressed: login),
          ],
        ),
      ),
    );
  }
}
