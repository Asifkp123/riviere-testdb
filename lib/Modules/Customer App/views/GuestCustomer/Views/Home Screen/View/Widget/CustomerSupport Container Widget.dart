import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/Home%20Screen/ChatWithUs.dart';

import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Constants/my_functions.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../GuestModule/chatWithUs.dart';
import 'package:provider/provider.dart';


Widget CustomerSupportContainer (){
  return LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final imageSize = width * 0.25;

      return Stack(
        clipBehavior: Clip.none,
        children: [
          // Main Container
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(width * 0.03), // Responsive padding
            margin: EdgeInsets.only(top: imageSize * 0.4), // Responsive top margin for image overlap
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(width * 0.02), // Responsive border radius
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/maskLoginPage.png")
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: width / 1.11,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin:  EdgeInsets.only(right: 10),
                          height: 1,
                          color: Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                      Text_Widget(
                        text: 'Helpline',
                        fontSize: font14,
                        fontweight: wt500,
                        color: black5454,
                      ),
                      Expanded(
                        child: Container(
                          margin:  EdgeInsets.only(left: 10),
                          height: 1,
                          color: Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12,),
                Row(
                  children: [
                    Icon(Icons.headphones, size: width * 0.05), // Responsive icon size
                    SizedBox(width: width * 0.02),
                    Text(
                      'Customer Support',
                      style: TextStyle(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: width * 0.03),
                Text(
                  "If you can't find the information you're looking for,"
                      "\nour customer support team is here to help.",
                  style: GoogleFonts.poppins(
                    fontSize: width * 0.028,
                    color: Colors.black,
                    fontWeight: wt400
                  ),
                ),
                SizedBox(height: width * 0.04),
                Wrap(
                  spacing: width * 0.03,
                  runSpacing: width * 0.02,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        callNext(chatWithUs(), context);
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
                        'Chat With Us',
                        style: TextStyle(
                            fontSize: width * 0.030,
                            color: Colors.white,
                        ),
                      ),
                    ),
                    Consumer<CustomerProvider>(
                      builder: (context,custPro,_) {
                        return ElevatedButton(
                          onPressed: () {
                            custPro.makeSupportPhoneCall('9048001001');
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
                              color: Colors.white
                            ),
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
            top: -(imageSize * 0.02),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                'assets/CustomerSupport.png',
                height: MediaQuery.of(context).size.height * 0.25,
                width: MediaQuery.of(context).size.width * 0.5,
              ),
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
