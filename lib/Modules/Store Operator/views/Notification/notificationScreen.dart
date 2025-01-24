import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class NotificationScreen_StoreOperator extends StatelessWidget {
  NotificationScreen_StoreOperator({super.key});

  List<String> sub = [
    "A high-priority request has been received to refill"
        "stock in the storage area. Immediate action is required"
        "to ensure uninterrupted supply for client orders.",

    "An urgent maintenance request has been logged for"
        "the water filtration system. Operational efficiency"
        "is affected, and immediate attention is needed.",

    "A delivery issue has been reported for Client ABC."
        "The delivery team is facing logistical problems, and"
        "support is needed to resolve this promptly.",

    "A critical alert has been received regarding the"
        "bottling machine. The equipment is experiencing"
        "operational issues and requires urgent repairs."
  ];

  List<String> dateTime = [
    "12-08-2024   12:40 PM",
    "12-08-2024   12:40 PM",
    "12-08-2024   12:40 PM",
    "12-08-2024   12:40 PM",
  ];
  List<String> heading = [
    "Stock Refill Request",
    "Urgent Maintenance Required",
    "Delivery Issue Alert",
    "Equipment Malfunction Notice",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Appbar_Widget(
        title: "Notification",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              sizedBoxHT5,
              ListView.builder(
                itemCount: heading.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 10),
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(23),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.10),
                          blurRadius: 8,
                          spreadRadius: 1,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          heading[index],
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: wt500,
                            color: Colors.black,
                          ),
                        ),
                        sizedBoxHT5,
                        Text(
                          sub[index],
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: wt400,
                            color: black5454,
                            // letterSpacing: 1.4
                          ),
                        ),
                        sizedBoxHT5,
                        Text(
                          dateTime[index],
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: wt400,
                            color: grey8585,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
