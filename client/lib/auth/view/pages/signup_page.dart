import 'package:client/auth/view/widgets/AuthButton.dart';
import 'package:client/auth/view/widgets/customTextField.dart';
import 'package:client/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Sign Up.",
                style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 40),
              Customtextfield(hintText: "Name", textController: nameController),
              SizedBox(height: 20),
              Customtextfield(
                hintText: "Email",
                textController: emailController,
              ),
              SizedBox(height: 20),
              Customtextfield(
                hintText: "Password",
                textController: passwordController,
                isObscure: true,
              ),
              SizedBox(height: 20),
              Authbutton(buttonText: "Sign Up", buttonFunction: () {}),
              SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  text: "Already have an account? ",
                  style: TextTheme.of(context).titleMedium,
                  children: [
                    TextSpan(
                      text: "Sign In",
                      style: TextStyle(color: Pallete.gradient2),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
