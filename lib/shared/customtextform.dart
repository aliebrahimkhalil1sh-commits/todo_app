import 'package:flutter/material.dart';
import 'package:todo_app/shared/customtext.dart';

class Customtextform extends StatelessWidget {
  const Customtextform({super.key, required this.hinttext, required this.pericon,  this.sufficon, this.obscureText, });
   final String hinttext ;
   final IconData pericon ;
   final IconData? sufficon ;
   final bool? obscureText ;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
              width: 320,
              child: TextFormField(
                obscureText:obscureText ?? false ,
                decoration: InputDecoration(
                  hint: Customtext(text: hinttext,fontWeight: FontWeight.w200,textAlign: TextAlign.start,fontsize: 15,),
                  prefixIcon: Icon(pericon,color: Colors. black,fontWeight: FontWeight.bold,),
                  suffixIcon: Icon(sufficon,color: Colors. black,fontWeight: FontWeight.bold,),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: Colors.blueGrey,
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(
                      color: Colors.amber,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            );
  }
}