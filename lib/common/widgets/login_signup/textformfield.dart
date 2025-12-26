import 'package:flutter/material.dart';

class ETextFormFieldLoginSignup extends StatelessWidget {
  const ETextFormFieldLoginSignup({
    super.key,
    required this.text,
    required this.icon,
  });
  final String text;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(prefixIcon: icon, labelText: text),
    );
  }
}
