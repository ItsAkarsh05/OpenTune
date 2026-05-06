import 'package:flutter/material.dart';

class Customtextfield extends StatelessWidget {
  final String hintText;
  final TextEditingController textController;
  final bool isObscure;

  const Customtextfield({
    super.key,
    required this.hintText,
    required this.textController,
    this.isObscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(hintText: hintText),
      obscureText: isObscure,
      validator: (val) {
        if (val!.trim().isEmpty) {
          return "$hintText is Missing";
        }
        return null;
      },
    );
  }
}
