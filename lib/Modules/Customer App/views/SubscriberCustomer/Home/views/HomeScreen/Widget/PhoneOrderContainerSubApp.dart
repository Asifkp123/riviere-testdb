import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/Home/views/HomeScreen/Widget/PhoneOrderDialogSubApp.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';

import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget PhoneOrderContainerSubApp() {
  return LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final imageSize =
          width * 0.25; // Responsive image size - 25% of container width

      return Stack(
        clipBehavior: Clip.none,
        children: [
          // Main Container
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(width * 0.03), // Responsive padding
            margin: EdgeInsets.only(
                top:
                    imageSize * 0.4), // Responsive top margin for image overlap
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(
                  width * 0.02), // Responsive border radius
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/maskLoginPage.png")),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 12,
                ),
                Text(
                  'Dont Waste \nYour Time.',
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: wt900,
                    color: blue3F9D,
                  ),
                ),
                SizedBox(height: width * 0.003),
                Text(
                  "It will be delivered right your Door",
                  style: GoogleFonts.poppins(
                      fontSize: 11, color: Colors.black, fontWeight: wt400),
                ),
                SizedBox(height: width * 0.04),
                Wrap(
                  spacing: width * 0.03,
                  runSpacing: width * 0.02,
                  children: [
                    Consumer2<CustomerProvider,SalesManProvider>(builder: (context, custPro,salesPro, _) {
                      return ElevatedButton(
                        onPressed: () async {
                          SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                          String? custId = prefs.getString("customerId");
                          salesPro.clearPhoneOrderControllers();
                          custPro
                              .getCustomerDetails(custId!)
                              .then((customerDetailsModel) async {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return OrderNowDialogSubApp(customerData: customerDetailsModel!,);
                              },
                            );
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue3F9D,
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.05,
                            vertical: width * 0.02,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(width * 0.05),
                          ),
                        ),
                        child: Text(
                          'Order Now',
                          style: TextStyle(
                            fontSize: width * 0.030,
                            color: Colors.white,
                          ),
                        ),
                      );
                    }),
                    Consumer<CustomerProvider>(
                      builder: (context,custPro,_) {
                        return ElevatedButton(
                          onPressed: () {
                            custPro.makeSupportPhoneCall('80050005');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF0288D1),
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.06,
                              vertical: width * 0.02,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(width * 0.05),
                            ),
                          ),
                          child: Text(
                            'Call Now',
                            style: GoogleFonts.poppins(
                                fontSize: width * 0.030,
                                fontWeight: wt500,
                                color: Colors.white),
                          ),
                        );
                      }
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Overlapping Image - Now outside the container
          Positioned(
            right: width * 0.002,
            top: -(imageSize * -0.07),
            child: Image.asset(
              'assets/PhoneorderMan.png',
              scale: 3.99,
            ),
          ),
          // Positioned(
          //   right: width * 0.002,
          //   top: -(imageSize * 0.02),
          //   child: Image.asset(
          //     'assets/MaskForCustomerapp.png',
          //     scale: 3.98,
          //   ),
          // ),
        ],
      );
    },
  );
}
