import 'package:flutter/material.dart';

class MyTextFormField extends StatelessWidget {
  final String hint;
  final Icon icon;
  final TextEditingController controller;
  const MyTextFormField({super.key, required this.hint, required this.icon, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey.shade300,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(12),
        ),
         prefixIcon: icon,
         hintText: hint,
      ),
    );
  }
}
