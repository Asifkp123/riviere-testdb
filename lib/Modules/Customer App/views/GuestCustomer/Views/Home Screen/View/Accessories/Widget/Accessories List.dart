// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:riviere/Constants/SizedBox.dart';
//
// import '../../../../../../../Constants/fontWeights.dart';
// import '../../../../../../../Constants/myColors.dart';
//
// List<String> AccessoriesName = [
//   "Mini Water Dispenser",
//   "Riviere Manual Pump",
//   "Hot & Cool Dispenser",
//   "Riviere Tissue",
// ];
//
// List<String> Accessoriesimage1 = [
//   "assets/miniwaterdispenser.png",
//   "assets/RiviereManualPump.png",
//   "assets/hot_and_cool_dispenser[1].png",
//   "assets/RiviereTissue.png",
// ];
//
// List<String> AccessoriesPrice = [
//   "30 AED",
//   "15 AED",
//   "350 AED",
//   "359 AED",
// ];
//
// List<String> AccessoriesMrp = [
//   "35 AED",
//   "20 AED",
//   "380 AED",
//   "11 AED",
// ];
//
// List<String> AccessoriesOffer = [
//   "16% off",
//   "20% off",
//   "25% off",
//   "16% off",
// ];
//
// Widget AccessoriesListWidget(BuildContext context) {
//   double width = MediaQuery.of(context).size.width;
//   double height = MediaQuery.of(context).size.height;
//
//   return Container(
//     child: GridView.builder(
//       shrinkWrap: true,
//       physics: NeverScrollableScrollPhysics(),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         mainAxisExtent: 300,
//         crossAxisSpacing: 8,
//         mainAxisSpacing: 8,
//       ),
//       itemCount: AccessoriesName.length,
//       itemBuilder: (context, index) {
//         return Container(
//           margin: EdgeInsets.symmetric(vertical: 8, horizontal: 3),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.withOpacity(0.1),
//                 spreadRadius: 1,
//                 blurRadius: 4,
//                 offset: Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Image at the top
//               Container(
//                 height: height / 5.56,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   image: DecorationImage(
//                     image: AssetImage(Accessoriesimage1[index]),
//                     fit: BoxFit.contain,
//                   ),
//                   borderRadius: BorderRadius.only(
//                     topLeft: Radius.circular(12),
//                     topRight: Radius.circular(12),
//                   ),
//                 ),
//                 child: Align(
//                   alignment: Alignment.topRight,
//                   child: Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: GestureDetector(
//                       onTap: () {
//                         // Add your action here
//                       },
//                       child: CircleAvatar(
//                         radius: width / 19.45,
//                         backgroundColor: Colors.white,
//                         child: Icon(
//                           Icons.shopping_cart_outlined,
//                           color: Colors.black,
//                           size: width / 18.45,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       AccessoriesName[index],
//                       style: GoogleFonts.poppins(
//                         fontSize: width / 25.45,
//                         fontWeight: FontWeight.w400,
//                       ),
//                     ),
//                     // Price, MRP, and Offer
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           AccessoriesPrice[index],
//                           style: GoogleFonts.inter(
//                             fontSize: width / 23.56,
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                         ),
//                         Text(
//                           AccessoriesMrp[index],
//                           style: GoogleFonts.inter(
//                             fontSize: width / 34.34,
//                             fontWeight: wt400,
//                             color: Colors.grey,
//                             decoration: TextDecoration.lineThrough,
//                           ),
//                         ),
//                         Text(
//                           AccessoriesOffer[index],
//                           style: GoogleFonts.poppins(
//                             fontSize: width / 30.45,
//                             fontWeight: wt600,
//                             color: Colors.green,
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 8),
//                     // "Buy Now" Button
//                     Center(
//                       child: SizedBox(
//                         width: double.infinity,
//                         child: OutlinedButton(
//                           onPressed: () {
//
//                           },
//                           style: OutlinedButton.styleFrom(
//                             backgroundColor: Colors.white,
//                             side: BorderSide(color: Colors.grey.withOpacity(0.20)),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(28),
//                             ),
//                           ),
//                           child: Text(
//                             "Buy Now",
//                             style: GoogleFonts.poppins(
//                               fontSize: width / 30.45,
//                               fontWeight: wt600,
//                               color: blue3F9D,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../../Constants/myColors.dart';
import '../Payment/PaymentPage.dart';

List<String> AccessoriesName = [
  "Mini Water Dispenser",
  "Riviere Manual Pump",
  "Hot & Cool Dispenser",
  "Riviere Tissue",
];

List<String> Accessoriesimage1 = [
  "assets/miniwaterdispenser.png",
  "assets/RiviereManualPump.png",
  "assets/hot_and_cool_dispenser[1].png",
  "assets/RiviereTissue.png",
];

List<String> AccessoriesPrice = [
  "30 AED",
  "15 AED",
  "350 AED",
  "359 AED",
];
List<String> AccessoriesOffer = [
  "16% off",
  "20% off",
  "25% off",
  "16% off",
];
List<String> AccessoriesMrp = [
  "35 AED",
  "20 AED",
  "380 AED",
  "11 AED",
];
List<bool> isItemAdded = [false, false, false, false]; // Track clicked status.

Widget AccessoriesListWidget(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;
  return GridView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisExtent: 300,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
    ),
    itemCount: AccessoriesName.length,
    itemBuilder: (context, index) {
      return StatefulBuilder(builder: (context, setState) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 3),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image at the top
              Container(
                height: height / 5.56,
                decoration: BoxDecoration(
                  color: Colors.white,
                  image: DecorationImage(
                    image: AssetImage(Accessoriesimage1[index]),
                    fit: BoxFit.contain,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: GestureDetector(
                      onTap: () async {
                        // Show GIF Animation
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) {
                            return Center(
                              child: Image.asset("assets/gif/cartLoading.gif"),
                            );
                          },
                        );
                        // Wait for 2 seconds
                        await Future.delayed(Duration(seconds: 3));

                        // Close Dialog
                        Navigator.of(context).pop();

                        // Change the Icon
                        setState(() {
                          isItemAdded[index] = true;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.10),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: width / 19.45,
                          backgroundColor: Colors.transparent,
                          child: isItemAdded[index]
                              ? Image.asset(
                            "assets/cartImageGreen.png",
                            fit: BoxFit.contain,
                            height: width / 16,
                          )
                              : Icon(
                            Icons.shopping_cart_outlined,
                            color: Colors.black,
                            size: width / 18.45,
                          ),
                        ),
                      ),

                    ),
                  ),
                ),
              ),
              Padding(
                padding:  EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AccessoriesName[index],
                      style: GoogleFonts.poppins(
                        fontSize: width / 25.45,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    sizedBoxHT5,
                    // Price, MRP, and Offer
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AccessoriesPrice[index],
                          style: GoogleFonts.inter(
                            fontSize: width / 23.56,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          AccessoriesMrp[index],
                          style: GoogleFonts.inter(
                            fontSize: width / 34.34,
                            fontWeight: wt400,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        Text(
                          AccessoriesOffer[index],
                          style: GoogleFonts.poppins(
                            fontSize: width / 30.45,
                            fontWeight: wt600,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    // "Buy Now" Button
                    Center(
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            callNext(Paymentpage(), context);

                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            side: BorderSide(color: Colors.grey.withOpacity(0.20)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                          ),
                          child: Text(
                            "Buy Now",
                            style: GoogleFonts.poppins(
                              fontSize: width / 30.45,
                              fontWeight: wt600,
                              color: blue3F9D,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      });
    },
  );
}
