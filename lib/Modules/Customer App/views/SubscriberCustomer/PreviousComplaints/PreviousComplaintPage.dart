import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../Profile/complaintRegistrationScreen.dart';

class PreviousComplaintPage extends StatelessWidget {
  List<String> image = [
    "assets/complaintDispencer.png",
    "assets/complaintDispencer.png",
    "assets/complaintDispencer.png",
    "assets/complaintDispencer.png",
  ];
  List<String> problem = [
    "Overheating",
    "Overheating",
    "Overheating",
    "Overheating",
  ];
  List<String> name = [
    "Mini water dispenser",
    "Mini water dispenser",
    "Mini water dispenser",
    "Mini water dispenser",
  ];
  List<String> discription = [
    "I received a water gallon that is leaking,\ncausing inconvenience.",
    "I received a water gallon that is leaking,\ncausing inconvenience.",
    "I received a water gallon that is leaking,\ncausing inconvenience.",
    "I received a water gallon that is leaking,\ncausing inconvenience.",
  ];
  List<String> date = [
    "12-08-2024   12:40 PM",
    "12-08-2024   12:40 PM",
    "12-08-2024   12:40 PM",
    "12-08-2024   12:40 PM",
  ];
  List<String> firstStatus = [
    "Pending",
    "Serviced",
    "Pending",
    "Pending",
  ];
  List<String> pendingImage = [
    "assets/pendingImage.png",
    "assets/serviceIcon.png",
    "assets/pendingImage.png",
    "assets/pendingImage.png",
  ];

  PreviousComplaintPage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Previous Complaints',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: problem.length,
                        itemBuilder: (context, index) {
                          // Check for serviced status at index 1
                          bool isServiced = firstStatus[index] == "Serviced";
                          return Container(
                            margin: EdgeInsets.only(bottom: 12),
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(23),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Image
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: Image.asset(
                                    image[index],
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                SizedBox(width: 12),
                                // Content
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            problem[index],
                                            style: GoogleFonts.poppins(
                                              color: Colors.blue,
                                              fontWeight: FontWeight.w600,
                                              fontSize: width / 25,
                                            ),
                                          ),
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isServiced
                                                  ? Colors.green.withOpacity(0.1)
                                                  : Colors.orange.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(13),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  firstStatus[index],
                                                  style: GoogleFonts.poppins(
                                                    color: isServiced
                                                        ? Colors.green
                                                        : Colors.orange,
                                                    fontSize: width / 32,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                SizedBox(width: 4),
                                                Image.asset(
                                                  isServiced
                                                      ? "assets/serviceIcon.png" // Green tick image for serviced
                                                      : pendingImage[index], // Pending image for others
                                                  scale: 4,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        name[index],
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 30,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        discription[index],
                                        style: GoogleFonts.poppins(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w400,
                                          fontSize: width / 32,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Padding(
                                        padding: EdgeInsets.only(left: width / 2.99),
                                        child: Text(
                                          date[index],
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w500,
                                            fontSize: width / 34,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Register Complaint button
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: ElevatedButton(
                onPressed: () {
                  callNext(ComplaintRegistrationScreen(), context);
                  // Register Complaint logic here
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: width / 4.34, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  backgroundColor: blue2C3F,
                ),
                child: Text(
                  "Register Complaint",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: width / 25,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
