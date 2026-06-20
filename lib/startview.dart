import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/constants/app_colors.dart';
import 'package:todo_app/shared/custombutton.dart';
import 'package:todo_app/shared/customtext.dart';

class Startview extends StatelessWidget {
  const Startview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Gap(120),
            Container(
              height: 300,
              child: Center(child: SvgPicture.asset("assets/svgstartpic.svg")),
            ),
            Gap(50),
            Customtext(
              text: "Welcome To \nDo It !",
              fontsize: 24,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
            ),

            Gap(35),
            Customtext(
              textAlign: TextAlign.center,
              text: "Ready to conquer your tasks? Let's Do \nIt together.",
              fontsize: 16,
              fontWeight: FontWeight.w300,
            ),

            Spacer(),
            Custombutton(
              width: 300.w,
              height: 45.h,
              
              text: "Let’s Start",
              fontWeight: FontWeight.w500,
              onPressed: () {},
            ),
            Gap(25),
          ],
        ),
      ),
    );
  }
}
