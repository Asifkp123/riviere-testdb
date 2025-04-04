import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'assignedToCc_PendingTask_BM.dart';
import 'callBack_PendingTask_BM.dart';
import 'cancelledOrder_PendingTask_BM.dart';

class PendingTaskScreenCRMBM extends StatelessWidget {
  const PendingTaskScreenCRMBM({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: whiteEBEB)),
            child: Row(
              children: [
                InkWell(
                  onTap: () => provider.backToPreviousScreen(),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: whiteFFFF,
                        border: Border.all(color: greyF4F5),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: whiteEBEB.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(
                                1, 1), // Changes position of shadow
                          ),
                        ]),
                    child: const Icon(
                      CupertinoIcons.back,
                      size: 25,
                      color: black0000,
                    ),
                  ),
                ),
                sizedBoxWT25,
                Text_Widget(
                  text: 'Pending Task',
                  fontSize: font18,
                  fontweight: wt500,
                  color: black0000,
                )
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: whiteEBEB)),
            child: Consumer<MainProvider>(builder: (context, value, child) {
              return Column(
                children: [
                  Row(
                    children: [
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.fromDatePendingTask(context);
                                    },
                                    icon: const Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                const SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedPendingTaskFromDate !=
                                          null
                                      ? "${value.selectedPendingTaskFromDate!.day} - ${value.selectedPendingTaskFromDate!.month} - ${value.selectedPendingTaskFromDate!.year}"
                                      : "From date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.toDatePendingtask(context);
                                    },
                                    icon: const Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                const SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedPendingTaskToDate != null
                                      ? "${value.selectedPendingTaskToDate!.day} - ${value.selectedPendingTaskToDate!.month} - ${value.selectedPendingTaskToDate!.year}"
                                      : "To date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.weekFromDatePendingTask(context);
                                    },
                                    icon: const Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                const SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedPendingStartDate !=
                                              null &&
                                          value.selectedPendingEndDate != null
                                      ? "${value.selectedPendingStartDate!.day} - ${value.selectedPendingStartDate!.month} - ${value.selectedPendingStartDate!.year}  to  ${value.selectedPendingEndDate!.day} - ${value.selectedPendingEndDate!.month} - ${value.selectedPendingEndDate!.year}"
                                      : "Week date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.monthDatePendingTask(context);
                                    },
                                    icon: const Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                const SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedPendingMonthDate != null
                                      ? "${value.getPendingMonthStartDate().day} - ${value.getPendingMonthStartDate().month} - ${value.getPendingMonthStartDate().year}  to   ${value.getPendingMonthEndDate().day} - ${value.getPendingMonthEndDate().month} - ${value.getPendingMonthEndDate().year}"
                                      : "Month date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT150,
                      Expanded(
                          child: Container(
                        height: 37.8,
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(color: grey9B9B),
                            boxShadow: [
                              BoxShadow(
                                color: grey9B9B.withOpacity(0.3),
                                spreadRadius: 0,
                                blurRadius: 1,
                                offset: const Offset(
                                    1, 3), // Changes position of shadow
                              ),
                            ]),
                        child: const DropDownButton_Widget(
                          height: 35,
                          items: [
                            '102',
                            '104',
                            '106',
                            '206',
                          ],
                          label: 'Select Route',
                          textColor: black0000,
                        ),
                      )),
                      sizedBoxWT12,
                      Expanded(
                        child: Container(
                          width: 154,
                          padding: const EdgeInsets.symmetric(
                            vertical: 9.5,
                          ),
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: blue3F9D, // Background color
                            borderRadius:
                                BorderRadius.circular(28), // Rounded corners
                            boxShadow: const [
                              BoxShadow(
                                color: greyDADA,
                                blurRadius: 1,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.search_outlined,
                                  color: whiteFFFF), // Location icon
                              const SizedBox(width: 8),
                              Text_Widget(
                                text: 'Search',
                                fontSize: font14,
                                color: whiteFFFF,
                              )
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT12,
                      CircleAvatar(
                        backgroundColor: blue3F9D,
                        radius: 22,
                        child: IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              CupertinoIcons.restart,
                              color: whiteFFFF,
                            )),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Consumer<MainProvider>(
                        builder: (context, value, child) {
                      return Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 37.8,
                              decoration: BoxDecoration(
                                  color: transparent,
                                  borderRadius: BorderRadius.circular(25),
                                  boxShadow: [
                                    BoxShadow(
                                      color: grey9B9B.withOpacity(0.3),
                                      spreadRadius: 0,
                                      blurRadius: 1,
                                      offset: const Offset(
                                          1, 3), // Changes position of shadow
                                    ),
                                  ]),
                              child: const SearchBar_Widget(
                                borderColor: grey9B9B,
                                borderRadius: 25,
                                label: 'Search Customer Name , Id',
                                length: 524,
                              ),
                            ),
                          ),
                          sizedBoxWT40,
                          PendingTaskButtons(),
                        ],
                      );
                    }),
                  ),
                  value.currentPendingTaskTab == 'Call Back'
                      ? CallBackPendingTaskBm()
                      : value.currentPendingTaskTab == 'Assigned to CC'
                          ? AssignedToCcPendingTaskBm()
                          : CallBackPendingTaskBm()
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}

class PendingTaskButtons extends StatelessWidget {
  PendingTaskButtons({
    Key? key,
  }) : super(key: key);
  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.call_outlined, 'label': 'Call Back'},
    {'icon': Icons.headset_mic_outlined, 'label': 'Assigned to CC'},
    {'icon': Icons.cancel_outlined, 'label': 'Cancelled Orders'},
  ];

  //List tabTitle=['Call Back','Assigned to CC','Cancelled Orders'];
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Consumer<MainProvider>(builder: (context, value, child) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: categories.map((category) {
          final isSelected = value.currentPendingTaskTab == category['label'];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(
              onTap: () {
                value.updatePendingTaskTab(category['label']);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                decoration: BoxDecoration(
                  boxShadow: const [
                    BoxShadow(
                      color: whiteEBEB,
                      spreadRadius: 0.5,
                      blurRadius: 1,
                      offset: Offset(1, 1),
                    )
                  ],
                  borderRadius: BorderRadius.circular(width / 20),
                  color: isSelected ? blue8ED0 : Colors.white,
                ),
                child: Center(
                  child: Row(
                    children: [
                      Icon(
                        category["icon"],
                        size: 17,
                        color: isSelected ? whiteFFFF : grey5454,
                      ),
                      SizedBox(width: width / 192),
                      Text_Widget(
                        text: category["label"],
                        fontSize: 14,
                        color: isSelected ? whiteFFFF : grey5454,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      );
    });
  }
}
