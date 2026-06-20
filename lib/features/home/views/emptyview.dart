import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/constants/app_buttoncolor.dart';
import 'package:todo_app/core/constants/app_colors.dart';
import 'package:todo_app/shared/customtext.dart';

class Emptyview extends StatelessWidget {
  const Emptyview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Container(
        width: 70,
        height: 70,

        decoration: BoxDecoration(
          color: AppButtoncolor.button,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: SvgPicture.asset(
            "assets/Paper Plus - Iconly Pro.svg",
            width: 30,
            height: 30,
          ),
        ),
      ),
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(18),
              child: SizedBox(
                width: double.infinity,
                height: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: CircleAvatar(
                        radius: 30,
                        backgroundImage: const AssetImage(
                          'assets/head_reg.png',
                        ),
                      ),
                    ),
                    Gap(10),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Customtext(text: "hello !", fontsize: 16),
                          Gap(2),
                          Customtext(text: " Ali Khalil", fontsize: 16),
                        ],
                      ),
                    ),
                    Spacer(),

                    Icon(
                      CupertinoIcons.add_circled,
                      size: 35,
                      color: Colors.black,
                      weight: 20,
                    ),
                  ],
                ),
              ),
            ),
            Gap(100),
            Customtext(
              text:
                  "There are no tasks yet,\n     Press the button\n     To add New Task ",
              fontsize: 18,
            ),
            Gap(50),
            SvgPicture.asset("assets/emptyhome.svg"),
          ],
        ),
      ),
    );
  }
}
