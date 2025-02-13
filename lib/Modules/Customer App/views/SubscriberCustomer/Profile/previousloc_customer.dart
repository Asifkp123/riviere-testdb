import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Profile/shiftloc_customer.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';

class PreviouslocCustomer extends StatelessWidget {
  const PreviouslocCustomer({super.key});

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
                'Previous Locations',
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
                      ListView.builder(
                          itemCount: 3,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (BuildContext context, int index) {
                            return Container(
                              width: width,
                              padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                  color: Colors.white, // Replace with your desired background color
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.06), // Approximation of #0000000F
                                      blurRadius: 10, // Similar to the CSS blur radius
                                      spreadRadius: 0.2, // Similar to the CSS spread radius
                                      offset: Offset(0, 0), // X and Y offset (0px, 0px)
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(20)
                              ),
                              child:  Column(
                                children: [
                                  Row(crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text_Widget(text: "Emirates",
                                                    fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                ),
                                                Text_Widget(text: ": ",
                                                  fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                Expanded(
                                                  child: Text_Widget(text: "Dubai",
                                                    fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT10,
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text_Widget(text: "Building Name",
                                                    fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                ),
                                                Text_Widget(text: ": ",
                                                  fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                Expanded(
                                                  child: Text_Widget(text: "Demo Building Name",
                                                    fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT10,
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text_Widget(text: "Building Number",
                                                    fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                ),
                                                Text_Widget(text: ": ",
                                                  fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                Expanded(
                                                  child: Text_Widget(text: "101 A",
                                                    fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT10,
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text_Widget(text: "Floor Number",
                                                    fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                ),
                                                Text_Widget(text: ": ",
                                                  fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                Expanded(
                                                  child: Text_Widget(text: "2",
                                                    fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT10,
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text_Widget(text: "Room Number",
                                                    fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                ),
                                                Text_Widget(text: ": ",
                                                  fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                Expanded(
                                                  child: Text_Widget(text: "149",
                                                    fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT10,
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text_Widget(text: "Bottle Carrying\nDuring Left",
                                                    fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                ),
                                                Text_Widget(text: ": ",
                                                  fontSize: 14,fontweight: FontWeight.w400,color: black1111,),
                                                Expanded(
                                                  child: Text_Widget(text: "5",
                                                    fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                                                ),
                                              ],
                                            ),

                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: 25,
                                        width: width/5,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: index==2?orangeBEB500.withOpacity(0.1):green00A82A.withOpacity(0.1),
                                        ),
                                        child: Center(
                                          child: Text_Widget(text: index==2?"Not Settled":"Settled",
                                            fontSize: 10,fontweight: FontWeight.w600,color: index==2?orangeBEB500:green00A82A,),
                                        ),
                                      )

                                    ],
                                  ),
                                  Row(mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text_Widget(text: "06-07-2024  04:37 PM",
                                        fontSize: 12,fontweight: FontWeight.w400,color: grey5454,),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          }),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar:  Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
        child: InkWell(
          onTap: (){
            callNext(ShiftlocCustomer(), context);
          },
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 15),
            width: width,
            decoration: BoxDecoration(
                color: blue2C3F, // Background color of the container
                borderRadius: BorderRadius.circular(50)
            ),
            child: Row(mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text_Widget(text: "Shift locations",
                  fontSize: 14,fontweight: FontWeight.w600,color: whiteFFFF,),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
