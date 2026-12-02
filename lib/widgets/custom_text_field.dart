import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController Controller;
  final String hint;
  final bool obscure;
  final IconData prefixIcon;
  final IconData? suffixIcon;

  const new({
    super.key,
    required this.Controller,
    required this.hint,
    this.obscure = false,
    required this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: TextFormField(
        controller: Controller,
        obscureText: obscure,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'required';
          } else if (hint == "Name" && value.length < 3) {
            return 'name less than 3 characters';
          } else if (hint == "Email" && !value.contains("@")) {
            return 'email must contain @';
          } else if (hint == "Password" && value.length < 8) {
            return 'password less than 8 characters';
          }
          return null;
        },
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(prefixIcon),
          suffixIcon: Icon(suffixIcon),
        ),
      ),
    );
  }
}
