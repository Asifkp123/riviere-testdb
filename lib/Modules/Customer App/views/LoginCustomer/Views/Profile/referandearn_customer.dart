import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Customer Controller/CustomerApp Controller.dart';

class ReferandearnCustomer extends StatelessWidget {
  const ReferandearnCustomer({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,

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
                'Coupons',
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
                  padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                  child: Column(
                    children: [
                      Container(
                        width: width,
                        height: 270,
                        decoration: BoxDecoration(
                          // image: DecorationImage(image: AssetImage("assets/gif/refer.gif"),fit: BoxFit.fill)
                          image: DecorationImage(image: AssetImage("assets/gif/refer-ezgif.com-gif-to-webp-converter.webp"),fit: BoxFit.fill)
                        ),
                      ),
                      Text_Widget(text: "Love our service? Share the joy! Refer your friends to Riviere and get Five "
                          "Gallon bottle every time they make their first purchase"
                          ". It’s simple:", fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                      sizedBoxHT15,
                      Text_Widget(text: "1.  Invite your friends using your unique referral link.",
                        fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                      sizedBoxHT10,
                      Text_Widget(text: "2.  Invite your friends Sharing your unique referral code.",
                        fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                      sizedBoxHT15,
                      InkWell(
                        onTap: (){
                          alertRefer(context);
                        },
                        child: Container(
                          width: width/1.2,
                          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                          decoration: BoxDecoration(
                            color: greyF4F4,
                            borderRadius: BorderRadius.circular(50)
                          ),
                          child:  Row(
                            children: [

                              Text_Widget(text: "128RIV0089",
                                fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                              Spacer(),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12,vertical: 8),
                                decoration: BoxDecoration(
                                    color: blue2C3F.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(50)
                                ),
                                child:  Row(
                                  children: [
                                    Icon(Icons.content_copy,color: blue2C3F,size: 15,),
                                    sizedBoxWT8,
                                    Text_Widget(text: "Copy",
                                      fontSize: 14,fontweight: FontWeight.w400,color: blue2C3F,),
                                  ],
                                ),
                              ),
                              sizedBoxWT10,
                              Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                    color: blue2C3F,
                                  shape: BoxShape.circle
                                ),
                                child:  Row(mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.share,color: Colors.white,size: 18,),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxHT25,
                      Container(
                        width: width,
                        padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                        decoration: BoxDecoration(
                            color: Colors.white, // Background color of the container
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x0F000000), // Equivalent to #0000000F
                                blurRadius: 10.0, // Similar to the blur radius in CSS
                                spreadRadius: 0.2, // Similar to the spread radius in CSS
                                offset: Offset(0, 0), // Horizontal and vertical offset
                              ),
                            ],
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(20),
                              topLeft: Radius.circular(20),
                            )
                        ),
                        child:  Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Container(
                                height: 7,
                                width: 79,
                                decoration: BoxDecoration(
                                    color: greyEBEB,
                                    borderRadius: BorderRadius.circular(40)
                                ),
                              ),
                            ),
                            sizedBoxHT15,
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(text: "My Referrals",
                                  fontSize: 14,fontweight: FontWeight.w600,color: black1111,),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "Total ",
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: black1111,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "4",
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: black1111,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),


                              ],
                            ),
                            sizedBoxHT15,
                            Text_Widget(text: "Muhammed Haneen VP",
                              fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                            Text_Widget(text: "05:34 PM  09-12-2024",
                              fontSize: 12,fontweight: FontWeight.w400,color: grey5454,),
                            sizedBoxHT15,
                            Text_Widget(text: "Shafeeq Azlam",
                              fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                            Text_Widget(text: "05:34 PM  09-12-2024",
                              fontSize: 12,fontweight: FontWeight.w400,color: grey5454,),




                          ],
                        ),
                      ),



                    ],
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


void alertRefer(
    BuildContext context,
    ) {

  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 15,vertical: 0),
      contentPadding: EdgeInsets.symmetric(horizontal: 15,),
      backgroundColor: whiteFFFF,
      content: Container(
        width: width,
        child: Column(crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
           // Image.asset("assets/gif/gift.gif",scale: 4,),
           Image.asset("assets/gif/gift-ezgif.com-gif-to-webp-converter.webp",scale: 4,),
            Text_Widget(
              text: "Congratulations",
              fontSize: 15,
              fontweight: FontWeight.w500,
              color: black1111,
            ),
            sizedBoxHT10,
            SizedBox(
              width: width/0.5,
              child: Text_Widget(
                text: "A registration was completed using your referral code. You have earned 1 Five gallon bottle for the referral.",
                fontSize: 11,
                fontweight: FontWeight.w400,
                color: black1111,
              ),
            ),
            sizedBoxHT10,
          ],
        ),
      ),
      actions: [
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {
                  back(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                      color: Colors.white, // Background color of the container
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                              0x1A000000), // Equivalent to #0000000F
                          offset:
                          Offset(0, 0), // No horizontal or vertical offset
                          blurRadius: 10, // Creates a 10px blur
                          spreadRadius:
                          0.2, // Spreads the shadow outward by 0.2px
                        ),
                      ], // Background color of the container
                      borderRadius: BorderRadius.circular(50)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "Cancel",
                        fontSize: 12,
                        fontweight: FontWeight.w600,
                        color: blue2C3F,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxWT5,
            Expanded(
              child: TextButton(
                onPressed: () {
                  back(context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                      color: blue2C3F, borderRadius: BorderRadius.circular(50)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: "See Earnings",
                        fontSize: 12,
                        fontweight: FontWeight.w600,
                        color: whiteFFFF,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}