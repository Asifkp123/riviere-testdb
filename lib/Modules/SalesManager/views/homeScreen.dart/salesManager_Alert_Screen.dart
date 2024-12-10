import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

void assignSuccessAlertDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;
      return AlertDialog(
        backgroundColor: greyF3F3,
        insetPadding: const EdgeInsets.symmetric(horizontal: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Container(
          height: height/3.4,
          child: Column(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/images/Comfirm_Successfull.gif",
                scale: 7,
              ),
              const Text(
                'Successfully Added To Route',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
void approvalRequestAlertDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      final mainPro = Provider.of<MainProvider>(context);
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;
      return AlertDialog(
        backgroundColor: greyF3F3,
        insetPadding: const EdgeInsets.symmetric(horizontal: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Container(
          height: height/3.9,
          child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
               Text(
                'Company Adjustment Request',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text("40 AED - 20 AED = 20 AED",
               style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),),

              Container(
                padding: EdgeInsets.symmetric(vertical: 15,horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Five Gallon Bottle",
                        style: GoogleFonts.poppins(
                          color: black1111,
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                        )),

                    SizedBox(
                      width: width / 4,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: (){
                              mainPro.decrementBottle(mainPro.bottleCount);
                            },
                            child:  CircleAvatar(
                              radius: 12,
                              backgroundColor: blueF3FF,
                              child: Icon(
                                CupertinoIcons.minus,
                                color: blue2C3F,
                                size: 16,
                              ),
                            ),
                          ),
                          Text_Widget(
                            text: '${mainPro.bottleCount}',
                            fontSize: 12,
                            fontweight: wt500,
                          ),
                          InkWell(
                            onTap: (){
                              mainPro.incrementBottle(mainPro.bottleCount);
                              print("bottleCount");
                              print(mainPro.bottleCount);
                            },
                            child:  CircleAvatar(
                              radius: 12,
                              backgroundColor: blueF3FF,
                              child: Icon(
                                CupertinoIcons.plus,
                                color: blue2C3F,
                                size: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: (){

                    },
                    child: Container(
                        width: width/2.8,
                        // padding: EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                            color: whiteF4F4,
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(color: blue2C3F,width: 0.5)
                        ),
                        child: Center(
                          child: Text("Cancel",
                              style: GoogleFonts.poppins(
                                color: blue2C3F,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              )
                          ),
                        )
                    ),
                  ),
                  SizedBox(width: 5,),

                  InkWell(
                    onTap: (){
                      finish(context);
                    },
                    child: Container(
                        width: width/2.8,
                        // padding: EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: blue2C3F
                        ),
                        child: Center(
                          child: Text("Submit",
                              style: GoogleFonts.poppins(
                                color: whiteFFFF,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              )
                          ),
                        )
                    ),
                  ),
                ],
              ),

            ],
          ),
        ),
      );
    },
  );
}

