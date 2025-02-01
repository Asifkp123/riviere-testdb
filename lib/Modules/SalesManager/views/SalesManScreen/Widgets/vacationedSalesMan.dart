import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/vacationedSalesManDetailsScreen.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Routes/homeScreen/edit_saleman_for_route.dart';

Widget VacationedSalesman(BuildContext context) {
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
                callNext(VacationedSalesManDetailsScreen(), context);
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
                                  //   onTap: (){
                                  //     callNext(EditSalesManForRoute(), context);
                                  //   },
                                  //     child: Image.asset("assets/images/edits.png",scale: 4,)
                                  // ),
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
                                    child: Row(mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Image.asset(
                                          'assets/mapButton.png',
                                          scale: 3,
                                        ),
                                        sizedBoxWT5,
                                        Image.asset(
                                          'assets/whatsAppButton.png',
                                          scale: 3,
                                        ),
                                        sizedBoxWT5,
                                        Image.asset(
                                          'assets/callButton.png',
                                          scale: 3,
                                        ),
                                      ],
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
            ),
          );
        },
      )
    ],
  );
}
