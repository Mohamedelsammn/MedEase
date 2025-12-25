import 'package:flutter/material.dart';
import 'package:medease/utilis/colors.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({super.key, required this.text, required this.prefixIcon});
  final String text;
  final Widget prefixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.all(10),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: mainColor),
          ),

          hintText: text,
          hintStyle: const TextStyle(
            color: grey,
          ),
          
          prefixIcon: prefixIcon,
          ),
    );
  }
}
