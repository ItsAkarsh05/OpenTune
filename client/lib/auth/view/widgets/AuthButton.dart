import 'package:client/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

class Authbutton extends StatelessWidget {
  final String buttonText;
  final VoidCallback buttonFunction;
  const Authbutton({
    super.key,
    required this.buttonText,
    required this.buttonFunction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [Pallete.gradient1, Pallete.gradient2],
        ),
      ),
      child: ElevatedButton(
        onPressed: buttonFunction,
        child: Text(buttonText),
        style: ElevatedButton.styleFrom(
          minimumSize: Size(double.infinity, 60),
          backgroundColor: Colors.transparent,
          padding: EdgeInsets.all(27),
          textStyle: TextStyle(
            color: Pallete.whiteColor,
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
