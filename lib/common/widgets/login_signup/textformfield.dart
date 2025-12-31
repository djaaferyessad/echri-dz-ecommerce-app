import 'package:flutter/material.dart';

class ETextFormFieldLoginSignup extends StatelessWidget {
  const ETextFormFieldLoginSignup({
    super.key,
    required this.text,
    required this.icon,
    this.validator,
    this.controller,
    this.obscureText = false,
  });
  final String text;
  final Widget icon;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator ,
      controller: controller ?? controller,
      obscureText: obscureText,
      decoration: InputDecoration(prefixIcon: icon, labelText: text),
    );
  }
}
