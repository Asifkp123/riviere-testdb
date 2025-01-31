import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/sale_executive_screen_info.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/sales_executive_for_vacation.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/fontSize.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../Routes/homeScreen/edit_salesExecutive_for_route.dart';

Widget VacationExecutive(BuildContext context){
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Column(
    children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(text: "Sales Executives", fontSize: 14,fontweight: wt500,),
        ],
      ),
      sizedBoxHT10,
      ListView.builder(
        shrinkWrap: true,
        itemCount: 10,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return   InkWell(
            onTap: () {
              callNext(SalesExecutiveForVacation(), context);
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              margin: EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        height: 80,
                        width: width / 4.9,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(17),
                          image: DecorationImage(
                            image: AssetImage("assets/images/Ahsan.png"),
                            fit: BoxFit.cover,
                          ),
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
                                //     callNext(EditSalesExecutiveForRoute(), context);
                                //   },
                                //     child: Image.asset("assets/images/edits.png",scale: 4,)),
                              ],
                            ),

                            Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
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
                                      sizedBoxWT3,
                                      const Text_Widget(
                                        text: "055 7483347",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: grey5454,
                                      ),
                                      sizedBoxWT3,
                                      const Text_Widget(
                                        text: "EID 784 9876 12345671",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxHT20,
                                Expanded(
                                  child: Consumer<SalesManagerHomeScreenController>(
                                      builder: (context1,value1,child) {
                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                value1.launchGoogleMaps();
                                              },
                                              child: Image.asset(
                                                'assets/mapButton.png',
                                                scale: 2.8,
                                              ),
                                            ),
                                            sizedBoxWT5,
                                            InkWell(
                                              onTap: () {
                                                value1.launchWhatsApp();
                                              },
                                              child: Image.asset(
                                                'assets/whatsAppButton.png',
                                                scale: 2.8,
                                              ),
                                            ),
                                            sizedBoxWT5,
                                            InkWell(
                                              onTap: () {
                                                value1.launchPhoneDialer();
                                              },
                                              child: Image.asset(
                                                'assets/callButton.png',
                                                scale: 2.7,
                                              ),
                                            ),
                                          ],
                                        );
                                      }
                                  ),
                                ),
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
                ],
              ),
            ),
          );
        },
      )

    ],
  );
}