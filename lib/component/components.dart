import 'package:flutter/material.dart';
import 'package:shopcraft/colors/colors.dart';
Widget defultTextFormField({
  required TextEditingController controller,
  required TextInputType type,
  Function(String)? onSubmit,
  Function(String)? onChanged,
  required String label,
  IconData? prefix,
  bool isPassword=false,
  IconData? suffix,
  required String? Function(String?)? validator,
  VoidCallback? suffixPressed,
})=>TextFormField(
  controller: controller,
  keyboardType: type,
  onFieldSubmitted: onSubmit,
  onChanged: onChanged,
  validator: validator,
  obscureText: isPassword,
  decoration: InputDecoration(
    // hintText: "Email Address",
    labelText: label,
    border: OutlineInputBorder(),
    prefixIcon: Icon(prefix),
    suffix: suffix != null
        ? IconButton(
      icon: Icon(suffix),
      onPressed: suffixPressed,
    )
        : null,
  ),

);
