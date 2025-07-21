import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/myColors.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';




class Tabbarforcompanyadjustment extends StatelessWidget {
  Tabbarforcompanyadjustment({
    Key? key,
  }) : super(key: key);

  final List<String> categories = [
    'Missing Adjustment',
    'Lost Adjustment',
  ];

  @override
  Widget build(BuildContext context) {
    final filterProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: categories.map((category) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
              DateTime day = DateTime.now();
              DateTime firstDate = DateTime(day.year, day.month, day.day);
              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
              filterProvider.setSelectedCompanyAdjustmentTab(category);
              // filterProvider.fetchMissingProducts(firstDate,endDate,'',"All");
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                    color:
                        filterProvider.selectedCompanyAdjustmentTab == category
                            ? blue3F9D
                            : Colors.grey,
                    width: 1),
                color: filterProvider.selectedCompanyAdjustmentTab == category
                    ? blue3F9D
                    : Colors.white,
              ),
              child: Center(
                child: Row(
                  children: [
                    Text(
                      category,
                      style: TextStyle(
                        color: filterProvider.selectedCompanyAdjustmentTab ==
                                category
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    filterProvider.selectedCompanyAdjustmentTab == category
                        ? Container(
                            margin: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(15)),
                            padding: EdgeInsets.symmetric(
                                vertical: 3, horizontal: 8),
                            child: Center(
                              child: Text(
                                filterProvider.totalCount.toString(),
                                style: TextStyle(
                                    color: Colors.white, fontSize: 10),
                              ),
                            ),
                          )
                        : SizedBox()
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class TabbarforcompanyadjustmentOne extends StatelessWidget {
  TabbarforcompanyadjustmentOne({
    Key? key,
  }) : super(key: key);

  final List<String> categories = [
    'Pending',
    'Approved',
    'Rejected',
  ];

  @override
  Widget build(BuildContext context) {
    final filterProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: categories.map((category) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
              filterProvider.setSelectedCompanyAdjustmentTabOne(category);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                    color: filterProvider.selectedCompanyAdjustmentTabOne ==
                            category
                        ? blue3F9D
                        : Colors.grey,
                    width: 1),
                color:
                    filterProvider.selectedCompanyAdjustmentTabOne == category
                        ? blue3F9D
                        : Colors.white,
              ),
              child: Center(
                child: Row(
                  children: [
                    Text(
                      category,
                      style: TextStyle(
                        color: filterProvider.selectedCompanyAdjustmentTabOne ==
                                category
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    filterProvider.selectedCompanyAdjustmentTabOne == category
                        ? Container(
                            margin: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(15)),
                            padding: EdgeInsets.symmetric(
                                vertical: 3, horizontal: 8),
                            child: Center(
                              child: Text(
                                filterProvider.missingAdjustmentCount
                                    .toString(),
                                style: TextStyle(
                                    color: Colors.white, fontSize: 10),
                              ),
                            ),
                          )
                        : SizedBox()
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class TabbarforcompanyadjustmentTwo extends StatelessWidget {
  TabbarforcompanyadjustmentTwo({
    Key? key,
  }) : super(key: key);

  final List<String> categories = [
    'Pending',
    'Approved',
    'Rejected',
  ];

  @override
  Widget build(BuildContext context) {
    final filterProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: categories.map((category) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
              filterProvider.setSelectedCompanyAdjustmentTabTwo(category);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                    color: filterProvider.selectedCompanyAdjustmentTabTwo ==
                            category
                        ? blue3F9D
                        : Colors.grey,
                    width: 1),
                color:
                    filterProvider.selectedCompanyAdjustmentTabTwo == category
                        ? blue3F9D
                        : Colors.white,
              ),
              child: Center(
                child: Row(
                  children: [
                    Text(
                      category,
                      style: TextStyle(
                        color: filterProvider.selectedCompanyAdjustmentTabTwo ==
                                category
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                    filterProvider.selectedCompanyAdjustmentTabTwo == category
                        ? Container(
                            margin: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(15)),
                            padding: EdgeInsets.symmetric(
                                vertical: 3, horizontal: 8),
                            child: Center(
                              child: Text(
                                filterProvider.lostAdjustmentCount.toString(),
                                style: TextStyle(
                                    color: Colors.white, fontSize: 10),
                              ),
                            ),
                          )
                        : SizedBox()
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
