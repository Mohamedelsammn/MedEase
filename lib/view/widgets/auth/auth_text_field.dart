import 'package:flutter/material.dart';
import 'package:medease/utilis/colors.dart';

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.hintText,
    required this.suffixIcon,
    required this.obscureText,
    required this.controller,
    required this.padding,
    required this.validator, required this.type,
  });
  final String hintText;
  final Widget suffixIcon;
  final bool obscureText;
  final TextEditingController controller;
  final double padding;
  final Function validator;
  final TextInputType type;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) => validator(value),
      controller: controller,
      obscureText: obscureText,
      keyboardType: type,
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(padding),
        enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.withOpacity(.5)),
            borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: grey.withOpacity(.5)),
            borderRadius: BorderRadius.circular(10)),
        errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red),
            borderRadius: BorderRadius.circular(10)),
        focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red),
            borderRadius: BorderRadius.circular(10)),
        hintText: hintText,
        hintStyle: const TextStyle(color: grey, fontSize: 15),
        suffixIcon: suffixIcon,
       
      ),
    );
  }
}
