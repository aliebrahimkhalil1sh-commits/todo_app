import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/constants/app_colors.dart';
import 'package:todo_app/features/auth/views/loginview.dart';
import 'package:todo_app/shared/custombutton.dart';
import 'package:todo_app/shared/customtext.dart';
import 'package:todo_app/shared/customtextform.dart';

class Registerview extends StatelessWidget {
  const Registerview({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset("assets/head_reg.png"),
              Gap(50),
              Customtextform(
                hinttext: "Username",
                pericon: CupertinoIcons.person,
              ),
              Gap(20),
              Customtextform(
                obscureText: true,
                hinttext: "password",
                pericon: CupertinoIcons.lock,
                sufficon: CupertinoIcons.eye,
              ),
              Gap(20),
              Customtextform(
                obscureText: true,
                hinttext: "confirm password",
                pericon: CupertinoIcons.lock,
                sufficon: CupertinoIcons.eye,
              ),
              Gap(30),
          
              Custombutton(
                text: "Register",
                fontWeight: FontWeight.w300,
                onPressed: () {},
                width: 300,
                height: 45,
              ),
              Gap(30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Customtext(text: "Already Have An Account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => loginview()),
                      );
                    },
                    child: Customtext(text: "Login  "),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
