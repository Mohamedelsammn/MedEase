// ignore_for_file: unused_element

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:medease/utilis/colors.dart';

class CardTExtField extends StatelessWidget {
  const CardTExtField(
      {super.key,
      required this.header,
      required this.hintText,
      required this.validator,
      required this.controller, required this.inputFormatters, required this.keyboardType});

  final String header;
  final String hintText;
  final Function validator;
  final TextEditingController controller;
  final List<TextInputFormatter> inputFormatters;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          header,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(
          height: 10,
        ),
        TextFormField(
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          keyboardType: keyboardType,
          controller: controller,
          validator: (value) => validator(value),
          inputFormatters: inputFormatters,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(color: grey, fontSize: 14),
            contentPadding: const EdgeInsets.all(10),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.withOpacity(.5))),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.withOpacity(.5))),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.withOpacity(.5))),
            errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.red)),
            focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Colors.red)),
          ),
        )
      ],
    );
  }
}

class _CardNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text;

    // Remove all non-digits
    final newText = text.replaceAll(RegExp(r'\D'), '');

    // Insert spaces after every four characters
    var newTextWithSpaces = '';
    for (var i = 0; i < newText.length; i += 4) {
      if (i > 0) newTextWithSpaces += ' ';
      newTextWithSpaces += newText.substring(i, i + 4);
    }

    return TextEditingValue(
      text: newTextWithSpaces,
      selection: TextSelection.collapsed(offset: newTextWithSpaces.length),
    );
  }
}
