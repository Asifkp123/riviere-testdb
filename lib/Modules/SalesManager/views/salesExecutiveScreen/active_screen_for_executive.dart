import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_salesExecutive_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/sale_executive_screen_info.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';

Widget activeExecutive(BuildContext context){
  List<String> routeNumbers=["111","123","345","349"];
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Column(
    children: [
      ListView.builder(
        shrinkWrap: true,
        itemCount: 10,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return   InkWell(
            onTap: () {
              callNext(SaleExecutiveScreenInfo(), context);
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

                          ],
                        ),
                      ),

                    ],
                  ),

                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      routeNumbers.length > 1
                          ? Container(
                        padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(26),
                            bottomRight: Radius.circular(26),
                          ),
                          color: blueDBF3,
                        ),
                        child: Row(
                          children: [
                            const Text_Widget(
                              text: "In charge Route",
                              fontSize: 10,
                              fontweight: FontWeight.w400,
                              color: blue2C3F,
                            ),
                            sizedBoxWT5,

                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  ...routeNumbers.map((route) {
                                    return Padding(
                                      padding: const EdgeInsets.only(left: 5),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(18),
                                        ),
                                        child: Center(
                                          child: Text_Widget(
                                            text: route,
                                            fontSize: 12,
                                            fontweight: FontWeight.w400,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                          : Container(
                        padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(26),
                            bottomRight: Radius.circular(26),
                          ),
                          color: blueDBF3,
                        ),
                        child: Row(
                          children: [
                            const Text_Widget(
                              text: "In charge Route",
                              fontSize: 10,
                              fontweight: FontWeight.w400,
                              color: blue2C3F,
                            ),
                            sizedBoxWT5,
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Center(
                                child: Text_Widget(
                                  text: routeNumbers[0],
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT5,
                    ],
                  )

                ],
              ),
            ),
          );

        },
      )
    ],
  );
}