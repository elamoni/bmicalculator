import 'package:flutter/material.dart';


class AppInputField extends StatelessWidget {
  final String lableText;
  final TextEditingController controller;
  final TextInputType textInputType;
  const AppInputField({
    super.key,
    required this.textInputType,
    required this.controller,
    required this.lableText,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: lableText,
        label: Text(lableText),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.green),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.green),
        ),
      ),
    );
  }
}
