import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/myColors.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HorizontalCalendar extends StatefulWidget {
  const HorizontalCalendar({super.key});

  @override
  _HorizontalCalendarState createState() => _HorizontalCalendarState();
}

class _HorizontalCalendarState extends State<HorizontalCalendar> {
  DateTime selectedDate = DateTime.now();
  DateTime today = DateTime.now();
  DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);

  List<DateTime> generateDateList(DateTime month) {
    int daysInMonth = DateTime(month.year, month.month + 1, 0).day;

    return List<DateTime>.generate(daysInMonth, (index) {
      DateTime date= DateTime(month.year,month.month,index+1);
      return date;
    }).where((date) => date.isBefore(today)||date.isAtSameMomentAs(today)).toList();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    List<DateTime> dateList = generateDateList(currentMonth);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios,
                  size: 12,
                ),
                onPressed:currentMonth.isAfter(DateTime(selectedDate.year,selectedDate.month))?() {
                  setState(() {
                    currentMonth = DateTime(
                      currentMonth.year,
                      currentMonth.month - 1,
                    );
                  });
                }:null,
              ),
              Text_Widget(
                text: DateFormat.yMMMM().format(currentMonth),
                fontSize: font14,
                fontweight: wt600,
              ),
              IconButton(
                  icon: const Icon(
                    Icons.arrow_forward_ios,
                    size: 12,
                  ),
                  onPressed:null
              ),
            ],
          ),
        ),
        // Horizontal Date List
        SizedBox(
          height: 65,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: dateList.length,
            itemBuilder: (context, index) {
              DateTime date = dateList[index];
              bool isSelected = date.day == selectedDate.day &&
                  date.month == selectedDate.month &&
                  date.year == selectedDate.year;
              bool isToday=date.day==today.day&&
                  date.year==today.year;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedDate = date;
                  });
                },
                child: Container(
                  width: 60,
                  margin: const EdgeInsets.symmetric(horizontal: 0),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isSelected
                          ? [
                        blueE9FF,
                        blueFAFC,
                        whiteFFFF,
                      ]
                          : [
                        transparent,
                        transparent,
                      ],
                      begin: FractionalOffset.bottomCenter,
                      end: FractionalOffset.topCenter,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat.d().format(date),
                        style: TextStyle(
                          fontSize: font16,
                          color: isSelected ? blue3F9D : Colors.black,
                          fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      Text(
                        DateFormat.E().format(date),
                        style: TextStyle(
                          fontSize: font16,
                          color: isSelected ? blue3F9D : Colors.black,
                        ),
                      ),
                      if (isSelected||isToday)
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: blue3F9D,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}


///
// class HorizontalCalendar extends StatefulWidget {
//   const HorizontalCalendar({super.key});
//
//   @override
//   _HorizontalCalendarState createState() => _HorizontalCalendarState();
// }
//
// class _HorizontalCalendarState extends State<HorizontalCalendar> {
//   DateTime selectedDate = DateTime.now();
//   DateTime today = DateTime.now();
//   DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
//
//   List<DateTime> generateDateList(DateTime month) {
//     int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
//
//     return List<DateTime>.generate(daysInMonth, (index) {
//     DateTime date= DateTime(month.year,month.month,index+1);
//     return date;
//     }).where((date) => date.isBefore(today)||date.isAtSameMomentAs(today)).toList();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     List<DateTime> dateList = generateDateList(currentMonth);
//
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               IconButton(
//                 icon: const Icon(
//                   Icons.arrow_back_ios,
//                   size: 12,
//                 ),
//                 onPressed:currentMonth.isAfter(DateTime(selectedDate.year,selectedDate.month))?() {
//                   setState(() {
//                     currentMonth = DateTime(
//                       currentMonth.year,
//                       currentMonth.month - 1,
//                     );
//                   });
//                 }:null,
//               ),
//               Text_Widget(
//                 text: DateFormat.yMMMM().format(currentMonth),
//                 fontSize: font14,
//                 fontweight: wt600,
//               ),
//               IconButton(
//                 icon: const Icon(
//                   Icons.arrow_forward_ios,
//                   size: 12,
//                 ),
//                 onPressed:null
//               ),
//             ],
//           ),
//         ),
//         // Horizontal Date List
//         SizedBox(
//           height: 65,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: dateList.length,
//             itemBuilder: (context, index) {
//               DateTime date = dateList[index];
//               bool isSelected = date.day == selectedDate.day &&
//                   date.month == selectedDate.month &&
//                   date.year == selectedDate.year;
//               bool isToday=date.day==today.day&&
//                   date.year==today.year;
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     selectedDate = date;
//                   });
//                 },
//                 child: Container(
//                   width: 60,
//                   margin: const EdgeInsets.symmetric(horizontal: 0),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: isSelected
//                           ? [
//                               blueE9FF,
//                               blueFAFC,
//                               whiteFFFF,
//                             ]
//                           : [
//                               transparent,
//                               transparent,
//                             ],
//                       begin: FractionalOffset.bottomCenter,
//                       end: FractionalOffset.topCenter,
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         DateFormat.d().format(date),
//                         style: TextStyle(
//                           fontSize: font16,
//                           color: isSelected ? blue3F9D : Colors.black,
//                           fontWeight:
//                               isSelected ? FontWeight.bold : FontWeight.normal,
//                         ),
//                       ),
//                       Text(
//                         DateFormat.E().format(date),
//                         style: TextStyle(
//                           fontSize: font16,
//                           color: isSelected ? blue3F9D : Colors.black,
//                         ),
//                       ),
//                       if (isSelected||isToday)
//                         Container(
//                           margin: const EdgeInsets.only(top: 4),
//                           width: 6,
//                           height: 6,
//                           decoration: const BoxDecoration(
//                             color: blue3F9D,
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
///
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// import '../../Constants/myColors.dart';
//
// class HorizontalCalendar extends StatefulWidget {
//   const HorizontalCalendar({super.key});
//
//   @override
//   _HorizontalCalendarState createState() => _HorizontalCalendarState();
// }
//
// class _HorizontalCalendarState extends State<HorizontalCalendar> {
//   DateTime selectedDate = DateTime.now();
//   DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
//
//   List<DateTime> generateDateList(DateTime month) {
//     int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
//     return List<DateTime>.generate(daysInMonth, (index) {
//       return DateTime(month.year, month.month, index + 1);
//     }
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     List<DateTime> dateList = generateDateList(currentMonth);
//
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               IconButton(
//                 icon: const Icon(
//                   Icons.arrow_back_ios,
//                   size: 12,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     currentMonth = DateTime(
//                       currentMonth.year,
//                       currentMonth.month - 1,
//                     );
//                   });
//                 },
//               ),
//               Text_Widget(
//                 text: DateFormat.yMMMM().format(currentMonth),
//                 fontSize: font14,
//                 fontweight: wt600,
//               ),
//               IconButton(
//                 icon: const Icon(
//                   Icons.arrow_forward_ios,
//                   size: 12,
//                 ),
//                 onPressed: () {
//                   setState(() {
//                     currentMonth = DateTime(
//                       currentMonth.year,
//                       currentMonth.month + 1,
//                     );
//                   }
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//         // Horizontal Date List
//         SizedBox(
//           height: 65,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: dateList.length,
//             itemBuilder: (context, index) {
//               DateTime date = dateList[index];
//               bool isSelected = date.day == selectedDate.day &&
//                   date.month == selectedDate.month &&
//                   date.year == selectedDate.year;
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     selectedDate = date;
//                   });
//                 },
//                 child: Container(
//                   width: 60,
//                   margin: const EdgeInsets.symmetric(horizontal: 0),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: isSelected
//                           ? [
//                               blueE9FF,
//                               blueFAFC,
//                               whiteFFFF,
//                             ]
//                           : [
//                               transparent,
//                               transparent,
//                             ],
//                       begin: FractionalOffset.bottomCenter,
//                       end: FractionalOffset.topCenter,
//                     ),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Text(
//                         DateFormat.d().format(date),
//                         style: TextStyle(
//                           fontSize: font16,
//                           color: isSelected ? blue3F9D : Colors.black,
//                           fontWeight:
//                               isSelected ? FontWeight.bold : FontWeight.normal,
//                         ),
//                       ),
//                       Text(
//                         DateFormat.E().format(date),
//                         style: TextStyle(
//                           fontSize: font16,
//                           color: isSelected ? blue3F9D : Colors.black,
//                         ),
//                       ),
//                       if (isSelected)
//                         Container(
//                           margin: const EdgeInsets.only(top: 4),
//                           width: 6,
//                           height: 6,
//                           decoration: const BoxDecoration(
//                             color: blue3F9D,
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
