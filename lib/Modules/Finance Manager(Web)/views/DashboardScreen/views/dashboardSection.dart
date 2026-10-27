// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
// import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
// import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/homeScreen.dart';
// import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/saleAmountCard.dart';
// import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/statsGrids.dart';
// import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/tabFilterButton.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// import '../../../../../Constants/fontSize.dart';
// import '../../../../Branch Manager (web)/views/Accounts/DashboardScreen/widgets/amountCard.dart';
// import '../../../Controllers/finance_manager_controllers.dart';
//
// class Dashboardsection extends StatelessWidget {
//   const Dashboardsection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final dateProvider = Provider.of<DashboardScreenProvider>(context);
//     return Container(
//       height: double.infinity,
//       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.5),
//             spreadRadius: 1,
//             blurRadius: 2,
//             offset: Offset(0, 3), // changes position of shadow
//           ),
//         ],
//       ),
//       child: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.max,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 FilterButtons(),
//                 InkWell(
//                   onTap: () async {
//                     DateTime? pickedDate = await showDatePicker(
//                       context: context,
//                       initialDate: dateProvider.selectedDate,
//                       firstDate: DateTime(2000),
//                       lastDate: DateTime.now(),
//                     );
//                     if (pickedDate != null) {
//                       dateProvider.updateDate(pickedDate);
//                     }
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(30),
//                       border: Border.all(color: Colors.grey, width: 1),
//                       color: Colors.white,
//                     ),
//                     child: Center(
//                       child: Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             dateProvider.selectedDate == DateTime.now()
//                                 ? "Today"
//                                 : "${dateProvider.selectedDate.toLocal()}"
//                                     .split(' ')[0],
//                             style: TextStyle(fontSize: 16),
//                           ),
//                           SizedBox(width: 4),
//                           Container(
//                             height: 20,
//                             width: 2,
//                             color: grey,
//                           ),
//                           SizedBox(width: 4),
//                           Icon(
//                             Icons.calendar_month,
//                             size: 18,
//                             color: Colors.black,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//
//             Consumer<DashboardScreenProvider>(
//               builder: (context2,value23,child) {
//                 return Consumer<FinanaceManagerMainProvider>(
//                   builder: (context, provider, child) {
//                     if (provider.isRegionsLoading) {
//                       return CircularProgressIndicator();
//                     }
//
//                     return value23.selectedCity == 'All'?
//                     GridView.builder(
//                       shrinkWrap: true,
//                       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 5,
//                           mainAxisExtent: 85,
//                           crossAxisSpacing: 16,
//                           mainAxisSpacing: 12),
//                       itemCount: provider.regionsListForFM.length,
//                       itemBuilder: (context, index) {
//                         final region = provider.regionsListForFM[index];
//
//                         return FutureBuilder<double>(
//                           future: provider.getRegionTotalAmount(region.regionName),
//                           builder: (context, snapshot) {
//                             double amount = snapshot.data ?? 0.0;
//                             return AmountCard(
//                               title: region.regionName,
//                               amount: 'AED ${amount.toStringAsFixed(2)}',
//                             );
//                           },
//                         );
//                       },
//                     ):SizedBox();
//                   },
//                 );
//               }
//             ),
//             SizedBox(height: 16),
//
//             // Grid of Stat Cards
//             StatsGrid(),
//             SizedBox(height: 16),
//             // Row(
//             //   children: [
//             //     Expanded(
//             //       child: Divider(
//             //         color: grey5454,
//             //       ),
//             //     ),
//             //     Text_Widget(
//             //       text: '  Allocated Coupon Book  ',
//             //       fontSize: 13,
//             //       fontweight: wt600,
//             //     ),
//             //     Expanded(
//             //       child: const Divider(
//             //         height: 1,
//             //         color: grey5454,
//             //       ),
//             //     )
//             //   ],
//             // ),
//             // SizedBox(height: 16),
//             // CouponCardSection()
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// Widget buildCustomTabBarWithVacationFilter({
//   required List<String> tabs,
//   required Function(String) onTabChanged,
//   required bool isVacationActive,
//   required VoidCallback onVacationToggle,
// }) {
//   return Row(
//     children: [
//       Expanded(
//         child: CustomTabBarForFM(
//           tabs: tabs,
//           onTabChanged: onTabChanged,
//         ),
//       ),
//
//     ],
//   );
// }
//
//
// class CustomTabBarForFM extends StatelessWidget {
//   final List<String> tabs;
//   final Function(String) onTabChanged;
//   final String initialTab;
//
//   const CustomTabBarForFM({
//     super.key,
//     required this.tabs,
//     required this.onTabChanged,
//     this.initialTab = 'All',
//   });
//
//   BoxDecoration _buildContainerDecoration({
//     required BuildContext context,
//     required bool isSelected
//   }) {
//     return BoxDecoration(
//       color: isSelected ? blue3F9D : whiteFFFF,
//       border: Border.all(color: isSelected ? blue3F9D : grey9B9B),
//       borderRadius: BorderRadius.circular(30),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.1),
//           offset: const Offset(0, 1),
//           blurRadius: 3,
//           spreadRadius: -0.25,
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Consumer<FinanceManagerProvider>(
//       builder: (context, tabProvider, child) {
//         return SingleChildScrollView(
//           scrollDirection: Axis.horizontal,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: tabs.map((tab) {
//               bool isSelected = tabProvider.selectedTab == tab;
//               return GestureDetector(
//                 onTap: () {
//
//                   tabProvider.selectTab(tab);
//
//                   onTabChanged(tab);
//                 },
//                 child: Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 4),
//                   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                   decoration: _buildContainerDecoration(
//                       context: context,
//                       isSelected: isSelected
//                   ),
//                   child: Text_Widget(
//                     text: tab,
//                     fontSize: font14,
//                     fontweight: wt400,
//                     color: isSelected ? whiteFFFF : black0000,
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         );
//       },
//     );
//   }
// }
//
// class AmountCard extends StatelessWidget {
//   final String title;
//   final String amount;
//
//   AmountCard({required this.title, required this.amount});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.blue.withOpacity(0.1),
//             spreadRadius: 3,
//             blurRadius: 3,
//             offset: Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Text(title,
//               style:
//                   TextStyle(fontSize: 18, color: grey5454, fontWeight: wt400)),
//           Text(amount,
//               style: TextStyle(
//                   fontSize: 20, fontWeight: FontWeight.w600, color: black0000)),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/financeManagerMainProvider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/homeScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/saleAmountCard.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/statsGrids.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/tabFilterButton.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../Branch Manager (web)/views/Accounts/DashboardScreen/widgets/amountCard.dart';
import '../../../Controllers/financeManagerMainProvider.dart';
import '../../../Controllers/finance_manager_controllers.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/model/modelClass.dart';

