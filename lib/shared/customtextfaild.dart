import 'package:flutter/material.dart';

class Customtextfaild extends StatelessWidget {
  const Customtextfaild({super.key, required this.hinttext});
  final String hinttext;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,

      child: TextField(
        decoration: InputDecoration(
          hintText: hinttext,

          fillColor: Colors.white,
          filled: true,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(color: Colors.blue, width: 1),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Colors.black, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Colors.blueGrey, width: 1),
          ),
        ),
      ),
    );
  }
}
