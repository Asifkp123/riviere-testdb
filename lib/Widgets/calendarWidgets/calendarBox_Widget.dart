import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../Constants/myColors.dart';
import '../../Modules/Sales Executive/controller/salesExecutiveProvider.dart';

class CalenderBox_Widget extends StatelessWidget {
  final Color? iconColor;
  const CalenderBox_Widget({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    TextEditingController datePickerController = TextEditingController();

    void onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: DateTime.now(),
        firstDate: DateTime(2015),
        initialDate: DateTime.now(),
      );

      if (pickedDate != null) {
        datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
      }
    }

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      height: height / 18.7,
      width: width / 7.7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: IconButton(
        color: black0000,
        icon: Icon(
          Icons.calendar_month_outlined,
          color: iconColor,
        ),
        onPressed: () {
          onTapFunction(context);
        },
      ),
    );
  }
}

class CalenderBoxWithDate_Widget extends StatelessWidget {

  final String userId;
  final String enquiryStatus;
  final String regionId;
  final String route;
  final Color? iconColor;
  const CalenderBoxWithDate_Widget({super.key,required this.userId,required this.regionId,required this.enquiryStatus,required this.route,this.iconColor});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutiveProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);

    void onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: enquiryStatus=="FOLLOWUP"?DateTime(2100):DateTime.now(),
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
        salesExecutiveProvider.datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
        DateTime startDate = DateTime.now();
        DateTime endDate = DateTime.now();
        startDate = pickedDate;
        endDate = startDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
        salesExecutiveProvider.fetchEnquiries(userId, enquiryStatus,regionId,route,startDate, endDate);
      }
    }

    return InkWell(
      onTap: () => onTapFunction(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11),
        height: 50,
        width: 110,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: whiteFFFF,
        ),
        child: Row(
          children: [
            Expanded(
              child: Consumer<SalesExecutiveProvider>(
                builder: (context12,provider,child) {
                  return Text(
                    provider.datePickerController.text,
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: 'Poppins',
                      package: 'google_fonts',
                    ),
                  );
                }
              ),
            ),
            InkWell(
                //onTap: () => onTapFunction(context),
                child: Icon(Icons.calendar_month_outlined, color: iconColor,size: 20,)),
            sizedBoxWT3
          ],
        ),
      ),
    );
  }
}
