
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/myColors.dart';
import '../../Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';

class HorizontalCalendar extends StatefulWidget {
  final String staffRegionId;
  final bool allowFutureDates;

  HorizontalCalendar({
    super.key,
    required this.staffRegionId,
    this.allowFutureDates = true,
  });

  @override
  _HorizontalCalendarState createState() => _HorizontalCalendarState();
}

class _HorizontalCalendarState extends State<HorizontalCalendar> {
  DateTime selectedDate = DateTime.now();
  DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
  final ScrollController _scrollController = ScrollController();

  List<DateTime> generateDateList(DateTime month) {
    int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    return List<DateTime>.generate(daysInMonth, (index) {
      return DateTime(month.year, month.month, index + 1);
    });
  }

  bool isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  void initState() {
    super.initState();
    // Scroll to current date after frame is rendered
    selectedDate=DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToCurrentDate();

      // Initialize filtering after provider is accessible
      try {
        final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);
        print('Initializing filter with selectedDate: $selectedDate');
        provider.filterEnquiriesByDate(selectedDate);
        final homeProvider = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
        homeProvider.updateSelectedDate(selectedDate);
        print('Initial filter applied. Filtered list length: ${provider.filterdriverEnquiryLists.length}');
      } catch (e) {
        print('Error accessing provider in initState: $e');
      }
    });
  }

  void _scrollToCurrentDate() {
    List<DateTime> dateList = generateDateList(currentMonth);
    int currentIndex = dateList.indexWhere((date) => isSameDate(date, selectedDate));
    if (currentIndex != -1) {
      double scrollTo = (currentIndex * 60.0) - (MediaQuery.of(context).size.width / 2) + 30;
      _scrollController.jumpTo(scrollTo.clamp(0, _scrollController.position.maxScrollExtent));
      print('Scrolled to current date: $selectedDate, index: $currentIndex');
    } else {
      print('Current date not found in dateList');
    }
  }

  @override
  Widget build(BuildContext context) {
    List<DateTime> dateList = generateDateList(currentMonth);
    final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, size: 12),
                onPressed: () {
                  setState(() {
                    currentMonth = DateTime(currentMonth.year, currentMonth.month - 1);
                    print('Navigated to previous month: ${DateFormat.yMMMM().format(currentMonth)}');
                  });
                  WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToCurrentDate());
                },
              ),
              Text_Widget(
                text: DateFormat.yMMMM().format(currentMonth),
                fontSize: font14,
                fontweight: wt600,
              ),
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios, size: 12),
                onPressed: () {
                  setState(() {
                    currentMonth = DateTime(currentMonth.year, currentMonth.month + 1);
                    print('Navigated to next month: ${DateFormat.yMMMM().format(currentMonth)}');
                  });
                  WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToCurrentDate());
                },
              ),
            ],
          ),
        ),
        SizedBox(
          height: 65,
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: dateList.length,
            itemBuilder: (context, index) {
              DateTime date = dateList[index];
              bool isSelected = isSameDate(date, selectedDate);
              bool isFuture = date.isAfter(DateTime.now());
              bool isPastOrToday = !isFuture;
              bool isSelectable = widget.allowFutureDates ? true : isPastOrToday;

              return Consumer<SalesManagerHomeScreenProvider>(
                builder: (context2, sale, child) {
                  return GestureDetector(
                    onTap: isSelectable
                        ? () {
                      setState(() {
                        selectedDate = date;
                        sale.fetchTodayDeliveriesCount(
                          widget.staffRegionId,
                          selectedDate,
                          selectedDate,
                        );
                        sale.updateSelectedDate(date);
                      });
                    }
                        : null,
                    child: Container(
                      width: 60,
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isSelected
                              ? [blueE9FF, blueFAFC, whiteFFFF]
                              : [transparent, transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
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
                              color: isSelected
                                  ? blue3F9D
                                  : (isFuture && !widget.allowFutureDates)
                                  ? Colors.grey.withOpacity(0.5)
                                  : Colors.black,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          Text(
                            DateFormat.E().format(date),
                            style: TextStyle(
                              fontSize: font16,
                              color: isSelected
                                  ? blue3F9D
                                  : (isFuture && !widget.allowFutureDates)
                                  ? Colors.grey.withOpacity(0.5)
                                  : Colors.black,
                            ),
                          ),
                          if (isSelected)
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
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}

///old code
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
