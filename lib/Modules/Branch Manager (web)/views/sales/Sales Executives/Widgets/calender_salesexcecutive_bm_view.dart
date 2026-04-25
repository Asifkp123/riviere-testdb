import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/myColors.dart';
import '../../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';


class CalenderSalesExcBmView extends StatefulWidget {
  CalenderSalesExcBmView({super.key});

  @override
  _CalenderSalesExcBmViewState createState() => _CalenderSalesExcBmViewState();
}

class _CalenderSalesExcBmViewState extends State<CalenderSalesExcBmView> {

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
    SalesExecutiveProvider salesExPro=Provider.of<SalesExecutiveProvider>(context,listen: false);

    salesExPro.selectedDate=DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToCurrentDate();

      // Initialize filtering after provider is accessible
      try {
        final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);
        print('Initializing filter with salesExPro.selectedDate: $salesExPro.selectedDate');
        provider.filterEnquiriesByDate(salesExPro.selectedDate);
        final homeProvider = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
        homeProvider.updateSelectedDate(salesExPro.selectedDate);
        print('Initial filter applied. Filtered list length: ${provider.filterdriverEnquiryLists.length}');
      } catch (e) {
        print('Error accessing provider in initState: $e');
      }
    });
  }

  void _scrollToCurrentDate() {
    SalesExecutiveProvider salesExPro=Provider.of<SalesExecutiveProvider>(context,listen: false);
    List<DateTime> dateList = generateDateList(salesExPro.currentMonth);
    int currentIndex = dateList.indexWhere((date) => isSameDate(date,salesExPro. selectedDate));
    if (currentIndex != -1) {
      double scrollTo = (currentIndex * 60.0) - (MediaQuery.of(context).size.width / 2) + 30;
      _scrollController.jumpTo(scrollTo.clamp(0, _scrollController.position.maxScrollExtent));
      print('Scrolled to current date: ${salesExPro.selectedDate}, index: $currentIndex');
    } else {
      print('Current date not found in dateList');
    }
  }

  @override
  Widget build(BuildContext context) {
    SalesExecutiveProvider salesExPro=Provider.of<SalesExecutiveProvider>(context,listen: false);
    List<DateTime> dateList = generateDateList(salesExPro.currentMonth);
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
                    salesExPro.currentMonth = DateTime(salesExPro.currentMonth.year, salesExPro.currentMonth.month - 1);
                    print('Navigated to previous month: ${DateFormat.yMMMM().format(salesExPro.currentMonth)}');
                  });
                  WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToCurrentDate());
                },
              ),
              Text_Widget(
                text: DateFormat.yMMMM().format(salesExPro.currentMonth),
                fontSize: font14,
                fontweight: wt600,
              ),
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios, size: 12),
                onPressed: () {
                  setState(() {
                    salesExPro.currentMonth = DateTime(salesExPro.currentMonth.year, salesExPro.currentMonth.month + 1);
                    print('Navigated to next month: ${DateFormat.yMMMM().format(salesExPro.currentMonth)}');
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
              bool isSelected = isSameDate(date, salesExPro.selectedDate);
              bool isFuture = date.isAfter(DateTime.now());
              bool isPastOrToday = !isFuture;

              return Consumer2<BranchManagerSalesProvider,BranchProvider>(
                builder: (context2, sale,branch, child) {
                  return GestureDetector(
                    onTap: isPastOrToday
                        ? () {
                      setState(() {
                        salesExPro.selectedDate = date;
                        DateTime firstDate = DateTime(salesExPro.selectedDate.year, salesExPro.selectedDate.month, salesExPro.selectedDate.day);
                        DateTime endDate = DateTime(salesExPro.selectedDate.year, salesExPro.selectedDate.month, salesExPro.selectedDate.day, 23, 59, 59, 999).toUtc();
                        salesExPro.setHomeFromDate(salesExPro.selectedDate);
                        salesExPro.fetchEnquiries(sale.bmSalesExcecutiveData.id,getTab(branch.selectedToggleIndex),
                            sale.bmSalesExcecutiveData.regionID,sale.bmSalesExcecutiveData.routeNo,firstDate,endDate);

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

String getTab(int index){
  if(index==0){
    return 'SAVED';
  }else if(index==1){
    return 'SALE';
  }else{
    return 'FOLLOW_UP';
  }
}
