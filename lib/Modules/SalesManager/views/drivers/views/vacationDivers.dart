import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_driver_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/vacationedDriverDetailScreen.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

Widget VacationDrivers(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Column(
    children: [
      ListView.builder(
        shrinkWrap: true,
        itemCount: 8,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                callNext(VacationedDriverDetailScreen(), context);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                  child: Row(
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
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: "Ahsan Abdullah",
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                  color: black1111,
                                ),
                                // InkWell(
                                //   onTap: () {
                                //     callNext(EditDriverForRoute(), context);
                                //   },
                                //   child: Image.asset(
                                //     "assets/images/edits.png",
                                //     scale: 4,
                                //   ),
                                // ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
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
                                    sizedBoxHT3,
                                    Text_Widget(
                                      text: "055 7483347",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: grey5454,
                                    ),
                                    sizedBoxHT5,
                                    Text_Widget(
                                      text: "EID 784 9876 123",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                                // Expanded(
                                //   child: Row(
                                //     mainAxisAlignment:
                                //         MainAxisAlignment.spaceEvenly,
                                //     children: [
                                //       Image.asset(
                                //         'assets/mapButton.png',
                                //         scale: 2.8,
                                //       ),
                                //       //sizedBoxWT5,
                                //       Image.asset(
                                //         'assets/whatsAppButton.png',
                                //         scale: 2.8,
                                //       ),
                                //       //sizedBoxWT5,
                                //       Image.asset(
                                //         'assets/callButton.png',
                                //         scale: 2.8,
                                //       ),
                                //     ],
                                //   ),
                                // ),
                              ],
                            ),
                            Row(
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Start : ",
                                        style: GoogleFonts.poppins(
                                          fontSize: 10,
                                          color: grey5454,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "01-12-2024",
                                        style: GoogleFonts.poppins(
                                          fontSize: 11,
                                          color: black0000,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxWT5,
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "End : ",
                                        style: GoogleFonts.poppins(
                                          fontSize: 10,
                                          color: grey5454,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "04-12-2024",
                                        style: GoogleFonts.poppins(
                                          fontSize: 11,
                                          color: black0000,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      )
    ],
  );
}
