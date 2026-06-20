import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/constants/app_colors.dart';
import 'package:todo_app/shared/custombutton.dart';
import 'package:todo_app/shared/customtextfaild.dart';

class Addtaskview extends StatelessWidget {
  const Addtaskview({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SingleChildScrollView(
          child: Column(
          
            children: [
              Gap(60),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20 ,horizontal: 80),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(20),
                  child: Image.asset("assets/head_reg.png",)),
              ),
              Gap(20),
              Customtextfaild(hinttext: "title"),
              Gap(10),
              Customtextfaild(hinttext: "discription"),
              Gap(10),
              Customtextfaild(hinttext: "Group"),
              Gap(10),
              Customtextfaild(hinttext: "End Time"),
              Gap(70),
              Custombutton(text: "ADD Task", fontWeight: FontWeight.w400, onPressed: (){},width: 270,height: 50,)
            ],
          ),
        ),
      ),
    );
  }
}
