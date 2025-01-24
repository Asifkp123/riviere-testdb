import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';

class NotificationscreenServiceTech extends StatelessWidget {
  NotificationscreenServiceTech({super.key});

  List<String> sub = [
    "We’ve just received a high-priority service"
        "request for the cooling system at Client ABC's"
        "facility. The system is experiencing operational"
        "issues, and they need immediate assistance.",

    "A critical service request has come in for the"
        "cooling system at the facility of Client XYZ"
        "They are facing some serious operational"
        "problems and require urgent help.",

    "An urgent service request has been logged for"
        "the cooling system at Client XYZ'ssite. They are"
        "dealing with significant operational challenges"
        "and need prompt support.",

    "We've received an urgent service Request"
        "regarding the cooling system at Client XYZ's"
        "location. The system is having operational"
        "difficulties, And they require immediate"
        "assistance."
  ];

  List<String> dateTime = [
    "12-08-2024   12:40 PM",
    "12-08-2024   12:40 PM",
    "12-08-2024   12:40 PM",
    "12-08-2024   12:40 PM",
  ];

  List<String> heading = [
    "Equipment Service Request",
    "Request for Equipment Maintenance",
    "Equipment Repair Request Form",
    "Service Request for Equipment Issues",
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
