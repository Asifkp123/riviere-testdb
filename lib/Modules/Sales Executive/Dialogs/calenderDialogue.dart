import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../Constants/myColors.dart'; // For date formatting

class CalenderBoxWithDateSalesReport extends StatelessWidget {
  final Color? iconColor;
  final Function(DateTime)? onDateSelected;
  final TextEditingController controller; // Pass the controller from outside

  const CalenderBoxWithDateSalesReport({
    super.key,
    this.iconColor,
    this.onDateSelected,
    required this.controller, // Require the controller
  });

  @override
  Widget build(BuildContext context) {
    Future<void> onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: DateTime.now(),
        firstDate: DateTime(2015),
        initialDate: DateTime.now(),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: iconColor != null
                  ? const ColorScheme.light(primary: blue3F9D)
                  : Theme.of(context).colorScheme,
            ),
            child: child!,
          );
        },
      );

      if (pickedDate != null) {
        // Format the picked date
        String formattedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
        controller.text = formattedDate;
        if (onDateSelected != null) {
          onDateSelected!(pickedDate);
        }
      }
    }

    return InkWell(
      onTap: () => onTapFunction(context),
      child: Container(
        height: 49,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              constraints: const BoxConstraints(
                minWidth: 80,
                maxWidth: 91,
              ),
              child: TextField(
                onTap: () => onTapFunction(context),
                controller: controller,
                readOnly: true,
                style: const TextStyle(
                  fontSize: 14,
                  fontFamily: 'Poppins',
                  package: 'google_fonts',
                ),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.only(left: 8),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Icon(Icons.calendar_month_outlined, color: iconColor),
            ),
          ],
        ),
      ),
    );
  }
}
