import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/fontSize.dart';

Widget VacationExecutive(BuildContext context){
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Column(
    children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(text: "Sales Executives", fontSize: 14,fontweight: wt500,),
          Container(
           padding: EdgeInsets.symmetric(horizontal:10 ,vertical: 8),
            decoration: BoxDecoration(
              color: blue3F9D,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    // Navigator.push(context, MaterialPageRoute(builder: (context) => ,));
                  },
                  child: Container(
                    //   padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: whiteFFFF, width: 2)),
                    child: Center(
                      child: Icon(
                        Icons.add,
                        size: 12,
                        color: whiteFFFF,
                      ),
                    ),
                  ),
                ),
                sizedBoxWT5,
                Text_Widget(
                  text: "Add Sales Executive",
                  fontSize: font14,
                  fontweight: wt500,
                  color: Colors.white,
                ),

              ],
            ),
          ),
        ],
      ),
      sizedBoxHT10,
      ListView.builder(
        shrinkWrap: true,
        itemCount: 8,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return   Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: (){
                // callNext(Driverview(), context);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 15),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 70,
                            width: width/4.9,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(17),
                              image: DecorationImage(image: AssetImage("assets/images/personimg.png",),fit: BoxFit.cover),
                            ),
                          ),
                          sizedBoxWT5,
                          Column(crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text_Widget(text: "Ahsan Abdullah", fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                                  SizedBox(width: width/3.6,),
                                  Row(
                                    children: [
                                      Image.asset("assets/images/edits.png",scale: 4,),
                                    ],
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
                              Text_Widget(text: "055 7483347", fontSize: 10,fontweight: FontWeight.w400,color: grey5454,),
                              sizedBoxWT3,
                              Text_Widget(text: "EID 784 9876 12345671", fontSize: 10,fontweight: FontWeight.w400,color: grey5454,),

                            ],
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 15,vertical: 6),
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(26),
                                bottomRight: Radius.circular(26),
                              ),
                              color: blueDBF3,
                            ),
                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(text: "In charge Route", fontSize: 10,fontweight: FontWeight.w400,color: blue2C3F),
                                sizedBoxWT5,
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(18)
                                  ),
                                  child: Center(child: Text_Widget(text: "110", fontSize: 12,fontweight: FontWeight.w400,color: Colors.black,),
                                  ),
                                ),
                                sizedBoxWT5,
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(18)
                                  ),
                                  child: Center(child: Text_Widget(text: "102", fontSize: 12,fontweight: FontWeight.w400,color: Colors.black,),
                                  ),
                                ),
                                sizedBoxWT5,
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(18)
                                  ),
                                  child: Center(child: Text_Widget(text: "115", fontSize: 12,fontweight: FontWeight.w400,color: Colors.black,),
                                  ),
                                )

                              ],
                            ),
                          ),
                          Row(
                            children: [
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
          );

        },
      )

    ],
  );
}