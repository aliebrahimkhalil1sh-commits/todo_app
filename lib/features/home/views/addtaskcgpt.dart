import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:todo_app/core/constants/app_buttoncolor.dart';
import 'package:todo_app/core/constants/app_colors.dart';
import 'package:todo_app/shared/custombutton.dart';

class Addtaskview2 extends StatefulWidget {
  const Addtaskview2({super.key});

  @override
  State<Addtaskview2> createState() => _Addtaskview2State();
}

class _Addtaskview2State extends State<Addtaskview2> {
  String? selectedGroup;

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController =
      TextEditingController();
  final TextEditingController endTimeController = TextEditingController();

  InputDecoration fieldDecoration({
    required String hintText,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,

      hintStyle: const TextStyle(
        fontSize: 13,
        color: Colors.grey,
      ),

      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,

      prefixIconConstraints: const BoxConstraints(
        minWidth: 43,
        minHeight: 48,
      ),

      suffixIconConstraints: const BoxConstraints(
        minWidth: 43,
        minHeight: 48,
      ),

      filled: true,
      fillColor: Colors.white,

      isDense: true,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 15,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFFE0E0E0),
          width: 1,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFFE0E0E0),
          width: 1,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1,
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Colors.red,
          width: 1,
        ),
      ),
    );
  }

  Future<void> pickEndTime() async {
    FocusScope.of(context).unfocus();

    final DateTime now = DateTime.now();

    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 10),
    );

    if (selectedDate == null || !mounted) return;

    final TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (selectedTime == null || !mounted) return;

    final String dateText =
        MaterialLocalizations.of(context).formatMediumDate(selectedDate);

    final String timeText = selectedTime.format(context);

    setState(() {
      endTimeController.text = '$dateText   $timeText';
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    endTimeController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },

      child: Scaffold(
        backgroundColor: AppColors.primary,

        body: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior.onDrag,

            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 20,
            ),

            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 55,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/head_reg.png',
                      width: double.infinity,
                      height: 160,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const Gap(25),

                // Title
                SizedBox(
                  height: 82,
                  child: TextFormField(
                    controller: titleController,
                    decoration: fieldDecoration(
                      hintText: 'Title',
                    ),
                  ),
                ),

                const Gap(10),

                // Description
                SizedBox(
                  height: 82,
                  child: TextFormField(
                    controller: descriptionController,
                    decoration: fieldDecoration(
                      hintText: 'Description',
                    ),
                  ),
                ),

                const Gap(10),

                // Group
                SizedBox(
                  height: 82,
                  child: DropdownButtonFormField<String>(
                    initialValue: selectedGroup,
                    isExpanded: true,

                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 22,
                    ),

                    decoration: fieldDecoration(
                      hintText: 'Group',
                    ),

                    items: const [
                      DropdownMenuItem<String>(
                        value: 'Home',
                        child: Row(
                          children: [
                            Icon(
                              Icons.home_rounded,
                              color: Colors.pink,
                              size: 20,
                            ),
                            Gap(10),
                            Text(
                              'Home',
                              style: TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ),

                      DropdownMenuItem<String>(
                        value: 'Personal',
                        child: Row(
                          children: [
                            Icon(
                              Icons.person_rounded,
                              color: Colors.green,
                              size: 20,
                            ),
                            Gap(10),
                            Text(
                              'Personal',
                              style: TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ),

                      DropdownMenuItem<String>(
                        value: 'Work',
                        child: Row(
                          children: [
                            Icon(
                              Icons.work_rounded,
                              color: Colors.black,
                              size: 20,
                            ),
                            Gap(10),
                            Text(
                              'Work',
                              style: TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],

                    onChanged: (String? value) {
                      setState(() {
                        selectedGroup = value;
                      });
                    },
                  ),
                ),

                const Gap(10),

                // End Time
                SizedBox(
                  height: 52,
                  child: TextFormField(
                    controller: endTimeController,
                    readOnly: true,
                    onTap: pickEndTime,

                    decoration: fieldDecoration(
                      hintText: 'End Time',

                      prefixIcon: Icon(
                        Icons.calendar_month_rounded,
                        color: AppButtoncolor.button,
                        size: 19,
                      ),
                    ),
                  ),
                ),

                const Gap(45),

                Custombutton(
                  text: 'Add Task',
                  fontWeight: FontWeight.w400,
                  width: double.infinity,
                  height: 50,

                  onPressed: () {
                    debugPrint('Title: ${titleController.text}');
                    debugPrint(
                      'Description: ${descriptionController.text}',
                    );
                    debugPrint('Group: $selectedGroup');
                    debugPrint(
                      'End Time: ${endTimeController.text}',
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}