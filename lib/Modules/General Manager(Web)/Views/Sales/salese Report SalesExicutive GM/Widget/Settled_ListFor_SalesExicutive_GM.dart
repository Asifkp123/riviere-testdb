import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Constants/fontWeights.dart';

Widget Settled_ListFor_SalesExicutive_GM(BuildContext context,){
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return SingleChildScrollView(
    child: Column(
      children: [
        Center(
          child: Container(
            height: height / 8.3,
            width: width / 1.02,
            margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 0.6,
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text_Widget(
                  text: '1,360 AED',
                  fontSize: 26,
                  fontweight: FontWeight.w800,
                  color: Colors.blue.shade900,
                ),
                Text_Widget(
                  text: 'Total Sales Amount',
                  fontSize: 12,
                  fontweight: FontWeight.w500,
                  color: Colors.blue.shade900,
                ),
              ],
            ),
          ),
        ),
        sizedBoxHT10,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ListView.builder(
            itemCount: 5,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(bottom: 14),
                height: 160,
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.34))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 3),
                                  child: Icon(
                                    CupertinoIcons.person,
                                    color: blue3F9D,
                                    size: 13,
                                  ),
                                ),
                                Padding(
                                  padding:
                                  const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                  child: Text_Widget(
                                    text: 'Residence Customer',
                                    fontSize: font11,
                                    color: blue3F9D,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxHT8,
                          Row(
                            children: [
                              Image.asset('assets/icons/person2_Icon.png', scale: 3.5),
                              sizedBoxWT8,
                              Text(
                                'Muhammed Irfan',
                                style: GoogleFonts.poppins(
                                  fontWeight: wt500,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT8,
                          Row(
                            children: [
                              Icon(
                                Icons.phone_outlined,
                                size: 19,
                                color: black0000,
                              ),
                              sizedBoxWT8,
                              Text_Widget(
                                text: '055 748 3347',
                                fontSize: font12,
                              )
                            ],
                          ),
                          sizedBoxHT8,
                          Row(
                            children: [
                              Icon(
                                Icons.corporate_fare_outlined,
                                color: black0000,
                                size: 15,
                              ),
                              sizedBoxWT8,
                              Text_Widget(
                                  text: 'Shadiya Buliding - 101 A',
                                  fontSize: font12),
                            ],
                          ),
                          sizedBoxHT8,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3 ),
                            child: Row(
                              children: [
                                Image.asset("assets/icons/bottleOutlined.png",width: 9,),
                                sizedBoxWT15,
                                Text_Widget(text: '2',
                                  fontSize:font12 ,
                                  fontweight: wt500,),

                                sizedBoxWT15,
                                Image.asset("assets/web/icons/book .png",width: 15,),
                                SizedBox(width: 4,),
                                Text_Widget(text: '5',
                                  fontSize:font12 ,
                                  fontweight: wt500,),

                                sizedBoxWT15,
                                Image.asset("assets/web/icons/bedList.png",width: 15,),
                                SizedBox(width: 4,),
                                Text_Widget(text: '306',
                                  fontSize:font12 ,
                                  fontweight: wt500,),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // SizedBox(width: 300,),
                    Padding(
                      padding: const EdgeInsets.only(top: 45,right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Settled ',
                                  style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: font13
                                  ),
                                ),
                                TextSpan(
                                  text: '   :15 AED',
                                  style: TextStyle(
                                      color: Colors.green,
                                      fontSize: font13
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: 'Credit     :20 AED',
                            fontSize:font12 ,
                            color: Colors.grey,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: 'Balance  :05 AED',
                            fontSize:font12 ,
                            color: Colors.grey,
                          ),
                          sizedBoxHT8,
                          Text_Widget(text: '12-08-2024   12:40 PM',
                            fontSize:font12 ,
                            fontweight: wt500,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ],
    ),
  );

}
