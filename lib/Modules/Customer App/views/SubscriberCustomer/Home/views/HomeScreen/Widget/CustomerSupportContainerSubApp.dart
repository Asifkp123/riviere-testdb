import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../chatWithUSub.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

Widget CustomerSupportContainerSubApp() {
  return LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final imageSize = width * 0.35; // Responsive image size - 35% of container width

      return Stack(
        clipBehavior: Clip.none,
        children: [
          // Main Container
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: width * 0.1), // push down to let image stick out
            padding: EdgeInsets.all(width * 0.04),
            decoration: BoxDecoration(
              color: Color(0xFFF2F2F2),
              borderRadius: BorderRadius.circular(width * 0.05),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  right: -width * 0.0,
                  top: width * 0.0,
                  child: Icon(Icons.headset_mic, size: 45, color: Colors.black.withOpacity(0.03)),
                ),
                Column(
                  children: [
                    // Top Row: Empty space for lady + Texts
                    Row(
                      children: [
                        SizedBox(width: width * 0.35), // Space for lady portrait
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Helpline & Support',
                                style: GoogleFonts.poppins(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xff4B4B4B)
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Customer support team is\nhere to help.",
                                style: GoogleFonts.poppins(
                                  fontSize: width * 0.035,
                                  color: Color(0xff23024E),
                                  fontWeight: FontWeight.w500
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 70), // Spacer left behind to maintain the container structure height
                  ],
                ),
              ],
            ),
          ),
          // Lady image sticking out
          Positioned(
            left: width * 0.0,
            bottom: width * 0.17,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(width * 0.05),
                bottomLeft: Radius.circular(width * 0.05),
              ),
              child: Image.asset(
                'assets/CustomerApp/helpLineSupportimage.png',
                width: width * 0.38,
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) => SizedBox(width: width * 0.38),
              ),
            ),
          ),
          // Buttons Row positioned globally inside Stack to overlap image
          Positioned(
            bottom: width * 0.04,
            left: width * 0.04,
            right: width * 0.04,
            child: Consumer<CustomerProvider>(
              builder: (context,custPro,_) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        // Make sure to add the country code for WhatsApp mapping
                        onPressed: () {
                          custPro.openWhatsApp('9048001001');
                        },
                        icon: Icon(FontAwesomeIcons.whatsapp, color: Colors.white, size: width * 0.06),
                        label: Text(
                          'WhatsApp',
                          style: GoogleFonts.poppins(
                            fontSize:16,
                            color: Colors.white,
                            fontWeight: FontWeight.w500
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF00B819),
                          padding: EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          elevation: 0,
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.03),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          custPro.makeSupportPhoneCall('9048001001');
                        },
                        icon: Icon(Icons.call_outlined, color: Colors.white, size: width * 0.05),
                        label: Text(
                          'Call',
                          style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF003BAE),
                          padding: EdgeInsets.symmetric(vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                );
              }
            ),
          ),
        ],
      );
    },
  );
}

// Widget CustomerSupportContainerSubApp (){
//   return LayoutBuilder(
//     builder: (context, constraints) {
//       final width = constraints.maxWidth;
//       final imageSize = width * 0.25; // Responsive image size - 25% of container width
//
//       return Stack(
//         clipBehavior: Clip.none,
//         children: [
//           // Main Container
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(width * 0.03), // Responsive padding
//             margin: EdgeInsets.only(top: imageSize * 0.4), // Responsive top margin for image overlap
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(width * 0.02), // Responsive border radius
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   blurRadius: 10,
//                   offset: Offset(0, 4),
//                 ),
//               ],
//               image: DecorationImage(
//                   fit: BoxFit.cover,
//                   image: AssetImage("assets/maskLoginPage.png")
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   width: width / 1.11,
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: Container(
//                           margin:  EdgeInsets.only(right: 10),
//                           height: 1,
//                           color: Color(0xffEDEDED).withOpacity(1),
//                         ),
//                       ),
//                       Text_Widget(
//                         text: 'Helpline',
//                         fontSize: font14,
//                         fontweight: wt500,
//                         color: black5454,
//                       ),
//                       Expanded(
//                         child: Container(
//                           margin:  EdgeInsets.only(left: 10),
//                           height: 1,
//                           color: Color(0xffEDEDED).withOpacity(1),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 12,),
//                 Row(
//                   children: [
//                     Icon(Icons.headphones, size: width * 0.05), // Responsive icon size
//                     SizedBox(width: width * 0.02),
//                     Text(
//                       'Customer Support',
//                       style: TextStyle(
//                         fontSize: width * 0.04,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: width * 0.03),
//                 Text(
//                   "If you can't find the information you're looking for,"
//                       "\nour customer support team is here to help.",
//                   style: GoogleFonts.poppins(
//                       fontSize: width * 0.029,
//                       color: Colors.black,
//                       fontWeight: wt400
//                   ),
//                 ),
//                 SizedBox(height: width * 0.04),
//                 Wrap(
//                   spacing: width * 0.03,
//                   runSpacing: width * 0.02,
//                   children: [
//                     ElevatedButton(
//                       onPressed: () {
//                         callNext(chatWithUSub(), context);
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: blue3F9D,
//                         padding: EdgeInsets.symmetric(
//                           horizontal: width * 0.05,
//                           vertical: width * 0.02,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(width * 0.05),
//                         ),
//                       ),
//                       child: Text(
//                         'Chat With Us',
//                         style: TextStyle(
//                           fontSize: width * 0.030,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                     Consumer<CustomerProvider>(
//                         builder: (context,custPro,_) {
//                         return ElevatedButton(
//                           onPressed: () {
//                             custPro.makeSupportPhoneCall('9048001001');
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Color(0xFF0288D1),
//                             padding: EdgeInsets.symmetric(
//                               horizontal: width * 0.06,
//                               vertical: width * 0.02,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(width * 0.05),
//                             ),
//                           ),
//                           child: Text(
//                             'Call Now',
//                             style: GoogleFonts.poppins(
//                                 fontSize: width * 0.030,
//                                 fontWeight: wt500,
//                                 color: Colors.white
//                             ),
//                           ),
//                         );
//                       }
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           // Overlapping Image - Now outside the container
//           Positioned(
//             right: width * 0.002,
//             top: -(imageSize * 0.02),
//             child: ClipRRect(
//               borderRadius: BorderRadius.circular(15),
//               child: Image.asset(
//                 'assets/CustomerSupport.png',
//                 scale: 3.98,
//               ),
//             ),
//           ),
//           // Positioned(
//           //   right: width * 0.002,
//           //   top: -(imageSize * 0.02),
//           //   child: Image.asset(
//           //     'assets/MaskForCustomerapp.png',
//           //     scale: 3.98,
//           //   ),
//           // ),
//         ],
//       );
//     },
//   );
// }
