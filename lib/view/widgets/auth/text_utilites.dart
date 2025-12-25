import 'package:flutter/material.dart';

// ignore: camel_case_types
class Text_utelites extends StatelessWidget {
  const Text_utelites({
    super.key,
    required this.text,
    required this.color,
    required this.weight,
    required this.textDecoration,
    required this.size,
  });
  final String text;
  final Color color;
  final FontWeight weight;
  final TextDecoration textDecoration;
  final double size;
  @override
  Widget build(BuildContext context) {
    return Text(
      
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        decoration: textDecoration,
        color: color,
        fontSize: size,
        fontWeight:weight,
      ),
    );
  }
}
