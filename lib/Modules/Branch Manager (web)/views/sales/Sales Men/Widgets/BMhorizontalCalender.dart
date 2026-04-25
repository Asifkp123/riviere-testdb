import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Constants/myColors.dart';
import '../../../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../Salesman/controllers/salesmanHomeScreenController.dart';


class BMHorizontalCalendar extends StatefulWidget {
  BMHorizontalCalendar({super.key});

  @override
  _BMHorizontalCalendarState createState() => _BMHorizontalCalendarState();
}

class _BMHorizontalCalendarState extends State<BMHorizontalCalendar> {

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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToCurrentDate();

      // Initialize filtering after provider is accessible
      try {
        final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);
        final salesmanProvider = Provider.of<SalesManProvider>(context, listen: false);
        print('Initializing filter with selectedDate: ${salesmanProvider.selectedDate}');
        provider.filterEnquiriesByDate(salesmanProvider.selectedDate);
        final homeProvider = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
        homeProvider.updateSelectedDate(salesmanProvider.selectedDate);
        print('Initial filter applied. Filtered list length: ${provider.filterdriverEnquiryLists.length}');
      } catch (e) {
        print('Error accessing provider in initState: $e');
      }
    });
  }

  void _scrollToCurrentDate() {
    final salesmanProvider = Provider.of<SalesManProvider>(context, listen: false);
    List<DateTime> dateList = generateDateList(salesmanProvider.currentMonth);
    int currentIndex = dateList.indexWhere((date) => isSameDate(date, salesmanProvider.selectedDate));
    if (currentIndex != -1) {
      double scrollTo = (currentIndex * 60.0) - (MediaQuery.of(context).size.width / 2) + 30;
      _scrollController.jumpTo(scrollTo.clamp(0, _scrollController.position.maxScrollExtent));
      print('Scrolled to current date: ${salesmanProvider.selectedDate}, index: $currentIndex');
    } else {
      print('Current date not found in dateList');
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);

    return Consumer<SalesManProvider>(
      builder: (context, value, child) {
        List<DateTime> dateList = generateDateList(value.currentMonth);

        return Column(
          children: [
            // 🔹 Month navigation row
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, size: 12),
                    onPressed: () {


                      setState(() {
                        // Go to previous month
                        value.currentMonth = DateTime(
                          value.currentMonth.year,
                          value.currentMonth.month - 1,
                        );
                        value.setCurrentMonthBmSalesFilter(value.currentMonth);
                        print('Navigated to previous month: ${DateFormat.yMMMM().format(value.currentMonth)}');
                      });
                      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToCurrentDate());
                    },
                  ),
                  Text_Widget(
                    text: DateFormat.yMMMM().format(value.currentMonth),
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios, size: 12),
                    onPressed: () {
                      setState(() {
                        // Go to next month
                        value.currentMonth = DateTime(
                          value.currentMonth.year,
                          value.currentMonth.month + 1,
                        );
                        value.setCurrentMonthBmSalesFilter(value.currentMonth);
                        print('Navigated to next month: ${DateFormat.yMMMM().format(value.currentMonth)}');
                      });
                      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToCurrentDate());
                    },
                  ),
                ],
              ),
            ),

            // 🔹 Horizontal calendar list
            Consumer3<SalesManProvider, SalesmenHomescreenProvider, BranchManagerSalesProvider>(
              builder: (context23, salesManPro, homeProvider, bmSalesPro, child) {
                bool isPending = homeProvider.selectedStatusCategory == "Pending";

                return SizedBox(
                  height: 65,
                  child: ListView.builder(
                    controller: _scrollController,
                    scrollDirection: Axis.horizontal,
                    itemCount: dateList.length,
                    itemBuilder: (context, index) {
                      DateTime date = dateList[index];
                      bool isSelected = isSameDate(date, salesManPro.selectedDate);
                      bool isFuture = date.isAfter(DateTime.now());
                      bool isPastOrToday = !isFuture;

                      return GestureDetector(
                        onTap: isPastOrToday
                            ? () async {
                          SalesManProvider salesManProvider=Provider.of<SalesManProvider>(context,listen: false);
                          salesManProvider.clearFilterDates();
                          salesManPro.setDateBmSalesFilter(date);

                          // 🔹 Prepare required data
                          String section = bmSalesPro.salesmanDetails.section;
                          String route = bmSalesPro.salesmanDetails.routeNumber.first;
                          String regionId = bmSalesPro.salesmanDetails.regionId;
                          String routeId = bmSalesPro.salesmanDetails.routeIds.first;
                          DateTime firstDate = DateTime(date.year, date.month, date.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

                          salesManPro.buildingSearchClear();
                          print("${homeProvider.selectedStatusCategory} Tab status");

                          // 🔹 Fetch based on selected tab
                          switch (homeProvider.selectedStatusCategory) {
                            case "Pending":
                              await salesManPro.fetchSaleBuildings('pending', firstDate, endDate, routeId, route, regionId, section);
                              break;

                            case "Completed":
                              await salesManPro.fetchSaleBuildings('completed', firstDate, endDate, routeId, route, regionId, section);
                              if (salesManPro.filterSalesBuildingsData!.buildings.isNotEmpty) {
                                salesManPro.collapseAllBuildings();
                              }
                              break;

                            default:
                              await salesManPro.fetchSaleBuildings('cancelled', firstDate, endDate, routeId, route, regionId, section);
                              if (salesManPro.filterSalesBuildingsData!.buildings.isNotEmpty) {
                                salesManPro.collapseAllBuildings();
                              }
                              break;
                          }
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
                                      : isFuture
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
                                      : isFuture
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
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
