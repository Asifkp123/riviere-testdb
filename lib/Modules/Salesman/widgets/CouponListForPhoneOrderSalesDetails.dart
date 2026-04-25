import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:image/image.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/productDialogSalseMen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/invoiceScreen.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Modules/Salesman/widgets/service_agreement_subscreen.dart';
import 'package:riviere/Widgets/textWidget/TextLine_widget.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/coupenRedeemedContainer_widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

Widget CouponListWidgetPhoneOrderSalseDetailsSalseMen(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return Container(
    margin: const EdgeInsets.symmetric(vertical: 0),
    width: width,
    decoration: BoxDecoration(
      color: Colors.white,
      image: const DecorationImage(
        image: AssetImage("assets/images/bg.png"),
        fit: BoxFit.cover,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: width / 30, vertical: height / 66),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sizedBoxHT10,
                Text_Widget(text:
                "ID - 98754258",
                  fontSize: 14,
                  fontweight: FontWeight.w400,
                  color:black1111,

                ),
                sizedBoxHT5,
                Text_Widget(text:
                "Coupon",
                  fontSize: 36,
                  fontweight: FontWeight.w600,
                  color: black1111,
                  textOverflow: TextOverflow.ellipsis,
                ),

                SizedBox(height: 3),
                Text_Widget(text:
                "60 5gal Bottles",
                  fontSize: 16,
                  fontweight: FontWeight.w600,
                  color: black1111,
                  textOverflow: TextOverflow.ellipsis,


                ),
                SizedBox(height: 4),
                Text_Widget(text:
                "58 Coupons (Save AED 57)",

                  fontSize: 10.5,
                  fontweight: FontWeight.w400,
                  color: Colors.black54,
                  // textOverflow: TextOverflow.ellipsis,
                ),

              ],
            ),
          ),

          // Right Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.only(right: 30),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    color: Color(0xffD64700),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text_Widget(text:
                    "10 Bottles Free",
                      color: Colors.white,
                      fontSize: 12,
                      fontweight: FontWeight.w600,

                    ),
                  ),

                ),
              ),
              const SizedBox(height: 16),
              Text(
                "420 AED",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color:  blue3F9D,
                ),
              ),
              Text(
                "325 AED",
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: blue3F9D,
                  decoration: TextDecoration.lineThrough,

                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
