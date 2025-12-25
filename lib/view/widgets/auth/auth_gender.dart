import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthGender extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChangedGender; // Add this line
  const AuthGender({
    Key? key,
    this.onChanged,
    this.validator,
    this.onChangedGender, // Add this line
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.grey,
        ),
      ),
      child: DropdownButtonFormField(
        items:  [
          DropdownMenuItem(
            child: Text("Male".tr),
            value: "Male",
          ),
          DropdownMenuItem(
            child: Text("Female".tr),
            value: "Female",
          ),
        ],
        onChanged: (value) {
          onChanged?.call(value.toString());
          onChangedGender
              ?.call(value.toString()); // Call onChangedGender callback
        },
        validator: validator,
        decoration:  InputDecoration(
          contentPadding: const EdgeInsets.all(10),
          hintText: "Select gender".tr,
          border: InputBorder.none,
        ),
      ),
    );
  }
}
