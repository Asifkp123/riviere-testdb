import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../drivers/views/DriverView.dart';
import '../Widgets/LinearProgressIndicator.dart';

class SalesmanWithThreeTab extends StatelessWidget {
  const SalesmanWithThreeTab({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Salesman",
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13),
        child: Column(
          children: [
            sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                callNext(Driverview(), context);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 90,
                            width: width / 3.8,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(
                                  image: AssetImage(
                                    "assets/images/personimg.png",
                                  ),
                                  fit: BoxFit.fill),
                            ),
                          ),
                          sizedBoxWT5,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text_Widget(
                                    text: "Ahsan Abdullah",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: black1111,
                                  ),
                                  SizedBox(
                                    width: width / 4,
                                  ),
                                  Image.asset(
                                    "assets/images/edits.png",
                                    scale: 4,
                                  ),
                                ],
                              ),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "EMP ID ",
                                      style: GoogleFonts.poppins(
                                        fontSize: 10,
                                        color: grey5454,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "1030",
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: blue008E,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: "055 7483347",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: "EID 784 9876 1234567 1",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 15, vertical: 6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(26),
                                bottomRight: Radius.circular(26),
                              ),
                              color: blueDBF3,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                    text: "In charge Route",
                                    fontSize: 10,
                                    fontweight: FontWeight.w400,
                                    color: blue2C3F),
                                sizedBoxWT5,
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(18)),
                                  child: Center(
                                    child: Text_Widget(
                                      text: "102",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                sizedBoxWT5,
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(18)),
                                  child: Center(
                                    child: Text_Widget(
                                      text: "110",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                sizedBoxWT5,
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(18)),
                                  child: Center(
                                    child: Text_Widget(
                                      text: "111",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                sizedBoxWT5,
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(18)),
                                  child: Center(
                                    child: Text_Widget(
                                      text: "112",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Image.asset(
                                'assets/mapButton.png',
                                scale: 4,
                              ),
                              sizedBoxWT5,
                              Image.asset(
                                'assets/whatsAppButton.png',
                                scale: 4,
                              ),
                              sizedBoxWT5,
                              Image.asset(
                                'assets/callButton.png',
                                scale: 4,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
            sizedBoxHT5,
            Container(
              height: height/7,
              
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(13)
                ),
                child: HorizontalCalendar(),
            ),
            sizedBoxHT10,

            Linearprogressindicator(),
          ],
        ),
      ),
    );
  }
}