class Dashboardsection extends StatefulWidget {
  const Dashboardsection({super.key});

  @override
  State<Dashboardsection> createState() => _DashboardsectionState();
}

class _DashboardsectionState extends State<Dashboardsection> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final finProvider =
          Provider.of<FinanaceManagerMainProvider>(context, listen: false);
      final dateProvider =
          Provider.of<DashboardScreenProvider>(context, listen: false);
      if (finProvider.regionTotalAmounts.isEmpty) {
        final start = dateProvider.startCreditHeadDate ?? DateTime.now();
        final end = dateProvider.endCreditHeadDate ?? start;
        final startOfDay = DateTime(start.year, start.month, start.day);
        final endOfDay =
            DateTime(end.year, end.month, end.day, 23, 59, 59);
        finProvider.fetchAllRegionsTotalAmounts(startOfDay, endDate: endOfDay);
      }
    });
  }

  Future<void> _showLoadingAndExecute(
      BuildContext context, Future<void> Function() action) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    const SizedBox(
                      width: 60,
                      height: 60,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo),
                      ),
                    ),
                    Image.asset(
                      'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                      width: 42,
                      height: 42,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  "Fetching Sales Data...",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Please wait while data is processing",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    // Yield control to let dialog mount and paint smoothly before heavy tasks
    await Future.delayed(const Duration(milliseconds: 100));

    try {
      await action();
    } catch (e) {
      debugPrint("Error during fetch operation: $e");
    } finally {
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateProvider = Provider.of<DashboardScreenProvider>(context);
    final value = Provider.of<FinanaceManagerMainProvider>(context, listen: false);

    // Future<void> _showDatePicker(bool isAllRegion) async {
    //   dynamic pickedValue;
    //
    //
    //   final startController = TextEditingController(
    //       text: dateProvider.startCreditHeadDate != null
    //           ? "${dateProvider.startCreditHeadDate!.day.toString().padLeft(2, '0')}/${dateProvider.startCreditHeadDate!.month.toString().padLeft(2, '0')}/${dateProvider.startCreditHeadDate!.year}"
    //           : "");
    //   final endController = TextEditingController(
    //       text: dateProvider.endCreditHeadDate != null
    //           ? "${dateProvider.endCreditHeadDate!.day.toString().padLeft(2, '0')}/${dateProvider.endCreditHeadDate!.month.toString().padLeft(2, '0')}/${dateProvider.endCreditHeadDate!.year}"
    //           : "");
    //
    //   await showDialog(
    //     barrierDismissible: false,
    //     context: context,
    //     builder: (dialogContext) {
    //       bool isManual = false;
    //       return StatefulBuilder(
    //         builder: (dialogCtx, setDialogState) {
    //           return AlertDialog(
    //             shape: RoundedRectangleBorder(
    //                 borderRadius: BorderRadius.circular(20)),
    //             title: Row(
    //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //               children: [
    //                 Text(
    //                   isManual ? "Enter Dates" : (isAllRegion ? "Select Date" : "Select Date Range"),
    //                   style: const TextStyle(
    //                       fontSize: 18, fontWeight: FontWeight.bold),
    //                 ),
    //                 if (!isAllRegion)
    //                   IconButton(
    //                     icon: Icon(
    //                         isManual ? Icons.calendar_today : Icons.edit,
    //                         color: Colors.blue),
    //                     onPressed: () =>
    //                         setDialogState(() => isManual = !isManual),
    //                   ),
    //               ],
    //             ),
    //             content: SizedBox(
    //               width: 320,
    //               height: 300,
    //               child: isManual
    //                   ? Column(
    //                       mainAxisSize: MainAxisSize.min,
    //                       children: [
    //                         const SizedBox(height: 20),
    //                         TextField(
    //                           controller: startController,
    //                           keyboardType: TextInputType.datetime,
    //                           inputFormatters: [t
    //                             FilteringTextInputFostarmatter.digitsOnly,
    //                             LengthLimitingTextInputFormatter(10),
    //                             SettlementDateInputFormatter(),
    //                           ],
    //                           decoration: InputDecoration(
    //                             labelText: "From Date (DD/MM/YYYY)",
    //                             hintText: "DD/MM/YYYY",
    //                             border: OutlineInputBorder(
    //                               borderRadius: BorderRadius.circular(12),
    //                             ),
    //                           ),
    //                         ),
    //                         const SizedBox(height: 20),
    //                         TextField(
    //                           controller: endController,
    //                           keyboardType: TextInputType.datetime,
    //                           inputFormatters: [
    //                             FilteringTextInputFormatter.digitsOnly,
    //                             LengthLimitingTextInputFormatter(10),
    //                             SettlementDateInputFormatter(),
    //                           ],
    //                           decoration: InputDecoration(
    //                             labelText: "To Date (DD/MM/YYYY)",
    //                             hintText: "DD/MM/YYYY",
    //                             border: OutlineInputBorder(
    //                               borderRadius: BorderRadius.circular(12),
    //                             ),
    //                           ),
    //                         ),
    //                       ],
    //                     )
    //                   :
    //               SfDateRangePicker(
    //                       selectionMode:
    //                       // isAllRegion ? DateRangePickerSelectionMode.single :
    //                       DateRangePickerSelectionMode.range,
    //                       initialSelectedRange:
    //                       isAllRegion ? null : (dateProvider.selectedMonthDate != null
    //                           ? PickerDateRange(
    //                         DateTime(dateProvider.selectedMonthDate!.year, dateProvider.selectedMonthDate!.month, 1),
    //                         DateTime(dateProvider.selectedMonthDate!.year, dateProvider.selectedMonthDate!.month + 1, 0),
    //                       )
    //                           :
    //                       (dateProvider.startCreditHeadDate != null && dateProvider.endCreditHeadDate != null
    //                           ? PickerDateRange(
    //                         dateProvider.startCreditHeadDate!,
    //                         dateProvider.endCreditHeadDate!,
    //                       )
    //                           : null)),
    //                       initialSelectedDate: isAllRegion ? dateProvider.startCreditHeadDate : null,
    //                       minDate: dateProvider.selectedMonthDate != null?DateTime(dateProvider.selectedMonthDate!.year, dateProvider.selectedMonthDate!.month, 1):DateTime(2020),
    //                       maxDate:dateProvider.selectedMonthDate != null?  DateTime(dateProvider.selectedMonthDate!.year, dateProvider.selectedMonthDate!.month + 1, 0): DateTime.now(),
    //                       onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
    //                         setDialogState(() {
    //                           pickedValue = args.value;
    //                         });
    //                       },
    //                     ),
    //             ),
    //             actions: [
    //               TextButton(
    //                 onPressed: () => Navigator.pop(dialogContext),
    //                 child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
    //               ),
    //               ElevatedButton(
    //                 onPressed: () {
    //                   if (isManual) {
    //                     try {
    //                       List<String> d1 = startController.text.split('/');
    //                       List<String> d2 = endController.text.split('/');
    //                       DateTime start = DateTime(
    //                           int.parse(d1[2]),
    //                           int.parse(d1[1]),
    //                           int.parse(d1[0]));
    //                       DateTime end = DateTime(
    //                           int.parse(d2[2]),
    //                           int.parse(d2[1]),
    //                           int.parse(d2[0]));
    //                       Navigator.pop(dialogContext);
    //
    //                       dateProvider.startCreditHeadDate = start;
    //                       dateProvider.endCreditHeadDate = end;
    //                       dateProvider.filterStartDate = start;
    //                       dateProvider.filterEndDate = end;
    //                     } catch (e) {
    //                       debugPrint("Invalid date format entered");
    //                     }
    //                   } else {
    //                     if (pickedValue != null) {
    //                       DateTime? selectedStart;
    //                       DateTime? selectedEnd;
    //
    //                       if (pickedValue is PickerDateRange) {
    //                         selectedStart = pickedValue.startDate;
    //                         selectedEnd = pickedValue.endDate ?? selectedStart;
    //                       } else if (pickedValue is DateTime) {
    //                         selectedStart = pickedValue;
    //                         selectedEnd = pickedValue;
    //                       }
    //
    //                       if (selectedStart != null) {
    //                         Navigator.pop(dialogContext);
    //
    //                         dateProvider.startCreditHeadDate = selectedStart;
    //                         dateProvider.endCreditHeadDate = selectedEnd;
    //                         dateProvider.filterStartDate = selectedStart;
    //                         dateProvider.filterEndDate = selectedEnd;
    //                       }
    //                     } else {
    //                       Navigator.pop(dialogContext);
    //                     }
    //                   }
    //                 },
    //                 child: const Text("OK"),
    //               )
    //             ],
    //           );
    //         },
    //       );
    //     },
    //   );
    // }
    Future<void> _showDatePicker(bool isAllRegion) async {
      dynamic pickedValue;

      final startController = TextEditingController(
        text: dateProvider.startCreditHeadDate != null
            ? "${dateProvider.startCreditHeadDate!.day.toString().padLeft(2, '0')}/${dateProvider.startCreditHeadDate!.month.toString().padLeft(2, '0')}/${dateProvider.startCreditHeadDate!.year}"
            : "",
      );

      final endController = TextEditingController(
        text: dateProvider.endCreditHeadDate != null
            ? "${dateProvider.endCreditHeadDate!.day.toString().padLeft(2, '0')}/${dateProvider.endCreditHeadDate!.month.toString().padLeft(2, '0')}/${dateProvider.endCreditHeadDate!.year}"
            : "",
      );

      await showDialog(
        barrierDismissible: false,
        context: context,
        builder: (dialogContext) {
          bool isManual = false;

          return StatefulBuilder(
            builder: (dialogCtx, setDialogState) {
              return AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isManual ? "Enter Dates" : "Select Date Range",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    IconButton(
                      icon: Icon(
                        isManual ? Icons.calendar_today : Icons.edit,
                        color: Colors.blue,
                      ),
                      onPressed: () {
                        setDialogState(() {
                          isManual = !isManual;
                        });
                      },
                    ),
                  ],
                ),

                content: SizedBox(
                  width: 320,
                  height: 300,
                  child: isManual
                      ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 20),

                      TextField(
                        controller: startController,
                        keyboardType: TextInputType.datetime,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                          SettlementDateInputFormatter(),
                        ],
                        decoration: InputDecoration(
                          labelText: "From Date (DD/MM/YYYY)",
                          hintText: "DD/MM/YYYY",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      TextField(
                        controller: endController,
                        keyboardType: TextInputType.datetime,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                          SettlementDateInputFormatter(),
                        ],
                        decoration: InputDecoration(
                          labelText: "To Date (DD/MM/YYYY)",
                          hintText: "DD/MM/YYYY",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  )
                      : SfDateRangePicker(
                    // ONLY MULTI-DATE / RANGE SELECTION
                    selectionMode: DateRangePickerSelectionMode.range,

                    initialSelectedRange:
                    dateProvider.startCreditHeadDate != null &&
                        dateProvider.endCreditHeadDate != null
                        ? PickerDateRange(
                      dateProvider.startCreditHeadDate!,
                      dateProvider.endCreditHeadDate!,
                    )
                        : null,

                    minDate: dateProvider.selectedMonthDate != null
                        ? DateTime(
                      dateProvider.selectedMonthDate!.year,
                      dateProvider.selectedMonthDate!.month,
                      1,
                    )
                        : DateTime(2020),

                    maxDate: dateProvider.selectedMonthDate != null
                        ? DateTime(
                      dateProvider.selectedMonthDate!.year,
                      dateProvider.selectedMonthDate!.month + 1,
                      0,
                    )
                        : DateTime.now(),

                    onSelectionChanged:
                        (DateRangePickerSelectionChangedArgs args) {
                      setDialogState(() {
                        // Only PickerDateRange is accepted
                        if (args.value is PickerDateRange) {
                          pickedValue = args.value;
                        }
                      });
                    },
                  ),
                ),

                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      if (isManual) {
                        try {
                          List<String> d1 = startController.text.split('/');
                          List<String> d2 = endController.text.split('/');

                          DateTime start = DateTime(
                            int.parse(d1[2]),
                            int.parse(d1[1]),
                            int.parse(d1[0]),
                          );

                          DateTime end = DateTime(
                            int.parse(d2[2]),
                            int.parse(d2[1]),
                            int.parse(d2[0]),
                          );

                          Navigator.pop(dialogContext);

                          dateProvider.setCreditHeadDateRange(
                            start: start,
                            end: end,
                          );
                        } catch (e) {
                          debugPrint("Invalid date format entered");
                        }
                      } else {
                        // ONLY RANGE SELECTION
                        if (pickedValue is PickerDateRange) {
                          final PickerDateRange range = pickedValue;

                          final DateTime? selectedStart = range.startDate;
                          final DateTime? selectedEnd =
                              range.endDate ?? range.startDate;

                          if (selectedStart != null && selectedEnd != null) {
                            Navigator.pop(dialogContext);

                            dateProvider.setCreditHeadDateRange(
                              start: selectedStart,
                              end: selectedEnd,
                            );
                          }
                        } else {
                          Navigator.pop(dialogContext);
                        }
                      }
                    },
                    child: const Text("OK"),
                  ),
                ],
              );
            },
          );
        },
      );
    }
    return Container(
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Consumer<FinanaceManagerMainProvider>(
              builder: (context, finProvider, child) {
                bool isAllRegion = finProvider.selectedRegionId == null || finProvider.selectedRegionId == "All";
                return Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                      InkWell(
                        onTap: () async {
                    await _showDatePicker(isAllRegion);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey, width: 1),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            dateProvider.startCreditHeadDate == null
                                ? "Today"
                                : dateProvider.endCreditHeadDate == null
                                ? "${DateFormat('dd MMM yyyy').format(dateProvider.startCreditHeadDate!)} - End Date"
                                : "${DateFormat('dd MMM yyyy').format(dateProvider.startCreditHeadDate!)} - ${DateFormat('dd MMM yyyy').format(dateProvider.endCreditHeadDate!)}",
                            style: const TextStyle(fontSize: 16),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            height: 20,
                            width: 2,
                            color: grey,
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.calendar_month,
                            size: 18,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: () async {
                    final start = dateProvider.startCreditHeadDate ?? DateTime.now();
                    final end = dateProvider.endCreditHeadDate ?? start;
                    final startOfDay = DateTime(start.year, start.month, start.day);
                    final endOfDay = DateTime(end.year, end.month, end.day, 23, 59, 59);

                    await _showLoadingAndExecute(context, () async {
                      if (value.selectedRegionId == null ||
                          value.selectedRegionId == "All") {
                        await Future.wait([
                          value.fetchAllSalesCountAndAmounts(
                            startOfDay,
                            endOfDay,
                          ),
                          value.fetchAllRegionsTotalAmounts(
                            startOfDay,
                            endDate: endOfDay,
                          ),
                        ]);
                      } else {
                        await value.fetchAllSalesCountAndAmountsRegionWise(
                          startOfDay,
                          endOfDay,
                          value.selectedRegionId!,
                        );

                        double selectedRegionAmount = await value.getRegionTotalAmount(
                          value.selectedRegionName!,
                          startOfDay,
                          endDate: end,
                        );
                        value.totalSaleAmount = selectedRegionAmount;
                        value.notifyListeners();
                      }
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey, width: 1),
                      color: Colors.indigo,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(
                            Icons.search,
                            size: 18,
                            color: Colors.white,
                          ),
                          SizedBox(width: 4),
                          Text(
                            "Search",
                            style: TextStyle(fontSize: 16,color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: () async {
                    dateProvider.resetCreditHeadDates();

                    await value.setSelectedRegion("All", "All");
                    Provider.of<FinanceManagerProvider>(context, listen: false).resetTabToAll();

                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

                    await _showLoadingAndExecute(context, () async {
                      await Future.wait([
                        value.fetchAllSalesCountAndAmounts(firstDate, endDate),
                        value.fetchAllRegionsTotalAmounts(firstDate, endDate: endDate),
                      ]);
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          offset: const Offset(0, 4),
                          blurRadius: 8,
                          spreadRadius: -2,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.refresh,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
            Consumer<FinanaceManagerMainProvider>(
              builder: (context, value1, child) {
                if (value1.isRegionsLoading) {  
                  return Center(
                    child: CircularProgressIndicator(
                      // strokeWidth: 3.0,
                      // valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                  );
                }

                return Row(
                  children: [
                    Expanded(
                      child: buildCustomTabBarWithVacationFilter(
                        tabs: value1.regionsListForFM.isEmpty
                            ? ['All']
                            : ['All', ...value1.regionsListForFM.map((region) => region.regionName).toList()],
                        onTabChanged: (String selectedRegion) async {
                          Future.delayed(Duration.zero, () async {
                            String regionId = "All";

                            if (selectedRegion != "All") {
                              final selectedRegionModel = value1.regionsListForFM.firstWhere(
                                    (region) => region.regionName == selectedRegion,
                                orElse: () => RegionModelForFc("", "", false),
                              );
                              regionId = selectedRegionModel.regionId;
                            }

                            value1.setSelectedRegion(regionId, selectedRegion);

                            DateTime start = dateProvider.startCreditHeadDate ?? DateTime.now();
                            DateTime end = dateProvider.endCreditHeadDate ?? start;

                            DateTime firstDate = DateTime(start.year, start.month, start.day, 0, 0, 0);
                            DateTime endDate = DateTime(end.year, end.month, end.day, 23, 59, 59);

                            await _showLoadingAndExecute(context, () async {
                              if (regionId == "All") {
                                await Future.wait([
                                  value1.fetchAllSalesCountAndAmounts(
                                    firstDate,
                                    endDate,
                                  ),
                                  value1.fetchAllRegionsTotalAmounts(
                                    firstDate,
                                    endDate: endDate,
                                  ),
                                ]);
                              } else {
                                await value1.fetchAllSalesCountAndAmountsRegionWise(
                                  firstDate,
                                  endDate,
                                  regionId,
                                );

                                double selectedRegionAmount =
                                await value1.getRegionTotalAmount(
                                  selectedRegion,
                                  firstDate,
                                  endDate: endDate,
                                );

                                value1.totalSaleAmount = selectedRegionAmount;
                                value1.safeNotifyListeners();
                              }
                            });

                            print("Selected Region: $selectedRegion, ID: $regionId");
                          });
                        },
                        isVacationActive: false,
                        onVacationToggle: () {},
                      ),
                    ),
                    if (value1.selectedRegionId != null && value1.selectedRegionId != "All") ...[
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {

                              value1.downloadFinanceManagerHomeDetailsExcel(context);
                            },
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    offset: Offset(0, 4),
                                    blurRadius: 8,
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: Center(
                                  child: value1.isExcelLoadingFM
                                      ? const Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Image.asset(
                                          "assets/images/vscode-icons_file-type-excel.png",
                                          scale: 4,
                                        )),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          const Text('total sales')
                        ],
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              value1.downloadFinanceManagerSaleByCashSheetExcel(context);
                            },
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    offset: Offset(0, 4),
                                    blurRadius: 8,
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: Center(
                                  child: value1.isCashSheetExcelLoadingFM
                                      ? const Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Image.asset(
                                          "assets/images/vscode-icons_file-type-excel.png",
                                          scale: 4,
                                        )),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          const Text('cash sheet')
                        ],
                      ),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            Consumer<FinanaceManagerMainProvider>(
              builder: (context, provider, child) {
                if (provider.isRegionsLoading || (provider.isRegionAmountsLoading && provider.regionTotalAmounts.isEmpty)) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return (provider.selectedRegionName == null || provider.selectedRegionName == 'All')
                    ? GridView.builder(
                        shrinkWrap: true,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 5,
                            mainAxisExtent: 85,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 12),
                        itemCount: provider.regionsListForFM.length,
                        itemBuilder: (context, index) {
                          final region = provider.regionsListForFM[index];
                          final amount = provider.regionTotalAmounts[region.regionName] ?? 0.0;
                          return AmountCard(
                            title: region.regionName,
                            amount: 'AED ${amount.toStringAsFixed(4)}',
                          );
                        },
                      )
                    : Container(
                        child: AmountCard(
                          title: provider.selectedRegionName!,
                          amount: 'AED ${provider.totalSaleAmount?.toStringAsFixed(4) ?? "0.00"}',
                        ),
                      );
              },
            ),
            const SizedBox(height: 16),
            Consumer<FinanaceManagerMainProvider>(
              builder: (context, fmProvider, child) {
                return StatsGrid(
                  fromWhere: 'FM',
                  selectedDate: dateProvider.startCreditHeadDate ?? DateTime.now(),
                  endDate: dateProvider.endCreditHeadDate,
                  selectedRegionId: fmProvider.selectedRegionId ?? "All",
                  selectedRegionName: fmProvider.selectedRegionName??'All',
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
class DashboardsectionGM extends StatelessWidget {
  const DashboardsectionGM({super.key});

  @override
  Widget build(BuildContext context) {
    final dateProvider = Provider.of<DashboardScreenProvider>(context);
    final value = Provider.of<FinanaceManagerMainProvider>(context);

    Future<void> _showLoadingAndExecute(
        BuildContext context, Future<void> Function() action) async {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) {
          return Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      const SizedBox(
                        width: 60,
                        height: 60,
                        child: CircularProgressIndicator(
                          strokeWidth: 3,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo),
                        ),
                      ),
                      Image.asset(
                        'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                        width: 42,
                        height: 42,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Fetching Sales Data...",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Please wait while data is processing",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );

      // Yield control to let dialog mount and paint smoothly before heavy tasks
      await Future.delayed(const Duration(milliseconds: 100));

      try {
        await action();
      } catch (e) {
        debugPrint("Error during fetch operation: $e");
      } finally {
        if (context.mounted) {
          Navigator.of(context).pop();
        }
      }
    }

    return Container(
      height: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  // onTap: () async {
                  //   DateTime? pickedDate = await showDatePicker(
                  //     context: context,
                  //     initialDate: dateProvider.selectedDate,
                  //     firstDate: DateTime(2000),
                  //     lastDate: DateTime.now(),
                  //   );
                  //   if (pickedDate != null) {
                  //     dateProvider.updateDate(pickedDate);
                  //     final financeProvider = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
                  //
                  //     DateTime endOfDay = pickedDate.add(Duration(days: 1)).subtract(Duration(seconds: 1));
                  //     await financeProvider.fetchAllSalesCountAndAmounts(pickedDate, endOfDay);
                  //
                  //   }
                  // },
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: dateProvider.selectedDate,
                      firstDate: DateTime(2000),
                      lastDate: DateTime.now(),
                    );

                    if (pickedDate != null) {
                      dateProvider.updateDate(pickedDate);
                      final financeProvider = Provider.of<FinanaceManagerMainProvider>(context, listen: false);
                      final dashboardProvider = Provider.of<DashboardScreenProvider>(context, listen: false);

                      DateTime endOfDay = pickedDate.add(Duration(days: 1)).subtract(Duration(seconds: 1));

                      await _showLoadingAndExecute(context, () async {
                        if (financeProvider.selectedRegionId == null ||
                            financeProvider.selectedRegionId == "All") {
                          await Future.wait([
                            financeProvider.fetchAllSalesCountAndAmounts(pickedDate, endOfDay),
                            financeProvider.fetchAllRegionsTotalAmounts(pickedDate, endDate: endOfDay),
                          ]);
                        } else {
                          await financeProvider.fetchAllSalesCountAndAmountsRegionWise(
                            pickedDate,
                            endOfDay,
                            financeProvider.selectedRegionId!,
                          );
                        }
                      });
                    }
                  },

                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.grey, width: 1),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            dateProvider.selectedDate == DateTime.now()
                                ? "Today"
                                : "${dateProvider.selectedDate.toLocal()}"
                                .split(' ')[0],
                            style: TextStyle(fontSize: 16),
                          ),
                          SizedBox(width: 4),
                          Container(
                            height: 20,
                            width: 2,
                            color: grey,
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.calendar_month,
                            size: 18,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Consumer<FinanaceManagerMainProvider>(
              builder: (context, value1, child) {
                if (value1.isRegionsLoading) {
                  return Center(
                    child: CircularProgressIndicator(
                      // strokeWidth: 3.0,
                      // valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                  );
                }

                return Row(
                  children: [
                    Expanded(
                      child: buildCustomTabBarWithVacationFilter(
                        tabs: value1.regionsListForFM.isEmpty
                            ? ['All']
                            : ['All', ...value1.regionsListForFM.map((region) => region.regionName).toList()],
                        onTabChanged: (String selectedRegion) async {
                          print("DEBUG >>> Tab tapped: $selectedRegion");
                          String regionId = "All";

                          if (selectedRegion != "All") {
                            final selectedRegionModel = value1.regionsListForFM.firstWhere(
                                  (region) => region.regionName == selectedRegion,
                              orElse: () => RegionModelForFc("", "", false),
                            );
                            regionId = selectedRegionModel.regionId;
                            print("DEBUG >>> Matched regionId: $regionId");
                          }

                          value.setSelectedRegion(regionId, selectedRegion);
                          print("DEBUG >>> value1.selectedRegionId after set: ${value1.selectedRegionId}");   // 3
                          DateTime day = dateProvider.selectedDate;
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                          
                          await _showLoadingAndExecute(context, () async {
                            if (regionId == "All") {
                              await Future.wait([
                                value1.fetchAllSalesCountAndAmounts(
                                    firstDate, endDate
                                ),
                                value1.fetchAllRegionsTotalAmounts(
                                    firstDate, endDate: endDate
                                ),
                              ]);
                            } else {
                              await value1.fetchAllSalesCountAndAmountsRegionWise(
                                  firstDate, endDate, regionId
                              );
                              double selectedRegionAmount =
                              await value1.getRegionTotalAmount(selectedRegion, firstDate);

                              value1.totalSaleAmount = selectedRegionAmount;
                              value1.notifyListeners();
                            }
                          });
                          print("Selected Region: $selectedRegion, ID: $regionId");
                        },
                        isVacationActive: false,
                        onVacationToggle: () {},
                      ),
                    ),
                    if (value1.selectedRegionId != null && value1.selectedRegionId != "All") ...[
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              value1.downloadGeneralManagerHomeDetailsExcel(context);
                            },
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    offset: Offset(0, 4),
                                    blurRadius: 8,
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: Center(
                                  child: value1.isExcelLoadingFM
                                      ? const Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Image.asset(
                                          "assets/images/vscode-icons_file-type-excel.png",
                                          scale: 4,
                                        )),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          const Text('total sales')
                        ],
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              value1.downloadGeneralManagerSaleByCashSheetExcel(context);
                            },
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    offset: Offset(0, 4),
                                    blurRadius: 8,
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: Center(
                                  child: value1.isCashSheetExcelLoadingFM
                                      ? const Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Image.asset(
                                          "assets/images/vscode-icons_file-type-excel.png",
                                          scale: 4,
                                        )),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          const Text('cash sheet')
                        ],
                      ),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            Consumer<FinanaceManagerMainProvider>(
              builder: (context, provider, child) {
                if (provider.isRegionsLoading || (provider.isRegionAmountsLoading && provider.regionTotalAmounts.isEmpty)) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                return (provider.selectedRegionName == null || provider.selectedRegionName == 'All')
                    ? GridView.builder(
                        shrinkWrap: true,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 5,
                            mainAxisExtent: 85,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 12),
                        itemCount: provider.regionsListForFM.length,
                        itemBuilder: (context, index) {
                          final region = provider.regionsListForFM[index];
                          final amount = provider.regionTotalAmounts[region.regionName] ?? 0.0;
                          return AmountCard(
                            title: region.regionName,
                            amount: 'AED ${amount.toStringAsFixed(2)}',
                          );
                        },
                      )
                    : Container(
                        child: AmountCard(
                          title: provider.selectedRegionName!,
                          amount: 'AED ${provider.totalSaleAmount?.toStringAsFixed(2) ?? "0.00"}',
                        ),
                      );
              },
            ),
            const SizedBox(height: 16),
            Consumer<FinanaceManagerMainProvider>(
              builder: (context, fmProvider, child) {
                return StatsGrid(
                  fromWhere: 'GM',
                  selectedDate: dateProvider.selectedDate,
                  selectedRegionId: fmProvider.selectedRegionId ?? "All",
                  selectedRegionName: fmProvider.selectedRegionName??'All',
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

Widget buildCustomTabBarWithVacationFilter({
  required List<String> tabs,
  required Function(String) onTabChanged,
  required bool isVacationActive,
  required VoidCallback onVacationToggle,
}) {
  return Row(
    children: [
      Expanded(
        child: CustomTabBarForFM(
          tabs: tabs,
          onTabChanged: onTabChanged,
        ),
      ),

    ],
  );
}

class CustomTabBarForFM extends StatelessWidget {
  final List<String> tabs;
  final Function(String) onTabChanged;
  final String initialTab;

  const CustomTabBarForFM({
    super.key,
    required this.tabs,
    required this.onTabChanged,
    this.initialTab = 'All',
  });

  BoxDecoration _buildContainerDecoration({
    required BuildContext context,
    required bool isSelected
  }) {
    return BoxDecoration(
      color: isSelected ? blue3F9D : whiteFFFF,
      border: Border.all(color: isSelected ? blue3F9D : grey9B9B),
      borderRadius: BorderRadius.circular(30),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          offset: const Offset(0, 1),
          blurRadius: 3,
          spreadRadius: -0.25,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FinanceManagerProvider>(
      builder: (context, tabProvider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: tabs.map((tab) {
              bool isSelected = tabProvider.selectedTab == tab;
              return GestureDetector(
                onTap: () {
                  tabProvider.selectTab(tab);
                  onTabChanged(tab);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: _buildContainerDecoration(
                      context: context,
                      isSelected: isSelected
                  ),
                  child: Text_Widget(
                    text: tab,
                    fontSize: font14,
                    fontweight: wt400,
                    color: isSelected ? whiteFFFF : black0000,
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
class AmountCard extends StatelessWidget {
  final String title;
  final String amount;

  AmountCard({required this.title, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Container(

      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            spreadRadius: 3,
            blurRadius: 3,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Text(
              title,
              style: TextStyle(fontSize: 16, color: grey5454, fontWeight: wt400),
              maxLines: 1,
            ),
          ),

          const SizedBox(height: 4),

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              amount,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: black0000,
              ),
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}

/// Auto-inserts slashes for DD/MM/YYYY date input format.
class SettlementDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Strip all slashes to get raw digits only
    String digits = newValue.text.replaceAll('/', '');

    // Limit to 8 digits (DDMMYYYY)
    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    // Build formatted string with auto slashes at positions 2 and 4
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) buffer.write('/');
      buffer.write(digits[i]);
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
