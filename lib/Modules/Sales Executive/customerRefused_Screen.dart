import 'package:flutter/cupertino.dart';
import 'package:riviere/Widgets/calendarWidgets/calendarTextfield_Widget.dart';

import '../../Constants/myColors.dart';

class CustomerRefused_Screen extends StatelessWidget {
  const CustomerRefused_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                padding: const EdgeInsets.only(left: 12,top: 2),
                height:height/17.5,
                width: width/2.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color:whiteFFFF,
                ),

                child: const CalendarTextfield_Widget(
                  label: 'From Date',
                  iconColor: black0000,
                ),
              ),

              Container(
                padding: const EdgeInsets.only(left: 12,top: 2),
                height:height/17.5,
                width: width/2.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color:whiteFFFF,
                ),

                child: const CalendarTextfield_Widget(
                  label: 'To Date',
                  iconColor: black0000,
                ),
              )

            ],
          ),
        )
      ],

    );
  }
}
