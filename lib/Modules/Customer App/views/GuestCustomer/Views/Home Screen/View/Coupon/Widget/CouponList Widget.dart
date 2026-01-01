// location_selection_widget.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../../../../../../Constants/myColors.dart';
import '../../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../../Login Screen/registrationScreen.dart';
import '../../../../../../SubscriberCustomer/PaymentPage/PaymentPageSubApp.dart';
import '../../../../Payment/PaymentPageGuestApp.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';



List<String> couponName = ["Coupon", "Coupon"];
List<String> secondText = ["28 5gal Bottles + Cooler", "28 5gal Bottles + Cooler"];
List<String> trdText = ["28 Coupons + Cool Dispenser", "28 Coupons + Cool Dispenser"];
List<String> buynow = ["Buy Now", "Buy Now", "Buy Now", "Buy Now"];
List<String> bottlefree = ["10 Bottles Free", "10 Bottles Free"];
List<String> price = ["420 AED", "420 AED"];
List<String> offerPrice = ["425 AED", "425 AED"];
List<String> backGroundImage = ["assets/CouponBackGroundImageCu.png", "assets/CouponBackGroundImageCu.png"];

Widget CouponListWidget(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return ListView.builder(
    itemCount: couponName.length,
    shrinkWrap: true,
    physics: const ScrollPhysics(),
    itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12,),
        child: Container(
          margin: EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              image: AssetImage(backGroundImage[index]),
              fit: BoxFit.fill,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width / 30),
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Column
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: height / 44.55),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          couponName[index],
                          style: GoogleFonts.balooChettan2(
                            fontSize: width/11.45,
                            fontWeight: wt800,
                            color: Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(width: 90,),
                        Text(
                          secondText[index],
                          style: GoogleFonts.poppins(
                            fontSize: width/26.45,
                            fontWeight: wt800,
                            color: Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          trdText[index],
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: wt400,
                            color: Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Consumer<CustomerProvider>(
                                builder: (context,custPro,_) {
                                return ElevatedButton(
                                  onPressed: () async {
                                    SharedPreferences prefs = await SharedPreferences.getInstance();
                                    String? custId =  prefs.getString("customerId");
                                    if (custId == null || custId.isEmpty) {
                                      custPro.getAllRegions();
                                      callNext(RegistrationscreenForCA(), context);
                                    }
                                    else{
                                      // callNext(PaymentPageSubApp(), context);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: blue3F9D,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 37, vertical: 3),
                                  ),
                                  child: Text(
                                    buynow[index],
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                );
                              }
                            ),
                            // SizedBox(width: 90,),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 34,top: 40),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xffD64700),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          bottlefree[index],
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: font12,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Transform.translate(
                        offset: Offset(23, 30),
                        child: Column(
                          children: [
                            Text(
                              offerPrice[index],
                              style: GoogleFonts.poppins(
                                fontSize: width / 22.56,
                                fontWeight: wt800,
                                color: blue3F9D,
                              ),
                            ),
                            Text(
                              price[index],
                              style: GoogleFonts.poppins(
                                fontSize: 15,
                                fontWeight: wt400,
                                color: blue3F9D,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Right Column
              ],
            ),
          ),
        ),
      );
    },
  );
}
