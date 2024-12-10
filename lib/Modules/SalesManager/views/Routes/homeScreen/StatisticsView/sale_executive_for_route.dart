import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import '../../../../../Salesman/views/customerScreen/widgets/salesmanEnqiriesList.dart';
import '../../../../../Salesman/views/customerScreen/widgets/salesmanSalesList.dart';
import '../../../../controllers/Route_Controllers.dart';
import '../../../salesExecutiveScreen/resigned_screen_for_executive.dart';
import '../../../salesExecutiveScreen/widgets/customtabbar_for_salesenquiries.dart';

// class  SaleExecutiveForRoute extends StatefulWidget {
//   const SaleExecutiveForRoute  ({super.key});
//
//   @override
//   State<SaleExecutiveForRoute> createState() => _SaleExecutiveScreenInfoState();
// }
// class _SaleExecutiveScreenInfoState extends State<SaleExecutiveForRoute> {
//   String selectedCategory = "Customers";
//
//   void onCategorySelected(String category) {
//     setState(() {
//       selectedCategory = category;
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     var height =MediaQuery.of(context).size.height;
//     var width =MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: Appbar_Widget(title: "Sale Executive", fontSize: 16,fontWeight: wt600,),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(bottom: 12),
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: whiteFFFF,
//                     borderRadius: BorderRadius.circular(14),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 15),
//                     child: Column(
//                       children: [
//                         Row(
//                           children: [
//                             Container(
//                               height: 70,
//                               width: width/4.9,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(17),
//                                 image: DecorationImage(image: AssetImage("assets/images/personimg.png",),fit: BoxFit.cover),
//                               ),
//                             ),
//                             sizedBoxWT5,
//                             Column(crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Text_Widget(text: "Ahsan Abdullah", fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
//                                     SizedBox(width: width/3.6,),
//                                     Row(
//                                       children: [
//                                         Image.asset("assets/images/edits.png",scale: 4,),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                                 RichText(
//                                   text: TextSpan(
//                                     children: [
//                                       TextSpan(
//                                         text: "EMP ID ",
//                                         style: GoogleFonts.poppins(
//                                           fontSize: 10,
//                                           color: grey5454,
//                                           fontWeight: FontWeight.w400,
//                                         ),
//                                       ),
//                                       TextSpan(
//                                         text: "1030",
//                                         style: GoogleFonts.poppins(
//                                           fontSize: 12,
//                                           color: blue008E,
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 sizedBoxWT3,
//                                 Text_Widget(text: "055 7483347", fontSize: 10,fontweight: FontWeight.w400,color: grey5454,),
//                                 sizedBoxWT3,
//                                 Text_Widget(text: "EID 784 9876 12345671", fontSize: 10,fontweight: FontWeight.w400,color: grey5454,),
//                               ],
//                             ),
//                           ],
//                         ),
//                         sizedBoxHT10,
//                         Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Container(
//                               padding: EdgeInsets.symmetric(horizontal: 15,vertical: 6),
//                               decoration: const BoxDecoration(
//                                 borderRadius: BorderRadius.only(
//                                   topRight: Radius.circular(26),
//                                   bottomRight: Radius.circular(26),
//                                 ),
//                                 color: blueDBF3,
//                               ),
//                               child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text_Widget(text: "In charge Route", fontSize: 10,fontweight: FontWeight.w400,color: blue2C3F),
//                                   sizedBoxWT5,
//                                   Container(
//                                     padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
//                                     decoration: BoxDecoration(
//                                         color: whiteFFFF,
//                                         borderRadius: BorderRadius.circular(18)
//                                     ),
//                                     child: const Center(child: Text_Widget(text: "110", fontSize: 12,fontweight: FontWeight.w400,color: Colors.black,),
//                                     ),
//                                   ),
//                                   sizedBoxWT5,
//                                   Container(
//                                     padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
//                                     decoration: BoxDecoration(
//                                         color: whiteFFFF,
//                                         borderRadius: BorderRadius.circular(18)
//                                     ),
//                                     child: Center(child: Text_Widget(text: "102", fontSize: 12,fontweight: FontWeight.w400,color: Colors.black,),
//                                     ),
//                                   ),
//                                   sizedBoxWT5,
//                                   Container(
//                                     padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
//                                     decoration: BoxDecoration(
//                                         color: whiteFFFF,
//                                         borderRadius: BorderRadius.circular(18)
//                                     ),
//                                     child: Center(child: Text_Widget(text: "115", fontSize: 12,fontweight: FontWeight.w400,color: Colors.black,),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Row(
//                               children: [
//                                 Image.asset(
//                                   'assets/mapButton.png',
//                                   scale: 4,
//                                 ),
//                                 sizedBoxWT5,
//                                 Image.asset(
//                                   'assets/whatsAppButton.png',
//                                   scale: 4,
//                                 ),
//                                 sizedBoxWT5,
//                                 Image.asset(
//                                   'assets/callButton.png',
//                                   scale: 4,
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               sizedBoxHT10,
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: whiteFFFF,
//                   borderRadius: BorderRadius.circular(12),
//                   boxShadow: [
//                     BoxShadow(
//                       color: grey.withOpacity(0.1),
//                       spreadRadius: 0,
//                       blurRadius: 2,
//                       offset: const Offset(0, 0),
//                     ),
//                   ],
//                 ),
//                 child: HorizontalCalendar(),
//               ),
//               sizedBoxHT10,
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 10, vertical: 18),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   color: whiteFFFF,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _buildColumn("Customers", "assets/images/user-group.png", width / 7.5, context,
//                           () => Navigator.push(context, MaterialPageRoute(builder: (_) =>ResignedExecutive (context))),),
//                     _buildColumn("Report", "assets/images/lab_profile.png", width / 7.5, context,
//                           () => Navigator.push(context, MaterialPageRoute(builder: (_) =>ResignedExecutive (context))),),
//                     _buildColumn("Stock\nTransfer", "assets/images/forward.png", width / 7.5, context,
//                           () => Navigator.push(context, MaterialPageRoute(builder: (_) =>ResignedExecutive (context))),),
//                     _buildColumn("Vehicle Status", "assets/images/bar_chart_4_bars.png", width / 7.5, context,
//                           () => Navigator.push(context, MaterialPageRoute(builder: (_) =>ResignedExecutive (context))),),
//                   ],
//                 ),
//               ),
//               sizedBoxHT12,
//               CustomtabbarForSalesenquiries(onCategorySelected: onCategorySelected,
//                 EnqiriesCount: 2,
//                 Follow_UpCount: 4,
//                 SalesCount: 5,),
//               sizedBoxHT12,
//               getContentForSelectedCategory(selectedCategory),
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildColumn(
//       String text,
//       String imagePath,
//       double width,
//       BuildContext context,
//       VoidCallback onTap,
//       ) {
//     return Column(
//       children: [
//         InkWell(
//           onTap: onTap,
//           child: Container(
//             height: 50,
//             width: width,
//             padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(12),
//               color: blue008E,
//             ),
//             child: Center(
//               child: Image.asset(imagePath, scale: 3),
//             ),
//           ),
//         ),
//         SizedBox(height: 5),
//         Text(
//           text,
//           textAlign: TextAlign.center,
//           style: TextStyle(
//             fontSize: 11,
//             fontWeight: FontWeight.w400,
//             color: black1111,
//           ),
//         ),
//       ],
//     );
//   }
//   Widget getContentForSelectedCategory(String category) {
//     switch (category) {
//       case "Enquiries":
//         return Salesmancustomerslist(); // Replace with your actual widget for Pending orders
//       case "Sales":
//         return Salesmanenqirieslist(); // Replace with your actual widget for Completed orders
//       case "Follow-Up":
//         return Salesmansaleslist(); // Replace with your actual widget for Cancelled orders
//       default:
//         return Salesmancustomerslist(); // Fallback content
//     }
//   }
//
// }

class SaleExecutiveForRoute extends StatelessWidget {
  const SaleExecutiveForRoute({super.key});

  @override
  Widget build(BuildContext context) {

    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: "Sale Executive",
        fontSize: 16,
        fontWeight: wt600,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 70,
                              width: width/4.9,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(17),
                                image: const DecorationImage(
                                    image: AssetImage("assets/images/personimg.png"),
                                    fit: BoxFit.cover
                                ),
                              ),
                            ),
                            sizedBoxWT5,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Text_Widget(
                                      text: "Ahsan Abdullah",
                                      fontSize: 14,
                                      fontweight: FontWeight.w500,
                                      color: black1111,
                                    ),
                                    SizedBox(width: width/3.6),
                                    Row(
                                      children: [
                                        Image.asset("assets/images/edits.png", scale: 4),
                                      ],
                                    ),
                                  ],
                                ),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "EMP ID ",
                                        style: GoogleFonts.poppins(
                                          fontSize: 10,
                                          color: grey5454,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "1030",
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: blue008E,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxWT3,
                                const Text_Widget(
                                  text: "055 7483347",
                                  fontSize: 10,
                                  fontweight: FontWeight.w400,
                                  color: grey5454,
                                ),
                                sizedBoxWT3,
                                const Text_Widget(
                                  text: "EID 784 9876 12345671",
                                  fontSize: 10,
                                  fontweight: FontWeight.w400,
                                  color: grey5454,
                                ),
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [

                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(26),
                                  bottomRight: Radius.circular(26),
                                ),
                                color: blueDBF3,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text_Widget(
                                    text: "In charge Route",
                                    fontSize: 10,
                                    fontweight: FontWeight.w400,
                                    color: blue2C3F,
                                  ),
                                  sizedBoxWT5,
                                  // Route number containers
                                  ...List.generate(3, (index) =>
                                      _buildRouteNumberContainer(['110', '102', '115'][index])
                                  ),
                                ],
                              ),
                            ),

                            Row(
                              children: [
                                _buildContactButton('assets/mapButton.png'),
                                sizedBoxWT5,
                                _buildContactButton('assets/whatsAppButton.png'),
                                sizedBoxWT5,
                                _buildContactButton('assets/callButton.png'),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxHT10,

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.1),
                      spreadRadius: 0,
                      blurRadius: 2,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
                child: const HorizontalCalendar(),
              ),
              sizedBoxHT10,
              // Action Buttons
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildColumn("Customers", "assets/images/user-group.png", width / 7.5, context,
                            () => Navigator.push(context, MaterialPageRoute(builder: (_) => ResignedExecutive(context)))),
                    _buildColumn("Report", "assets/images/lab_profile.png", width / 7.5, context,
                            () => Navigator.push(context, MaterialPageRoute(builder: (_) => ResignedExecutive(context)))),
                    _buildColumn("Stock\nTransfer", "assets/images/forward.png", width / 7.5, context,
                            () => Navigator.push(context, MaterialPageRoute(builder: (_) => ResignedExecutive(context)))),
                    _buildColumn("Vehicle Status", "assets/images/bar_chart_4_bars.png", width / 7.5, context,
                            () => Navigator.push(context, MaterialPageRoute(builder: (_) => ResignedExecutive(context)))),
                  ],
                ),
              ),
              sizedBoxHT12,
              // Custom Tab Bar
              Consumer<RouteProvider>(
                builder: (context, routeProvider, child) {
                  return CustomtabbarForSalesenquiries(
                    onCategorySelected: routeProvider.onCategorySelected,
                    EnqiriesCount: 2,
                    Follow_UpCount: 4,
                    SalesCount: 5,
                  );
                },
              ),
              sizedBoxHT12,

              Consumer<RouteProvider>(
                builder: (context, routeProvider, child) {
                  return getContentForSelectedCategory(routeProvider.selectedCategory);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildRouteNumberContainer(String number) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(18)
      ),
      child: Center(
        child: Text_Widget(
          text: number,
          fontSize: 12,
          fontweight: FontWeight.w400,
          color: Colors.black,
        ),
      ),
    );
  }


  Widget _buildContactButton(String imagePath) {
    return Image.asset(imagePath, scale: 4);
  }


  Widget _buildColumn(
      String text,
      String imagePath,
      double width,
      BuildContext context,
      VoidCallback onTap,
      ) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            height: 50,
            width: width,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: blue008E,
            ),
            child: Center(
              child: Image.asset(imagePath, scale: 3),
            ),
          ),
        ),
        sizedBoxWT5,
        Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: black1111,
          ),
        ),
      ],
    );
  }


  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Enquiries":
        return const Expanded(child: Salesmancustomerslist());
      case "Sales":
        return Salesmanenqirieslist();
      case "Follow-Up":
        return Salesmansaleslist();
      default:
        return const Salesmancustomerslist();
    }
  }
}