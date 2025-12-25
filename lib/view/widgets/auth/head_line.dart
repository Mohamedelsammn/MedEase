import 'package:flutter/material.dart';
import 'package:medease/utilis/colors.dart';

class HeadLineAuth extends StatelessWidget {
  const HeadLineAuth({super.key, required this.head, required this.title});
  final String head;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            head,
            style: const TextStyle(
                color: Colors.black, fontSize: 26, fontWeight: FontWeight.w500),
          ),
         const SizedBox(
            height: 10,
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              
                color: grey, fontSize: 12, fontWeight: FontWeight.normal),
          )
        ],
      ),
    );
  }
}
