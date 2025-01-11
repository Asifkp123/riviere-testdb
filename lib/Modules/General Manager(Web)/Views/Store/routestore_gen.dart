// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/my_functions.dart';
// import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Store/RouteScreen_BM.dart';
// import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
// import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/routescreenview_gen.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// import '../../../../Constants/fontSize.dart';
// import '../../../../Constants/myColors.dart';
// import '../../../../Widgets/searchBar_Widget.dart';
// import '../../Widgets/regionFilterButton.dart';
//
// class RoutestoreGen extends StatelessWidget {
//   const RoutestoreGen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       body: Container(
//         margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
//         padding: EdgeInsets.all(16),
//         decoration: BoxDecoration(
//             color: whiteFFFF,
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(color: whiteEBEB)),
//         child: Consumer<GeneralController>(builder: (context, value, child) {
//           return SingleChildScrollView(
//             child: Column(crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(padding:EdgeInsets.symmetric(vertical: 5) ,
//                   height: 60,
//                   child: ListView(
//                     scrollDirection: Axis.horizontal,
//                     shrinkWrap: true,
//                     children: [
//                       RegionFilter(
//                         label: "All",
//                         isSelected: value.selectedFiltersts == "ALL",
//                         onTap: () => value.updateFilterStatus("ALL"),
//                       ),
//                       sizedBoxWT10,
//                       RegionFilter(
//                         label: "Dubai",
//                         isSelected: value.selectedFiltersts == "Dubai",
//                         onTap: () => value.updateFilterStatus("Dubai"),
//                       ),
//                       sizedBoxWT10,
//                       RegionFilter(
//                         label: "Abu Dhabi",
//                         isSelected: value.selectedFiltersts == "Abu Dhabi",
//                         onTap: () => value.updateFilterStatus("Abu Dhabi"),
//                       ),
//                       sizedBoxWT10,
//                       RegionFilter(
//                         label: "Al Ain",
//                         isSelected: value.selectedFiltersts == "Al Ain",
//                         onTap: () => value.updateFilterStatus("Al Ain"),
//                       ),
//                       sizedBoxWT10,
//                       RegionFilter(
//                         label: "Sharjah",
//                         isSelected: value.selectedFiltersts == "Sharjah",
//                         onTap: () => value.updateFilterStatus("Sharjah"),
//                       ),
//                       sizedBoxWT10,
//
//                       RegionFilter(
//                         label: "Ajman",
//                         isSelected: value.selectedFiltersts == "Ajman",
//                         onTap: () => value.updateFilterStatus("Ajman"),
//                       ),
//
//                     ],
//                   ),
//                 ),
//                 sizedBoxHT25,
//                 Row(
//                   children: [
//                     Expanded(
//                         child: Container(
//                           padding:
//                           EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                           decoration: BoxDecoration(
//                               color: whiteFFFF,
//                               borderRadius: BorderRadius.circular(12),
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: whiteF3F3,
//                                   spreadRadius: 0.5,
//                                   blurRadius: 1.2,
//                                   offset: Offset(1, 1),
//                                 )
//                               ],
//                               border: Border.all(color: whiteEBEB)),
//                           child: Column(
//                             children: [
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text_Widget(
//                                     text: 'Total Routes',
//                                     fontSize: font14,
//                                     fontweight: wt500,
//                                     color: black0000,
//                                   ),
//                                   Text_Widget(
//                                     text: '300',
//                                     fontSize: font14,
//                                     fontweight: wt500,
//                                     color: black0000,
//                                   ),
//                                 ],
//                               ),
//                               sizedBoxHT11,
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text_Widget(
//                                     text: 'Closed',
//                                     fontSize: font16,
//                                     fontweight: wt500,
//                                     color: greenB315,
//                                   ),
//                                   Text_Widget(
//                                     text: '250',
//                                     fontSize: font16,
//                                     fontweight: wt500,
//                                     color: greenB315,
//                                   ),
//                                 ],
//                               ),
//                               sizedBoxHT11,
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text_Widget(
//                                     text: 'Pending For Approvel',
//                                     fontSize: font16,
//                                     fontweight: wt500,
//                                     color: orange9500,
//                                   ),
//                                   Text_Widget(
//                                     text: '50',
//                                     fontSize: font16,
//                                     fontweight: wt500,
//                                     color: orange9500,
//                                   ),
//                                 ],
//                               )
//                             ],
//                           ),
//                         )),
//                     sizedBoxWT32,
//                     Expanded(
//                         child: Column(
//                           children: [
//                             Row(
//                               children: [
//                                 Expanded(
//                                   child: Container(
//                                     height: 48,
//                                     decoration: BoxDecoration(
//                                         color: whiteFFFF,
//                                         borderRadius: BorderRadius.circular(12),
//                                         border: Border.all(color: whiteEBEB)),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       children: [
//                                         IconButton(
//                                             onPressed: () {
//                                               value.fromDateCurrentStatus(context);
//                                             },
//                                             icon: Icon(Icons.calendar_month,
//                                                 color: grey5454, size: 20.6)),
//                                         SizedBox(width: 8),
//                                         Text_Widget(
//                                           text: value.selectedStatusFromDate != null
//                                               ? "${value.selectedStatusFromDate!.day} - ${value.selectedStatusFromDate!.month} - ${value.selectedStatusFromDate!.year}"
//                                               : "From date",
//                                           color: grey5454,
//                                           fontSize: 14,
//                                           fontweight: FontWeight.w500,
//                                         )
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                                 sizedBoxWT16,
//                                 Expanded(
//                                   child: Container(
//                                     height: 48,
//                                     decoration: BoxDecoration(
//                                         color: whiteFFFF,
//                                         borderRadius: BorderRadius.circular(12),
//                                         border: Border.all(color: whiteEBEB)),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.center,
//                                       children: [
//                                         IconButton(
//                                             onPressed: () {
//                                               value.toDateCurrentStatus(context);
//                                             },
//                                             icon: Icon(Icons.calendar_month,
//                                                 color: grey5454, size: 20.6)),
//                                         SizedBox(width: 8),
//                                         Text_Widget(
//                                           text: value.selectedStatusToDate != null
//                                               ? "${value.selectedStatusToDate!.day} - ${value.selectedStatusToDate!.month} - ${value.selectedStatusToDate!.year}"
//                                               : "To date",
//                                           color: grey5454,
//                                           fontSize: 14,
//                                           fontweight: FontWeight.w500,
//                                         )
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             sizedBoxHT16,
//                             Container(
//                               height: 48,
//                               decoration: BoxDecoration(
//                                 color: whiteFFFF,
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               child: SearchBar_Widget(
//                                 borderColor: whiteEBEB,
//                                 borderRadius: 12,
//                                 iconColor: grey8787,
//                                 textColor: grey8787,
//                                 label: 'Search Route',
//                               ),
//                             ),
//                           ],
//                         ))
//                   ],
//                 ),
//                 sizedBoxHT34,
//                 ListView.builder(
//                   shrinkWrap: true,
//                   itemCount: 6,
//                   itemBuilder: (context, index) {
//                     return InkWell(
//                       onTap: () {
//                         callNext(RoutescreenviewGen(), context);
//                       },
//                       child: Container(
//                         margin: EdgeInsets.symmetric(vertical: 8),
//                         padding: EdgeInsets.all(16),
//                         decoration: BoxDecoration(
//                             color: whiteFFFF,
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(color: whiteEBEB)),
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: SizedBox(
//                                 child: Row(
//                                   children: [
//                                     CircleAvatar(
//                                       backgroundColor: blueF3FF,
//                                       child: Image.asset(
//                                         'assets/icons/route-03New.png',
//                                         width: 15,
//                                       ),
//                                       radius: 15,
//                                     ),
//                                     sizedBoxWT5,
//                                     Text_Widget(
//                                       text: 'Route - 105',
//                                       fontSize: font12,
//                                       fontweight: wt500,
//                                     )
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             Expanded(
//                               child: SizedBox(
//                                   child: ListView.builder(
//                                     shrinkWrap: true,
//                                     itemCount: 3,
//                                     itemBuilder: (context, index) {
//                                       return Padding(
//                                         padding:
//                                         const EdgeInsets.symmetric(vertical: 4),
//                                         child: SizedBox(
//                                           child: Row(
//                                             children: [
//                                               Image.asset(
//                                                 'assets/images/img.png',
//                                                 width: 20,
//                                               ),
//                                               Text_Widget(
//                                                 text: 'Zain Malik',
//                                                 fontSize: font14,
//                                                 fontweight: wt500,
//                                                 color: grey6666,
//                                               )
//                                             ],
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                   )),
//                             ),
//                             Expanded(
//                               child: SizedBox(
//                                 child: Column(
//                                   children: [
//                                     SizedBox(
//                                       child: Row(
//                                         children: [
//                                           // SvgPicture.asset('assets/images/man2.svg'),
//                                           Image.asset(
//                                             'assets/images/man2.png',
//                                             width: 24,
//                                           ),
//                                           sizedBoxWT5,
//                                           Text_Widget(
//                                             text: 'Zain Malik',
//                                             fontSize: font14,
//                                             fontweight: wt500,
//                                             color: grey6666,
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                     sizedBoxHT8,
//                                     SizedBox(
//                                       child: Row(
//                                         children: [
//                                           Image.asset(
//                                             'assets/images/man2.png',
//                                             width: 24,
//                                           ),
//                                           sizedBoxWT5,
//                                           Text_Widget(
//                                             text: 'Zain Malik',
//                                             fontSize: font14,
//                                             fontweight: wt500,
//                                             color: grey6666,
//                                           )
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             Expanded(
//                               child: SizedBox(
//                                 child: Row(
//                                   children: [
//                                     Image.asset(
//                                       'assets/images/man3.png',
//                                       width: 20,
//                                     ),
//                                     // SvgPicture.asset('assets/images/man3.svg',height: 10,),
//                                     Text_Widget(
//                                       text: 'Zain Malik',
//                                       fontSize: font14,
//                                       fontweight: wt500,
//                                       color: grey6666,
//                                     )
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             Expanded(
//                                 child: SizedBox(
//                                   child: Column(
//                                     children: [
//                                       Text_Widget(
//                                         text: 'Closed',
//                                         fontSize: font14,
//                                         fontweight: wt600,
//                                         color: greenB315,
//                                       ),
//                                       Text_Widget(
//                                         text: '29/09/2024',
//                                         fontSize: font12,
//                                         color: black2129,
//                                       )
//                                     ],
//                                   ),
//                                 ))
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 )
//               ],
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }
//
// class RegionFilter extends StatelessWidget {
//   final String label;
//   final bool isSelected;
//   final VoidCallback onTap;
//
//   RegionFilter({required this.label, required this.isSelected, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Expanded(
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           width: width/6,margin: EdgeInsets.symmetric(vertical: 5),
//           padding: const EdgeInsets.symmetric( vertical: 10),
//           decoration: BoxDecoration(
//             color: isSelected ? blue8ED0: Colors.white,
//             border: Border.all(color: isSelected?Colors.transparent:whiteFFFF),
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: whiteEBEB,
//                 blurRadius: 6,
//                 spreadRadius: -0.25,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Row(mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Image.asset("assets/images/location.png",color: isSelected?whiteFFFF:black1111,height: 16,),
//               sizedBoxWT8,
//               Text(
//                 label,
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: isSelected ? Colors.white : grey5454,
//                   fontWeight: isSelected?FontWeight.w600:FontWeight.w400,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }