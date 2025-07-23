import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/salesManager_Alert_Screen.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import 'assignedToMe_Screen.dart';

class AssignToRouteScreen extends StatelessWidget {
  final String requestId;
  String addedById;
  String addedByName;
  String addedByPhone;
  AssignToRouteScreen({super.key,this.requestId = '',required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var provider = Provider.of<SalesManagerHomeScreenProvider>(context);
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Assign To Route",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [

                SizedBox(
                  child: ListView.separated(
                    separatorBuilder: (BuildContext context, int index) {
                      return const SizedBox(
                        height: 10,
                      );
                    },
                    itemCount: 10,
                    shrinkWrap: true,
                    physics: ScrollPhysics(),
                    itemBuilder: (context, index) {
                      bool isSelected = provider.selectedIndex == index;
                      return InkWell(
                        onTap: () {
                          print("sddddddddd");
                          provider.toggleSelectedIndex(index);
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Progress Bar for each item
                            Container(
                              width: width,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 16),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: isSelected
                                      ? Border.all(
                                      color: Colors.blue.withOpacity(1),
                                      width: 1)
                                      : Border.all(color: Colors.transparent),
                                  color: isSelected
                                      ? Colors.blue.withOpacity(0.14)
                                      : whiteFFFF),
                              child: Row(
                                children: [
                                  Container(
                                    // height:30,
                                    // width:30,
                                    padding: const EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: blue008E.withOpacity(0.15),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Image.asset(
                                      "assets/images/routeimg.png",
                                      scale: 4,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Text("Route 102",
                                      style: GoogleFonts.inter(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                      )),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(bottom: 10, right: 10, left: 10),
          child: Row(
            children: [
              Expanded(
                child: SecondaryButton_Widget(
                  text: 'Cancel',
                  onPressed: () {
                    back(context);
                  },
                ),
              ),
              sizedBoxWT10,
              Expanded(
                child: PrimaryButton_Widget(
                  text: 'Assigned',
                  onPressed: () {
                    assignSuccessAlertDialog(context,addedById,addedByName,addedByPhone);
                    print("assssdd$addedById,$addedByName,$addedByPhone");
                    // Set a timer
                    Future.delayed(Duration(seconds: 2), () {
                      print("asskmllllllllllllssdd$addedById,$addedByName,$addedByPhone");
                      // Navigate to the next screen
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                AssignedToMeScreen(addedById:addedById,addedByName: addedByName,addedByPhone: addedByPhone, addedRegion: '', regionId: '',)), // Replace `NextScreen` with your desired screen widget
                      );
                    });
                  },
                ),
              )
            ],
          ),
        ));
  }
}
// class AssignToRouteScreen extends StatelessWidget {
//   final String requestId;
//   String addedById;
//   String addedByName;
//   String addedByPhone;
//    AssignToRouteScreen({super.key,this.requestId = '',required this.addedById,required this.addedByName,required this.addedByPhone});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     var provider = Provider.of<SalesManagerHomeScreenProvider>(context);
//     return Scaffold(
//         backgroundColor: whiteF7F7,
//         appBar: Appbar_Widget(
//           title: "Assign To Route",
//           fontSize: 16,
//           fontWeight: wt500,
//           onBackPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 SizedBox(
//                   child: ListView.separated(
//                     separatorBuilder: (BuildContext context, int index) {
//                       return const SizedBox(
//                         height: 10,
//                       );
//                     },
//                     itemCount: 10,
//                     shrinkWrap: true,
//                     physics: ScrollPhysics(),
//                     itemBuilder: (context, index) {
//                       bool isSelected = provider.selectedIndex == index;
//                       return InkWell(
//                         onTap: () {
//                           provider.toggleSelectedIndex(index);
//                         },
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             // Progress Bar for each item
//                             Container(
//                               width: width,
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 8, vertical: 16),
//                               decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: isSelected
//                                       ? Border.all(
//                                           color: Colors.blue.withOpacity(1),
//                                           width: 1)
//                                       : Border.all(color: Colors.transparent),
//                                   color: isSelected
//                                       ? Colors.blue.withOpacity(0.14)
//                                       : whiteFFFF),
//                               child: Row(
//                                 children: [
//                                   Container(
//                                     // height:30,
//                                     // width:30,
//                                     padding: const EdgeInsets.all(5),
//                                     decoration: BoxDecoration(
//                                       color: blue008E.withOpacity(0.15),
//                                       shape: BoxShape.circle,
//                                     ),
//                                     child: Image.asset(
//                                       "assets/images/routeimg.png",
//                                       scale: 4,
//                                     ),
//                                   ),
//                                   const SizedBox(
//                                     width: 5,
//                                   ),
//                                   Text("Route 102",
//                                       style: GoogleFonts.inter(
//                                         color: black1111,
//                                         fontWeight: FontWeight.w500,
//                                         fontSize: 14,
//                                       )),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         bottomNavigationBar: Padding(
//           padding: const EdgeInsets.only(bottom: 10, right: 10, left: 10),
//           child: Row(
//             children: [
//               Expanded(
//                 child: SecondaryButton_Widget(
//                   text: 'Cancel',
//                   onPressed: () {
//                     back(context);
//                   },
//                 ),
//               ),
//               sizedBoxWT10,
//               Expanded(
//                 child: PrimaryButton_Widget(
//                   text: 'Assigned',
//                   onPressed: () {
//                     assignSuccessAlertDialog(context,addedById,addedByName,addedByPhone);
//
//                     // Set a timer
//                     Future.delayed(Duration(seconds: 2), () {
//                       // Navigate to the next screen
//                       Navigator.pushReplacement(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context) =>
//                                 AssignedToMeScreen(addedById:addedById,addedByName: addedByName,addedByPhone: addedByPhone,)), // Replace `NextScreen` with your desired screen widget
//                       );
//                     });
//                   },
//                 ),
//               )
//             ],
//           ),
//         ));
//   }
// }
