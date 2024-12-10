import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';

// class RouteDetailsScreen extends StatelessWidget {
//   const RouteDetailsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       appBar: const Appbar_Widget(
//         title: 'Route',
//         fontSize: 16,
//         fontWeight: FontWeight.w600,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
//         child: Column(
//           children: [
//             Container(
//               padding: const EdgeInsets.only(top: 12,left: 8,right: 8,bottom: 12),
//               decoration: BoxDecoration(
//                 color: whiteFFFF,
//                 borderRadius: BorderRadius.circular(12)
//               ),
//                 child: const HorizontalCalendar()),
//             sizedBoxHT10,
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text("Today's Overview",
//                   style: GoogleFonts.inter(
//                     color: black1111,
//                     fontWeight: FontWeight.w500,
//                     fontSize: 14,
//                   )),
//             ),
//             sizedBoxHT10,
//             Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Container(
//                         height: 12,
//                         width: 12,
//                         decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: whiteFFFF,
//                             border: Border.all(
//                                 color: black0000.withOpacity(0.04),
//                                 width: 1)),
//                       ),
//                      sizedBoxWT3,
//                       Text("Total",
//                           style: GoogleFonts.inter(
//                             color: grey5454,
//                             fontWeight: FontWeight.w500,
//                             fontSize: 12,
//                           ))
//                     ],
//                   ),
//                 ),
//                sizedBoxWT10,
//                 SizedBox(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Container(
//                         height: 12,
//                         width: 12,
//                         decoration: const BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: green34C7,
//                         ),
//                       ),
//                      sizedBoxWT3,
//                       Text("Delivered",
//                           style: GoogleFonts.inter(
//                             color: grey5454,
//                             fontWeight: FontWeight.w500,
//                             fontSize: 12,
//                           ))
//                     ],
//                   ),
//                 ),
//                sizedBoxWT10,
//                 SizedBox(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Container(
//                         height: 12,
//                         width: 12,
//                         decoration: const BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: blue32AD,
//                         ),
//                       ),
//                       sizedBoxWT3,
//                       Text("Pending",
//                           style: GoogleFonts.inter(
//                             color: grey5454,
//                             fontWeight: FontWeight.w500,
//                             fontSize: 12,
//                           ))
//                     ],
//                   ),
//                 ),
//                sizedBoxWT10,
//                 SizedBox(
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Container(
//                         height: 12,
//                         width: 12,
//                         decoration: const BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: redFF3B30,
//                         ),
//                       ),
//                      sizedBoxWT3,
//                       Text("Cancelled",
//                           style: GoogleFonts.inter(
//                             color: grey5454,
//                             fontWeight: FontWeight.w500,
//                             fontSize: 12,
//                           ))
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//
//           sizedBoxHT10,
//
//
//             Consumer<MainProvider>(
//               builder: (context, provider, _) {
//                 return SizedBox(
//                   child: ListView.separated(
//                     separatorBuilder: (BuildContext context, int index) {
//                       return sizedBoxWT10;
//                     },
//                     itemCount: 4,
//                     shrinkWrap: true,
//                     physics: const NeverScrollableScrollPhysics(),
//                     itemBuilder: (context, index) {
//                       final progressBarItem = provider.progressBars[index];
//                       String labelText;
//                       int percentage1, percentage2, percentage3;
//
//                       if (index == 0) {
//                         labelText = "Buildings";
//                         percentage1 = 60;
//                         percentage2 = 30;
//                         percentage3 = 10;
//                       } else if (index == 1) {
//                         labelText = "Customers";
//                         percentage1 = 40;
//                         percentage2 = 50;
//                         percentage3 = 10;
//                       } else if (index == 2) {
//                         labelText = "Bottles";
//                         percentage1 = 70;
//                         percentage2 = 20;
//                         percentage3 = 10;
//                       } else  {
//                         labelText = "Phone Orders";
//                         percentage1 = 50;
//                         percentage2 = 40;
//                         percentage3 = 10;
//                       }
//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(bottom: 10),
//                             child: Container(
//                               width: width,
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 8, vertical: 10),
//                               decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(6),
//                                   color: blueEEF8),
//                               child: Row(
//                                 children: [
//                                   Column(
//                                     children: [
//                                       index == 0
//                                           ? Image.asset(
//                                         "assets/images/buildings.png",
//                                         scale: 4,
//                                       )
//                                           : index == 1
//                                           ? Image.asset(
//                                         "assets/images/user-group.png",
//                                         color: blue2C3F,
//                                         scale: 3.8,
//                                       )
//                                           : index == 2
//                                           ? Image.asset(
//                                         "assets/images/waterbottle.png",
//                                         scale: 4,
//                                       ):
//
//                                            Image.asset(
//                                         "assets/images/orderbox.png",
//                                         scale: 4,
//                                       ),
//                                       Text(labelText,
//                                           style: GoogleFonts.poppins(
//                                             color: grey5454,
//                                             fontWeight: FontWeight.w500,
//                                             fontSize: 10,
//                                           ))
//                                     ],
//                                   ),
//                                  sizedBoxWT5,
//                                   Expanded(
//                                     child: Stack(
//                                       children: [
//                                         Container(
//                                           width: width / 1.5,
//                                           height: 22,
//                                           decoration: BoxDecoration(
//                                             borderRadius:
//                                             BorderRadius.circular(4),
//                                             color: Colors.grey[300],
//                                           ),
//                                         ),
//                                         Row(
//                                           children: [
//                                             // First Section
//                                             Expanded(
//                                               flex: progressBarItem.percentage1
//                                                   .toInt(),
//                                               child: Container(
//                                                 height: 22,
//                                                 decoration: BoxDecoration(
//                                                   color: green34C7,
//                                                   borderRadius:
//                                                   BorderRadius.horizontal(
//                                                     left: Radius.circular(4),
//                                                     right: Radius.circular(
//                                                       progressBarItem.percentage2 ==
//                                                           0 &&
//                                                           progressBarItem
//                                                               .percentage3 ==
//                                                               0
//                                                           ? 4
//                                                           : 0,
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 child: Align(
//                                                   alignment:
//                                                   Alignment.centerLeft,
//                                                   child: progressBarItem
//                                                       .percentage1 !=
//                                                       0
//                                                       ? Padding(
//                                                     padding: const EdgeInsets.only(left: 3),
//                                                     child: Text(
//                                                         "${progressBarItem.percentage1.toStringAsFixed(0)}",
//                                                         style:
//                                                         GoogleFonts.inter(
//                                                           color: whiteFFFF,
//                                                           fontWeight:
//                                                           FontWeight.w600,
//                                                           fontSize: 14,
//                                                         )),
//                                                   )
//                                                       : SizedBox(),
//                                                 ),
//                                               ),
//                                             ),
//                                             // Second Section
//                                             Expanded(
//                                               flex: progressBarItem.percentage2
//                                                   .toInt(),
//                                               child: Container(
//                                                 height: 22,
//                                                 color: redFF3B30,
//                                                 child: Align(
//                                                   alignment:
//                                                   Alignment.centerLeft,
//                                                   child: progressBarItem
//                                                       .percentage2 !=
//                                                       0
//                                                       ? Padding(
//                                                     padding: const EdgeInsets.only(left: 3),
//                                                     child: Text(
//                                                         "${progressBarItem.percentage2.toStringAsFixed(0)}",
//                                                         style:
//                                                         GoogleFonts.inter(
//                                                           color: whiteFFFF,
//                                                           fontWeight:
//                                                           FontWeight.w600,
//                                                           fontSize: 14,
//                                                         )),
//                                                   )
//                                                       : SizedBox(),
//                                                 ),
//                                               ),
//                                             ),
//                                             // Third Section
//                                             Expanded(
//                                               flex: progressBarItem.percentage3
//                                                   .toInt(),
//                                               child: Container(
//                                                 height: 22,
//                                                 decoration: BoxDecoration(
//                                                   color: blue32AD,
//                                                   borderRadius:
//                                                   BorderRadius.horizontal(
//                                                     right: Radius.circular(4),
//                                                     left: Radius.circular(
//                                                       progressBarItem.percentage1 ==
//                                                           0 &&
//                                                           progressBarItem
//                                                               .percentage2 ==
//                                                               0
//                                                           ? 4
//                                                           : 0,
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 child: Align(
//                                                   alignment:
//                                                   Alignment.centerLeft,
//                                                   child: progressBarItem
//                                                       .percentage3 !=
//                                                       0
//                                                       ? Padding(
//                                                     padding: const EdgeInsets.only(left: 3),
//                                                     child: Text(
//                                                         "${progressBarItem.percentage3.toStringAsFixed(0)}",
//                                                         style:
//                                                         GoogleFonts.inter(
//                                                           color: whiteFFFF,
//                                                           fontWeight:
//                                                           FontWeight.w600,
//                                                           fontSize: 14,
//                                                         )),
//                                                   )
//                                                       : SizedBox(),
//                                                 ),
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: 5,
//                                   ),
//                                   Container(
//                                     // height: 10,
//                                     padding: EdgeInsets.symmetric(
//                                         horizontal: 8, vertical: 5),
//                                     decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(5),
//                                         color: whiteFFFF),
//                                     child: Text("180",
//                                         style: GoogleFonts.inter(
//                                           color: black1111,
//                                           fontWeight: FontWeight.w500,
//                                           fontSize: 12,
//                                         )),
//                                   )
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//
//             SizedBox(height: 16,),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../modelsScreen/percentage_Model.dart';

class RouteDetailsScreen extends StatelessWidget {
  const RouteDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Route',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildCalendarContainer(),
              const SizedBox(height: 10),
              _buildTodaysOverviewTitle(),
              const SizedBox(height: 10),
              _buildStatusLegend(),
              const SizedBox(height: 10),
              _buildProgressBars(width),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarContainer() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const HorizontalCalendar(),
    );
  }

  Widget _buildTodaysOverviewTitle() {
    return Text(
      "Today's Overview",
      style: GoogleFonts.inter(
        color: black1111,
        fontWeight: FontWeight.w500,
        fontSize: 14,
      ),
    );
  }

  Widget _buildStatusLegend() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildStatusItem(Colors.white, "Total"),
           sizedBoxWT10,
          _buildStatusItem(green34C7, "Delivered"),
          sizedBoxWT10,
          _buildStatusItem(blue32AD, "Pending"),
          sizedBoxWT10,
          _buildStatusItem(redFF3B30, "Cancelled"),
        ],
      ),
    );
  }

  Widget _buildStatusItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 12,
          width: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            border: color == Colors.white
                ? Border.all(color: black0000.withOpacity(0.04), width: 1)
                : null,
          ),
        ),
        const SizedBox(width: 3),
        Text(
          label,
          style: GoogleFonts.inter(
            color: grey5454,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
        )
      ],
    );
  }

  Widget _buildProgressBars(double width) {
    return Consumer<MainProvider>(
      builder: (context, provider, _) {
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => const SizedBox(height: 10),
          itemCount: 4,
          itemBuilder: (context, index) {
            return _buildProgressBarItem(width, index, provider);
          },
        );
      },
    );
  }

  Widget _buildProgressBarItem(double width, int index, MainProvider provider) {
    final progressDetails = _getProgressDetails(index);
    final progressBarItem = provider.progressBarsForRoute[index];


    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: blueEEF8,
      ),
      child: Row(
        children: [
          _buildItemIcon(index),
          const SizedBox(width: 5),
          Expanded(child: _buildProgressBar(width, progressBarItem)),
          const SizedBox(width: 5),
          _buildTotalCountContainer(),
        ],
      ),
    );
  }

  Widget _buildItemIcon(int index) {
    final iconDetails = [
      (
      "assets/images/buildings.png",
      "Buildings",
      4.0,
      null
      ),
      (
      "assets/images/user-group.png",
      "Customers",
      3.8,
      blue2C3F
      ),
      (
      "assets/images/waterbottle.png",
      "Bottles",
      4.0,
      null
      ),
      (
      "assets/images/orderbox.png",
      "Phone Orders",
      4.0,
      null
      )
    ];

    final details = iconDetails[index];
    final color = details.$4;

    return Column(
      children: [
        Image.asset(
          details.$1,
          scale: details.$3,
          color: color,
        ),
        Text(
          details.$2,
          style: GoogleFonts.poppins(
            color: grey5454,
            fontWeight: FontWeight.w500,
            fontSize: 10,
          ),
        )
      ],
    );
  }

  Widget _buildProgressBar(double width, dynamic progressBarItem) {
    return Stack(
      children: [
        Container(
          width: width / 1.5,
          height: 22,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.grey[300],
          ),
        ),
        Row(
          children: [
            _buildProgressSection(
              progressBarItem.percentage1.toInt(),
              green34C7,
              isLeftRounded: progressBarItem.percentage2 == 0 && progressBarItem.percentage3 == 0,
            ),
            _buildProgressSection(
              progressBarItem.percentage2.toInt(),
              redFF3B30,
            ),
            _buildProgressSection(
              progressBarItem.percentage3.toInt(),
              blue32AD,
              isRightRounded: progressBarItem.percentage1 == 0 && progressBarItem.percentage2 == 0,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressSection(
      int percentage,
      Color color,
      {bool isLeftRounded = false,
        bool isRightRounded = false}
      ) {
    return Expanded(
      flex: percentage,
      child: Container(
        height: 22,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(isLeftRounded ? 4 : 0),
            right: Radius.circular(isRightRounded ? 4 : 0),
          ),
        ),
        child: percentage != 0
            ? Padding(
          padding: const EdgeInsets.only(left: 3),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              percentage.toString(),
              style: GoogleFonts.inter(
                color: whiteFFFF,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        )
            : const SizedBox(),
      ),
    );
  }

  Widget _buildTotalCountContainer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: whiteFFFF,
      ),
      child: Text(
        "180",
        style: GoogleFonts.inter(
          color: black1111,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      ),
    );
  }

  Map<String, dynamic> _getProgressDetails(int index) {
    final details = [
      {"label": "Buildings", "percentage1": 28, "percentage2": 30, "percentage3": 10},
      {"label": "Customers", "percentage1": 40, "percentage2": 50, "percentage3": 10},
      {"label": "Bottles", "percentage1": 70, "percentage2": 20, "percentage3": 10},
      {"label": "Phone Orders", "percentage1": 50, "percentage2": 40, "percentage3": 10},
    ];
    return details[index];
  }
}