import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/backup.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/cancel_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/extra_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/lost_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/new_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/return_service_agreement_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/widgets/serviceAgrementScreenTabBar.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/ServiceAgrementProvider.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Controllers/pendingTasksProvider.dart';

//
// class ServiceAgremenScreen extends StatelessWidget {
//   String fromWhere;
//    ServiceAgremenScreen({super.key,required this.fromWhere});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     final servicePro = Provider.of<ServiceAgreementProvider>(context);
//
//     final paginationProvider = Provider.of<PaginationScreenProvider>(context);
//     final homePro = Provider.of<HomeScreenProvider>(context);
//     final carePro = Provider.of<CustomerCareWebMainProvider>(context);
//
//     return Scaffold(
//       backgroundColor: whiteF7F7,
//       body: Column(
//         children: [
//           Container(
//             height: height / 10,
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             decoration: BoxDecoration(
//                 color: whiteFFFF, borderRadius: BorderRadius.circular(30)),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     InkWell(
//                         onTap: () {
//                           back(context);
//                         },
//                         child: const Icon(
//                           Icons.arrow_back_ios_new,
//                           color: grey4F4F,
//                           size: 15,
//                         )),
//                     const SizedBox(width: 10),
//                     const Text_Widget(
//                       text: "Service Agreement",
//                       fontSize: 14,
//                       fontweight: FontWeight.w600,
//                       color: black1111,
//                     ),
//                     const SizedBox(width: 10),
//                     // const Column(
//                     //   children: [
//                     //     Text_Widget(
//                     //       text: "Name",
//                     //       fontSize: 14,
//                     //       fontweight: FontWeight.w500,
//                     //       color: Colors.black26,
//                     //     ),Text_Widget(
//                     //       text: "Customer",
//                     //       fontSize: 14,
//                     //       fontweight: FontWeight.w400,
//                     //       color: black1111,
//                     //     ),
//                     //
//                     //   ],
//                     // ),
//                     // const SizedBox(width: 10),
//                     // const Column(
//                     //   children: [
//                     //     Text_Widget(
//                     //       text: "Region",
//                     //       fontSize: 14,
//                     //       fontweight: FontWeight.w500,
//                     //       color: Colors.grey,
//                     //     ),Text_Widget(
//                     //       text: "Customer",
//                     //       fontSize: 14,
//                     //       fontweight: FontWeight.w400,
//                     //       color: Colors.black26,
//                     //     )
//                     //
//                     //   ],
//                     // ),
//                     // const SizedBox(width: 10),
//                     // Column(
//                     //   children: [
//                     //     Text_Widget(
//                     //       text: "Route",
//                     //       fontSize: 14,
//                     //       fontweight: FontWeight.w500,
//                     //       color: Colors.grey,
//                     //     ),Text_Widget(
//                     //       text: "Customer",
//                     //       fontSize: 14,
//                     //       fontweight: FontWeight.w400,
//                     //       color: Colors.black45,
//                     //     ),
//                     //
//                     //   ],
//                     // ),
//                     // const SizedBox(width: 10,),
//                     // IconDropDown(fromWhere: fromWhere,),
//                     const SizedBox(width: 5,),
//                     Consumer<ActivityLogsProvider>(
//                       builder: (context, provider, child) {
//                         if (provider.dateRanges.isNotEmpty &&
//                             !provider.dateRanges.contains(provider.selectedWeek)) {
//                           WidgetsBinding.instance.addPostFrameCallback((_) {
//                             provider.selectCusWeekDate(provider.dateRanges.first);
//                           });
//                         }
//                         if (!["Select Month", "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
//                             .contains(provider.selectedMonth)) {
//                           WidgetsBinding.instance.addPostFrameCallback((_) {
//                             provider.selectMonth("Select Month");
//                           });
//                         }
//
//                         return Row(
//                           children: [
//                             // Search TextField
//                             sizedBoxWT5,
//                             Consumer<PendingTasksProvider>(
//                                 builder: (context,pendPro,child) {
//                                   return Row(
//                                     children: [
//                                       GestureDetector(
//                                         onTap: () {
//                                           showDialog(
//                                             context: context,
//                                             builder: (context) => AlertDialog(
//                                               title: const Text(" Date "),
//                                               content: SizedBox(
//                                                 height: 300,
//                                                 width: 300,
//                                                 child: SfDateRangePicker(
//                                                   selectionMode: DateRangePickerSelectionMode.range,
//                                                   onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
//                                                     if (args.value is PickerDateRange) {
//                                                       pendPro.setActivityAllDate(args);
//                                                     }
//                                                   },
//                                                   initialSelectedRange: PickerDateRange(pendPro.fromDate, pendPro.toDate),
//                                                 ),
//                                               ),
//                                               actions: [
//                                                 TextButton(
//                                                   onPressed: () => Navigator.pop(context),
//                                                   child: const Text("OK"),
//                                                 ),
//                                                 TextButton(
//                                                   onPressed: () {
//                                                     pendPro.setActivityAllDateClear();
//                                                   },
//                                                   child: const Text("Clear"),
//                                                 ),
//                                               ],
//                                             ),
//                                           );
//                                         },
//                                         child: Container(
//                                           height: 40,
//                                           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//                                           decoration: BoxDecoration(
//                                             border: Border.all(color: Colors.grey.shade600),
//                                             borderRadius: BorderRadius.circular(30),
//                                           ),
//                                           child: Row(
//                                             children: [
//                                               const Icon(Icons.calendar_month, size: 16, color: Colors.black26),
//                                               const SizedBox(width: 5),
//                                               Text(
//                                                 pendPro.fromDate != null && pendPro.toDate != null
//                                                     ? "${pendPro.fromDate!.day}/${pendPro.fromDate!.month}/${pendPro.fromDate!.year} - ${pendPro.toDate!.day}/${pendPro.toDate!.month}/${pendPro.toDate!.year}"
//                                                     : " Date ",
//                                                 style: TextStyle(
//                                                   fontSize: 14,
//                                                   color: pendPro.fromDate != null && pendPro.toDate != null ? Colors.black : Colors.black,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   );
//                                 }
//                             ),
//                             sizedBoxWT5,
//                             // Week Dropdown
//                             Consumer<ServiceAgreementProvider>(
//                                 builder: (context, cu, _) {
//                                   return Consumer<ServiceAgreementProvider>(
//                                       builder: (context, val, child) {
//                                         return Container(
//                                           width: width / 9.3,
//                                           height: height / 17,
//                                           decoration: BoxDecoration(
//                                             color: Colors.white,
//                                             borderRadius: BorderRadius.circular(30),
//                                             border: Border.all(color: Colors.grey),
//                                             boxShadow: [
//                                               BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                                               BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                                             ],
//                                           ),
//                                           child:  Padding(
//                                             padding: const EdgeInsets.symmetric(horizontal: 10),
//                                             child: Center(
//                                               child: Consumer<ServiceAgreementProvider>(
//                                                 builder:
//                                                     (context, dropdownState, child) {
//                                                   if (dropdownState.dateRanges.isNotEmpty &&
//                                                       !dropdownState.dateRanges.contains(dropdownState.selectedWeek)) {
//                                                     dropdownState.selectCusWeekDate(dropdownState.dateRanges.first);
//                                                   }
//                                                   return DropdownButtonHideUnderline(
//                                                     child: DropdownButton2<dynamic>(
//                                                       iconStyleData: IconStyleData(
//                                                         icon: Icon(
//                                                           Icons
//                                                               .keyboard_arrow_down_outlined,
//                                                           color: cl000000,
//                                                           size: width / 123.42857,
//                                                         ),
//                                                       ),
//                                                       isExpanded: true,
//                                                       items: dropdownState.dateRanges
//                                                           .map((item) {
//                                                         return DropdownMenuItem(
//                                                           value: item,
//                                                           child: Column(
//                                                             mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .spaceBetween,
//                                                             crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .start,
//                                                             children: [
//                                                               Text(
//                                                                 item,
//                                                                 style: TextStyle(
//                                                                   fontSize: width / 125,
//                                                                   color: cl000000,
//                                                                 ),
//                                                               ),
//                                                               const Divider(
//                                                                 color: clF2F2F2,
//                                                                 thickness: 1,
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         );
//                                                       }).toList(),
//                                                       value: dropdownState.selectedWeek,
//                                                       onChanged: (value) {
//                                                         dropdownState.selectCusWeekDate(value);
//                                                         dropdownState.weekClear();
//                                                       },
//                                                       buttonStyleData: ButtonStyleData(
//                                                         // height: height / 18,
//                                                         width: width / 8,
//                                                       ),
//                                                       dropdownStyleData:
//                                                       DropdownStyleData(
//                                                         maxHeight: height / 3,
//                                                       ),
//                                                       menuItemStyleData:
//                                                       MenuItemStyleData(
//                                                         height: height / 12,
//                                                       ),
//                                                       selectedItemBuilder:
//                                                           (BuildContext context) {
//                                                         return dropdownState.dateRanges
//                                                             .map((item) {
//                                                           return Container(
//                                                             // height: height /
//                                                             //     18,
//                                                             // Ensuring the selected item text height matches
//                                                             alignment:
//                                                             Alignment.centerLeft,
//                                                             child: Text(
//                                                               item,
//                                                               style:
//                                                               GoogleFonts.poppins(
//                                                                 color: dropdownState
//                                                                     .selectedWeek ==
//                                                                     "Select Week"
//                                                                     ? clB4B4B4
//                                                                     : cl000000,
//                                                                 fontWeight:
//                                                                 FontWeight.w500,
//                                                                 fontSize: width / 125,
//                                                               ),
//                                                             ),
//                                                           );
//                                                         }).toList();
//                                                       },
//                                                       onMenuStateChange: (isOpen) {
//                                                         if (!isOpen) {}
//                                                       },
//                                                     ),
//                                                   );
//                                                 },
//                                               ),
//                                             ),
//                                           ),
//                                         );
//                                       });
//                                 }),
//
//                             const SizedBox(width: 5),
//
//                             Consumer<ServiceAgreementProvider>(
//                                 builder: (context, cu, _) {
//                                   return Consumer<ServiceAgreementProvider>(
//                                       builder: (context, val, child) {
//                                         return  Container(
//                                             width: width / 9.3,
//                                             height: height / 17,
//                                             decoration: BoxDecoration(
//                                               color: Colors.white,
//                                               borderRadius: BorderRadius.circular(30),
//                                               border: Border.all(color: Colors.grey),
//                                               boxShadow: [
//                                                 BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
//                                                 BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
//                                               ],
//                                             ),
//                                             child:  Padding(
//                                               padding: const EdgeInsets.symmetric(horizontal: 10),
//                                               child: Center(
//                                                 child:Consumer<ServiceAgreementProvider>(
//                                                   builder:
//                                                       (context, dropdownState, child) {
//                                                     List<String> months = [
//                                                       "Select Month",
//                                                       "January",
//                                                       "February",
//                                                       "March",
//                                                       "April",
//                                                       "May",
//                                                       "June",
//                                                       "July",
//                                                       "August",
//                                                       "September",
//                                                       "October",
//                                                       "November",
//                                                       "December"
//                                                     ];
//                                                     if (months.isNotEmpty &&
//                                                         !months.contains(dropdownState
//                                                             .selectedMonth)) {
//                                                       dropdownState
//                                                           .selectMonth(months.first);
//                                                     }
//                                                     return DropdownButtonHideUnderline(
//                                                       child: DropdownButton2<dynamic>(
//                                                         iconStyleData: IconStyleData(
//                                                           icon: Icon(
//                                                             Icons
//                                                                 .keyboard_arrow_down_outlined,
//                                                             color: cl000000,
//                                                             size: width / 120,
//                                                           ),
//                                                         ),
//                                                         isExpanded: true,
//                                                         items: months.map((item) {
//                                                           return DropdownMenuItem(
//                                                             value: item,
//                                                             child: Column(
//                                                               mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .spaceBetween,
//                                                               crossAxisAlignment:
//                                                               CrossAxisAlignment
//                                                                   .start,
//                                                               children: [
//                                                                 Text(
//                                                                   item,
//                                                                   style: TextStyle(
//                                                                     fontSize: width / 125,
//                                                                     color: cl000000,
//                                                                   ),
//                                                                 ),
//                                                                 const Divider(
//                                                                   color: clF2F2F2,
//                                                                   thickness: 1,
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           );
//                                                         }).toList(),
//                                                         value:
//                                                         dropdownState.selectedMonth,
//                                                         onChanged: (value) {
//                                                           dropdownState
//                                                               .selectMonth(value);
//                                                           dropdownState.monthClear();
//                                                         },
//                                                         buttonStyleData: ButtonStyleData(
//                                                           height: height / 5,
//                                                           width: width / 8,
//                                                         ),
//                                                         dropdownStyleData:
//                                                         DropdownStyleData(
//                                                           maxHeight: height / 3,
//                                                         ),
//                                                         menuItemStyleData:
//                                                         const MenuItemStyleData(
//                                                           // height: height / 18,
//                                                         ),
//                                                         selectedItemBuilder:
//                                                             (BuildContext context) {
//                                                           return months.map((item) {
//                                                             return Container(
//                                                               height: height /
//                                                                   18, // Ensuring the selected item text height matches
//                                                               alignment:
//                                                               Alignment.centerLeft,
//                                                               child: Text(
//                                                                 item,
//                                                                 style:
//                                                                 GoogleFonts.poppins(
//                                                                   color: dropdownState
//                                                                       .selectedMonth == "Select Month"
//                                                                       ? clB4B4B4
//                                                                       : cl000000,
//                                                                   fontWeight: FontWeight.w500,
//                                                                   fontSize: width / 125,
//                                                                 ),
//                                                               ),
//                                                             );
//                                                           }).toList();
//                                                         },
//                                                         onMenuStateChange: (isOpen) {
//                                                           if (!isOpen) {}
//                                                         },
//                                                       ),
//                                                     );
//                                                   },
//                                                 ),
//                                               ),
//                                             ));
//                                       });
//                                 }),
//                             sizedBoxWT5,
//
//
//
//                           ],
//                         );
//
//                       },
//                     ),
//
//
//                   ],
//                 ),
//                 Consumer<ServiceAgreementProvider>(
//                     builder: (context44,value100,child) {
//                       return Row(
//                         children: [
//                           InkWell(
//                             onTap: () => value100.fetchInitalPendingTasks("NEW",fromWhere,context),
//                             child: Container(
//                               width: 160,
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                               decoration: BoxDecoration(
//                                   color: blue3F9D,
//                                   borderRadius: BorderRadius.circular(27)),
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   const Icon(
//                                     Icons.search,
//                                     color: whiteFFFF,
//                                   ),
//                                   sizedBoxWT5,
//                                   const Text_Widget(
//                                     text: 'Search',
//                                     fontSize: 15,
//                                     fontweight: FontWeight.w500,
//                                     color: whiteF4F4,
//                                   )
//                                 ],
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 16.0),
//                           Consumer<ServiceAgreementProvider>(
//                               builder: (context,value100,child) {
//                                 return InkWell(
//                                   onTap: () {
//                                     value100.resetAndFetchPendingTaskProvider("NEW",fromWhere,context);
//                                   },
//                                   child: Container(
//                                     width: 50,
//                                     padding: const EdgeInsets.all(10),
//                                     decoration: const BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       color: blue3F9D,
//                                     ),
//                                     child: const Icon(
//                                       Icons.replay,
//                                       size: 30,
//                                       color: whiteFFFF,
//                                     ),
//                                   ),
//                                 );
//                               }
//                           ),
//                         ],
//                       );
//                     }
//                 ),
//               ],
//             ),
//           ),
//           sizedBoxHT16,
//           //         Consumer<CustomerCareWebProvider>(
//           //           builder: (context555,extraProvider,child) {
//           //             return ServiceAgreementScreenTabBar(
//           //               tabNames: const ["New", "Extra", "Return", "Lost", "Cancel"],
//           //               onCategorySelected: (selectedCategory) {
//           //                 homePro.selectCategory(selectedCategory);
//           //                 if (selectedCategory == "New") {
//           //                   servicePro.fetchActivityRegions();
//           //
//           //                   print("Tap on the new btn");
//           //                   // extraProvider.fetchNewAgreements();
//           //                   // extraProvider.fetchNewAgreements();
//           //                   // extraProvider.fetchActivityRegions();
//           //
//           //                   servicePro.fetchInitalPendingTasks("NEW",fromWhere,context);
//           //
//           //                 }
//           //                 if (selectedCategory == "Extra") {
//           //                   servicePro.fetchActivityRegions();
//           //
//           //                   servicePro.fetchInitalPendingTasks("EXTRA",fromWhere,context);
//           //                   // extraProvider.fetchExtraAgreements();
//           //                 }
//           //               if (selectedCategory == "Return") {
//           //                 servicePro.fetchActivityRegions();
//           //
//           //                 servicePro.fetchInitalPendingTasks("RETURN",fromWhere,context);
//           //
//           //                 // extraProvider.fetchReturnAgreements();
//           //               }
//           //                 if (selectedCategory == "Lost") {
//           //                   servicePro.fetchActivityRegions();
//           //
//           //                   // extraProvider.fetchLostAgreements();
//           //                   servicePro.fetchInitalPendingTasks("LOST",fromWhere,context);
//           //
//           //                 }
//           //
//           //             if (selectedCategory == "Cancel") {
//           //               servicePro.fetchActivityRegions();
//           //
//           //               servicePro.fetchInitalPendingTasks("CANCEL",fromWhere,context);
//           //
//           //               // extraProvider.fetchCancelAgreements();
//           //             }
//           //
//           // },
//           //
//           //             );
//           //           }
//           //         ),
//           const SizedBox(
//             height: 32,
//           ),
//           Consumer2<CustomerCareWebProvider, ServiceAgreementProvider>(
//             builder: (context, extraProvider, servicePro, child) {
//               servicePro.initializeTabOptions(context, fromWhere);
//
//               return Expanded(
//                 child: Builder(
//                   builder: (context) {
//                     String selectedLabel = servicePro.tabOptions[servicePro.selectedTabIndex]['label'];
//                     print("vfvm  "+selectedLabel);
//                     switch (selectedLabel) {
//                       case "New":
//                         return NewServiceAgreementScreen(fromWhere: fromWhere);
//                       case "Extra":
//                         return ExtraServiceAgreementScreen(fromWhere: fromWhere);
//                       case "Return":
//                         return ReturnServiceAgreementScreen(fromWhere: fromWhere);
//                       case "Lost":
//                         return LostServiceAgreementScreen(fromWhere: fromWhere);
//                       case "Cancel":
//                         return CancelServiceAgreementScreen(fromWhere: fromWhere);
//                       default:
//                         return NewServiceAgreementScreen(fromWhere: fromWhere);
//                     }
//                   },
//                 ),
//               );
//             },
//           ),
//
//         ],
//       ),
//
//     );
//   }
// }

class ServiceAgremenScreen extends StatelessWidget {
  final String fromWhere;

  const ServiceAgremenScreen({required this.fromWhere});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final servicePro = Provider.of<ServiceAgreementProvider>(context);
    final homePro = Provider.of<HomeScreenProvider>(context);
    final carePro = Provider.of<CustomerCareWebMainProvider>(context);
    // // servicePro.initializeTabOptions(context, fromWhere);
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   Provider.of<ServiceAgreementProvider>(context, listen: false).initializeTabOptions(context, fromWhere);
    // });

    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Scaffold(
        backgroundColor: whiteF7F7,
        body: Column(
          children: [
            Container(
              height: height / 10,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () => back(context),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          color: grey4F4F,
                          size: 15,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text_Widget(
                        text: "Service Agreement",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                      const SizedBox(width: 10),
                      // const Column(
                      //   children: [
                      //     Text_Widget(
                      //       text: "Name",
                      //       fontSize: 14,
                      //       fontweight: FontWeight.w500,
                      //       color: Colors.black26,
                      //     ),Text_Widget(
                      //       text: "Customer",
                      //       fontSize: 14,
                      //       fontweight: FontWeight.w400,
                      //       color: black1111,
                      //     ),
                      //
                      //   ],
                      // ),
                      // const SizedBox(width: 10),
                      // const Column(
                      //   children: [
                      //     Text_Widget(
                      //       text: "Region",
                      //       fontSize: 14,
                      //       fontweight: FontWeight.w500,
                      //       color: Colors.grey,
                      //     ),Text_Widget(
                      //       text: "Customer",
                      //       fontSize: 14,
                      //       fontweight: FontWeight.w400,
                      //       color: Colors.black26,
                      //     )
                      //
                      //   ],
                      // ),
                      // const SizedBox(width: 10),
                      // Column(
                      //   children: [
                      //     Text_Widget(
                      //       text: "Route",
                      //       fontSize: 14,
                      //       fontweight: FontWeight.w500,
                      //       color: Colors.grey,
                      //     ),Text_Widget(
                      //       text: "Customer",
                      //       fontSize: 14,
                      //       fontweight: FontWeight.w400,
                      //       color: Colors.black45,
                      //     ),
                      //
                      //   ],
                      // ),
                      const SizedBox(
                        width: 10,
                      ),
                      IconDropDown(
                        fromWhere: fromWhere,
                      ),
                      sizedBoxWT5,
                      Consumer<ActivityLogsProvider>(
                        builder: (context, provider, child) {
                          return Row(
                            children: [
                              sizedBoxWT5,
                              Consumer<ServiceAgreementProvider>(
                                builder: (context, pendPro, child) {
                                  return GestureDetector(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: const Text(" Date "),
                                          content: SizedBox(
                                            height: 300,
                                            width: 300,
                                            child: SfDateRangePicker(
                                              maxDate: DateTime.now(),
                                              selectionMode:
                                                  DateRangePickerSelectionMode
                                                      .range,
                                              onSelectionChanged:
                                                  (DateRangePickerSelectionChangedArgs
                                                      args) {
                                                if (args.value
                                                    is PickerDateRange) {
                                                  pendPro
                                                      .setActivityAllDate(args);
                                                }
                                              },
                                              initialSelectedRange:
                                                  PickerDateRange(
                                                      pendPro.fromDate,
                                                      pendPro.toDate),
                                            ),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () =>
                                                  Navigator.pop(context),
                                              child: const Text("OK"),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                pendPro.setActivityAllDateClear();
                                              },
                                              child: const Text("Clear"),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                    child: Container(
                                      height: 40,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 8),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: Colors.grey.shade400),
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: Row(
                                        children: [
                                          const Icon(Icons.calendar_month,
                                              size: 16, color: Colors.black26),
                                          const SizedBox(width: 5),
                                          Text(
                                            pendPro.fromDate != null &&
                                                    pendPro.toDate != null
                                                ? "${pendPro.fromDate!.day}/${pendPro.fromDate!.month}/${pendPro.fromDate!.year} - ${pendPro.toDate!.day}/${pendPro.toDate!.month}/${pendPro.toDate!.year}"
                                                : " Date ",
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: pendPro.fromDate != null &&
                                                      pendPro.toDate != null
                                                  ? Colors.black
                                                  : grey9B9B,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                              sizedBoxWT5,
                              // Week Dropdown
                              Consumer<ServiceAgreementProvider>(
                                builder: (context, dropdownState, child) {
                                  return Container(
                                    width: width / 7,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(30),
                                      border:
                                          Border.all(color: Colors.grey.shade400),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Center(
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton2<dynamic>(
                                            iconStyleData: const IconStyleData(
                                              icon: Icon(
                                                Icons
                                                    .keyboard_arrow_down_outlined,
                                                color: Color(0xFF4F4F4F),
                                                size: 20,
                                              ),
                                            ),
                                            isExpanded: true,
                                            items: dropdownState.dateRangesdd
                                                .map((item) {
                                              return DropdownMenuItem(
                                                value: item,
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      item,
                                                      style: TextStyle(
                                                        fontSize: width / 125,
                                                        color: Color(0xFF000000),
                                                      ),
                                                    ),
                                                    const Divider(
                                                      color: Color(0xFFF2F2F2),
                                                      thickness: 1,
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }).toList(),
                                            value: dropdownState.selectedWeek,
                                            onChanged: (value) {
                                              dropdownState
                                                  .selectCusWeekDate(value);
                                              dropdownState.weekClear();
                                            },
                                            buttonStyleData: ButtonStyleData(
                                              width: width / 8,
                                            ),
                                            dropdownStyleData: DropdownStyleData(
                                              maxHeight: height / 3,
                                            ),
                                            menuItemStyleData: MenuItemStyleData(
                                              height: height / 12,
                                            ),
                                            selectedItemBuilder:
                                                (BuildContext context) {
                                              return dropdownState.dateRangesdd
                                                  .map((item) {
                                                return Container(
                                                  alignment: Alignment.centerLeft,
                                                  child: Text(
                                                    item,
                                                    style: TextStyle(
                                                      fontFamily: 'Poppins',
                                                      color: dropdownState
                                                                  .selectedWeek ==
                                                              "Select Week"
                                                          ? Color(0xFFB4B4B4)
                                                          : Color(0xFF000000),
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                );
                                              }).toList();
                                            },
                                            onMenuStateChange: (isOpen) {
                                              if (!isOpen) {}
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),

                              const SizedBox(width: 5),
                              // Month Dropdown
                              Consumer<ServiceAgreementProvider>(
                                builder: (context, dropdownState, child) {
                                  List<String> months = [
                                    "Select Month",
                                    "January",
                                    "February",
                                    "March",
                                    "April",
                                    "May",
                                    "June",
                                    "July",
                                    "August",
                                    "September",
                                    "October",
                                    "November",
                                    "December"
                                  ];
                                  return Container(
                                    width: width / 7,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(30),
                                      border:
                                          Border.all(color: Colors.grey.shade400),
                                      // boxShadow: [
                                      //   BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
                                      //   BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 6, spreadRadius: -0.25, offset: const Offset(0, 4)),
                                      // ],
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Center(
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton2<dynamic>(
                                            iconStyleData: const IconStyleData(
                                              icon: Icon(
                                                Icons
                                                    .keyboard_arrow_down_outlined,
                                                color: grey4F4F,
                                                size: 20,
                                              ),
                                            ),
                                            isExpanded: true,
                                            items: months.map((item) {
                                              return DropdownMenuItem(
                                                value: item,
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      item,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color: cl000000,
                                                      ),
                                                    ),
                                                    const Divider(
                                                      color: clF2F2F2,
                                                      thickness: 1,
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }).toList(),
                                            value: dropdownState.selectedMonth,
                                            onChanged: (value) {
                                              dropdownState.selectMonth(value);
                                              dropdownState
                                                  .updateWeeksForMonth(value);
                                              dropdownState.monthClear();
                                            },
                                            buttonStyleData: ButtonStyleData(
                                              width: width / 8,
                                            ),
                                            dropdownStyleData: DropdownStyleData(
                                              maxHeight: height / 3,
                                            ),
                                            menuItemStyleData:
                                                const MenuItemStyleData(),
                                            selectedItemBuilder:
                                                (BuildContext context) {
                                              return months.map((item) {
                                                return Container(
                                                  alignment: Alignment.centerLeft,
                                                  child: Text(
                                                    item,
                                                    style: TextStyle(
                                                      fontFamily:
                                                          'Google Poppins',
                                                      color: dropdownState
                                                                  .selectedMonth ==
                                                              "Select Month"
                                                          ? clB4B4B4
                                                          : cl000000,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                );
                                              }).toList();
                                            },
                                            onMenuStateChange: (isOpen) {
                                              if (!isOpen) {}
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              sizedBoxWT5,
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                  Consumer<ServiceAgreementProvider>(
                    builder: (context, value100, child) {
                      return Row(
                        children: [
                          InkWell(
                            onTap: () => value100.fetchInitalPendingTasks(
                                servicePro.tabOptions[servicePro.selectedTabIndex]
                                    ['label'],
                                fromWhere,
                                context),
                            child: Container(
                              height: 40,
                              width: 160,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: value100.isAgreementFilterBool?blue3F9D:clr818181,
                                borderRadius: BorderRadius.circular(27),
                              ),
                              alignment: Alignment.center,
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // const Icon(
                                  //   Icons.search,
                                  //   color: whiteFFFF,
                                  // ),
                                  // sizedBoxWT5,
                                  Text_Widget(
                                    text: 'Apply',
                                    fontSize: 15,
                                    fontweight: FontWeight.w500,
                                    color: whiteF4F4,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          InkWell(
                            onTap: () {
                              value100.resetAndFetchPendingTaskProvider(
                                  servicePro
                                          .tabOptions[servicePro.selectedTabIndex]
                                      ['label'],
                                  fromWhere,
                                  context);
                            },
                            child: Container(
                              width: 40,
                              padding: const EdgeInsets.all(10),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: blue3F9D,
                              ),
                              child: const Icon(
                                Icons.replay,
                                size: 20,
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
            sizedBoxHT8,
            // const SizedBox(height: 32),
            Consumer2<CustomerCareWebProvider, ServiceAgreementProvider>(
              builder: (context, extraProvider, servicePro, child) {
                // servicePro.initializeTabOptions(context, fromWhere);
                return Expanded(
                  child: Builder(
                    builder: (context) {
                      String selectedLabel = servicePro
                          .tabOptions[servicePro.selectedTabIndex]['label'];
                      switch (selectedLabel) {
                        case "New":
                          return NewServiceAgreementScreen(fromWhere: fromWhere);
                        case "Extra":
                          return ExtraServiceAgreementScreen(
                              fromWhere: fromWhere);
                        case "Return":
                          return ReturnServiceAgreementScreen(
                              fromWhere: fromWhere);
                        case "Lost":
                          return LostServiceAgreementScreen(fromWhere: fromWhere);
                        case "Cancel":
                          return CancelServiceAgreementScreen(
                              fromWhere: fromWhere);
                        default:
                          return NewServiceAgreementScreen(fromWhere: fromWhere);
                      }
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class IconDropDown extends StatefulWidget {
  final String fromWhere;

  const IconDropDown({super.key, required this.fromWhere});

  @override
  State<IconDropDown> createState() => _IconDropDownState();
}

class _IconDropDownState extends State<IconDropDown> {
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        if (!_isInitialized) {
          Provider.of<ServiceAgreementProvider>(context, listen: false)
              .initializeTabOptions(context, widget.fromWhere);
          _isInitialized = true;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pro = Provider.of<ServiceAgreementProvider>(context);

    return Container(
      height: 40,
      width: 180,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: pro.selectedTabIndex,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Colors.black,
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: grey4F4F,
            size: 20,
          ),
          isExpanded: true,
          items: [
            DropdownMenuItem<int>(
              value: -1,
              enabled: false,
              child: Text(
                'Service Agreement',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ...pro.tabOptions.asMap().entries.map((entry) {
              int index = entry.key;
              Map<String, dynamic> option = entry.value;
              return DropdownMenuItem<int>(
                value: index,
                child: Text(
                  option['label'],
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              );
            }).toList(),
          ],
          onChanged: (int? newIndex) {
            if (newIndex != null && newIndex != -1) {
              // Delay actions until layout is safe
              WidgetsBinding.instance.addPostFrameCallback((_) {
                pro.selectedTabIndex = newIndex;
                pro.notifyListeners();
                pro.tabOptions[newIndex]['action'](context, widget.fromWhere);
              });
            }
          },
        ),
      ),
    );
  }
}
