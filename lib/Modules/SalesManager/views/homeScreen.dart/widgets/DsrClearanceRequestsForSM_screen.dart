import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/dsr_clearance_remarks.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/customerCardWidget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Branch Manager (web)/views/sales/customers/customersScreen_BM.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../modalClass/MissingAndExcessModel.dart';

class DsrClearanceScreenForSM extends StatelessWidget {
  String regionId;
  String addedbyid;
  String addedbyname;
  DsrClearanceScreenForSM(
      {super.key,
      required this.regionId,
      required this.addedbyid,
      required this.addedbyname});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var isWeb=width>600;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'DSR Clearance Requests',
        backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: MediaQuery.of(context).size.height / 11,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: isWeb?60:50,
              width: width / 1.03,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              margin: const EdgeInsets.symmetric(vertical: 13, horizontal: 13),
              decoration: BoxDecoration(
                border: Border.all(color: whiteE6E6, width: 0.5),
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Consumer<SalesManagerHomeScreenProvider>(
                  builder: (context56, salesHomePro, child) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    salesHomePro.dsrClearanceTabHome == 'Pending'
                        ? Expanded(
                            child: CustomButton(
                              height: isWeb?45:35,
                              text: 'Pending',
                              text1: '',
                              fontSize: isWeb?14:12,
                              radius: 13,
                              backgroundColor:
                                  salesHomePro.dsrClearanceTabHome == 'Pending'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor:
                                  salesHomePro.dsrClearanceTabHome == 'Pending'
                                      ? whiteFFFF
                                      : black0000,
                              onPressed: () {
                                salesHomePro.updateDsrClearanceHome('Pending');
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                final tomorrowEnd = DateTime(day.year,
                                    day.month, day.day, 23, 59, 59, 999);
                                salesHomePro.fetchDsrClearanceRequests(
                                  firstDate,
                                  tomorrowEnd,
                                  "PENDING",
                                  regionId,
                                  salesHomePro
                                          .selectedDsrClearanceRoute.isNotEmpty
                                      ? salesHomePro.selectedDsrClearanceRoute
                                      : "All",
                                );
                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              height: isWeb?45:35,
                              fontSize: isWeb?14:12,
                              text: 'Pending',
                              text1: '',
                              radius: 13,
                              backgroundColor:
                                  salesHomePro.dsrClearanceTabHome == 'Pending'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor:
                                  salesHomePro.dsrClearanceTabHome == 'Pending'
                                      ? whiteFFFF
                                      : black0000,
                              onPressed: () {
                                salesHomePro.updateDsrClearanceHome('Pending');
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                final tomorrowEnd = DateTime(day.year,
                                    day.month, day.day, 23, 59, 59, 999);
                                salesHomePro.fetchDsrClearanceRequests(
                                  firstDate,
                                  tomorrowEnd,
                                  "PENDING",
                                  regionId,
                                  salesHomePro
                                          .selectedDsrClearanceRoute.isNotEmpty
                                      ? salesHomePro.selectedDsrClearanceRoute
                                      : "All",
                                );
                                // saleExProvider.fetchEnquiries(userId,"SAVED",regionId,saleExProvider.selectedRoute,firstDate,tomorrowEnd);
                              },
                            ),
                          ),
                    sizedBoxWT10,
                    salesHomePro.dsrClearanceTabHome == 'Requested'
                        ? FittedBox(
                            child: CustomButton(
                              text: 'Requested',
                              fontSize: isWeb?14:12,
                              height: isWeb?45:35,
                              text1: '',
                              radius: 13,
                              backgroundColor:
                                  salesHomePro.dsrClearanceTabHome ==
                                          'Requested'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor: salesHomePro.dsrClearanceTabHome ==
                                      'Requested'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                salesHomePro
                                    .updateDsrClearanceHome('Requested');
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                DateTime endDate = DateTime(day.year, day.month,
                                    day.day, 23, 59, 59, 999);
                                salesHomePro.fetchDsrClearanceRequests(
                                  firstDate,
                                  endDate,
                                  "REQUESTED",
                                  regionId,
                                  salesHomePro
                                          .selectedDsrClearanceRoute.isNotEmpty
                                      ? salesHomePro.selectedDsrClearanceRoute
                                      : "All",
                                );
                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              text: 'Requested',
                              fontSize: isWeb?14:12,
                              height: isWeb?45:35,
                              text1: '',
                              radius: 13,
                              backgroundColor:
                                  salesHomePro.dsrClearanceTabHome ==
                                          'Requested'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor: salesHomePro.dsrClearanceTabHome ==
                                      'Requested'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                salesHomePro
                                    .updateDsrClearanceHome('Requested');
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                DateTime endDate = DateTime(day.year, day.month,
                                    day.day, 23, 59, 59, 999);
                                salesHomePro.fetchDsrClearanceRequests(
                                  firstDate,
                                  endDate,
                                  "REQUESTED",
                                  regionId,
                                  salesHomePro
                                          .selectedDsrClearanceRoute.isNotEmpty
                                      ? salesHomePro.selectedDsrClearanceRoute
                                      : "All",
                                );
                              },
                            ),
                          ),
                    sizedBoxWT10,
                    salesHomePro.dsrClearanceTabHome == 'DSR Cleared'
                        ? FittedBox(
                            child: CustomButton(
                              text: 'DSR Cleared',
                              text1: '',
                              fontSize: isWeb?14:12,
                              radius: 13,
                              height: isWeb?45:35,
                              backgroundColor:
                                  salesHomePro.dsrClearanceTabHome ==
                                          'DSR Cleared'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor: salesHomePro.dsrClearanceTabHome ==
                                      'DSR Cleared'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                salesHomePro
                                    .updateDsrClearanceHome('DSR Cleared');
                                DateTime now = DateTime.now();
                                final todayStart = DateTime(now.year, now.month,
                                    now.day); // Today at 12:00 AM
                                final tomorrowEnd = DateTime(now.year,
                                    now.month, now.day, 23, 59, 59, 999);
                                salesHomePro.fetchDsrClearanceRequests(
                                  todayStart,
                                  tomorrowEnd,
                                  "DSR_CLEARED",
                                  regionId,
                                  salesHomePro
                                          .selectedDsrClearanceRoute.isNotEmpty
                                      ? salesHomePro.selectedDsrClearanceRoute
                                      : "All",
                                );
                                // saleExProvider.fetchEnquiries(userId,"FOLLOW_UP",regionId,saleExProvider.selectedRoute,todayStart,tomorrowEnd);
                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              text: 'DSR Cleared',
                              text1: '',
                              radius: 13,
                              fontSize: isWeb?14:12,
                              height: isWeb?45:35,
                              backgroundColor:
                                  salesHomePro.dsrClearanceTabHome ==
                                          'DSR Cleared'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor: salesHomePro.dsrClearanceTabHome ==
                                      'DSR Cleared'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                salesHomePro
                                    .updateDsrClearanceHome('DSR Cleared');
                                DateTime now = DateTime.now();
                                final todayStart = DateTime(now.year, now.month,
                                    now.day); // Today at 12:00 AM
                                final tomorrowEnd = DateTime(now.year,
                                    now.month, now.day, 23, 59, 59, 999);
                                salesHomePro.fetchDsrClearanceRequests(
                                  todayStart,
                                  tomorrowEnd,
                                  "DSR_CLEARED",
                                  regionId,
                                  salesHomePro
                                          .selectedDsrClearanceRoute.isNotEmpty
                                      ? salesHomePro.selectedDsrClearanceRoute
                                      : "All",
                                );
                                // saleExProvider.fetchEnquiries(userId,"FOLLOW_UP",regionId,saleExProvider.selectedRoute,todayStart,tomorrowEnd);
                              },
                            ),
                          ),
                  ],
                );
              }),
            ),
            Consumer2<SalesManagerMainProvider, SalesManagerHomeScreenProvider>(
                builder: (context32, salesManagerPro, smHomePro, child) {
              return PopupMenuButton<RoutesForSalesManagerModel>(
                position: PopupMenuPosition.under,
                color: Colors.white,
                child: Container(
                  height: isWeb?50:40,
                  width: width,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        smHomePro.selectedDsrClearanceRoute.isNotEmpty
                            ? smHomePro.selectedDsrClearanceRoute
                            : 'Route',
                        style:  TextStyle(
                          fontSize:isWeb?16: 14,
                          fontFamily: "Poppins",
                          color: Colors.black,
                        ),
                      ),
                      const Icon(Icons.keyboard_arrow_down), // Dropdown icon
                    ],
                  ),
                ),
                onSelected: (RoutesForSalesManagerModel newValue) {
                  smHomePro.setDsrClearanceRoute(newValue.routeName);
                  DateTime day = DateTime.now();
                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                  DateTime endDate = firstDate
                      .add(const Duration(hours: 23, seconds: 59, minutes: 59));

                  // Check which tab is currently selected and fetch data accordingly
                  String status = smHomePro.dsrClearanceTabHome == 'Pending'
                      ? 'PENDING'
                      : smHomePro.dsrClearanceTabHome == 'Requested'
                          ? 'REQUESTED'
                          : 'DSR_CLEARED';

                  smHomePro.fetchDsrClearanceRequests(
                    firstDate,
                    endDate,
                    status,
                    regionId,
                    newValue.routeName.isNotEmpty ? newValue.routeName : "All",
                  );
                },
                // onSelected: (RoutesForSalesManagerModel newValue) {
                //   smHomePro.setDsrClearanceRoute(newValue.routeName);
                //   DateTime day = DateTime.now();
                //   DateTime firstDate = DateTime(day.year, day.month, day.day);
                //   DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                //   smHomePro.fetchDsrClearanceRequests(firstDate,endDate,"PENDING",regionId,newValue.routeName);
                //   smHomePro.fetchDsrClearanceRequests(firstDate,endDate,"REQUESTED",regionId,newValue.routeName);
                // },
                itemBuilder: (BuildContext context58) {
                  return salesManagerPro.salesManagerRoutes
                      .map<PopupMenuEntry<RoutesForSalesManagerModel>>(
                          (RoutesForSalesManagerModel value) {
                    return PopupMenuItem<RoutesForSalesManagerModel>(
                      value: value,
                      child: Text(
                        value.routeName,
                        style:  TextStyle(
                          fontSize: isWeb?16:14,
                          fontFamily: "Poppins",
                          color: Colors.black,
                        ),
                      ),
                    );
                  }).toList();
                },
              );
            }),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              child: Row(
                children: [
                  Consumer<SalesManagerHomeScreenProvider>(
                      builder: (context44, smHomePro, child) {
                    return Expanded(
                      flex: 1,
                      child: InkWell(
                        // onTap: (){
                        //   selectDateDialogue(
                        //     context: context,
                        //     lastDate: DateTime.now(),
                        //     firstDate: DateTime(2015),
                        //     initialDate:DateTime.now() ,
                        //     iconColor: blue3F9D,
                        //     onDateSelected: (DateTime selectedDate) async {
                        //       DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                        //       DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                        //       smHomePro.setDsrClearReqFromDate(selectedDate);
                        //       smHomePro.fetchDsrClearanceRequests(firstDate,endDate,"PENDING",regionId,smHomePro.selectedDsrClearanceRoute);
                        //       smHomePro.fetchDsrClearanceRequests(firstDate,endDate,"REQUESTED",regionId,smHomePro.selectedDsrClearanceRoute);
                        //     },
                        //   );
                        // },
                        onTap: () {
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate: DateTime.now(),
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              DateTime firstDate = DateTime(selectedDate.year,
                                  selectedDate.month, selectedDate.day);
                              DateTime endDate = DateTime(
                                  selectedDate.year,
                                  selectedDate.month,
                                  selectedDate.day,
                                  23,
                                  59,
                                  59,
                                  999);
                              smHomePro.setDsrClearReqFromDate(selectedDate);
                              String status = smHomePro.dsrClearanceTabHome ==
                                      'Pending'
                                  ? 'PENDING'
                                  : smHomePro.dsrClearanceTabHome == 'Requested'
                                      ? 'REQUESTED'
                                      : 'DSR_CLEARED';
                              smHomePro.fetchDsrClearanceRequests(
                                firstDate,
                                endDate,
                                status,
                                regionId,
                                smHomePro.selectedDsrClearanceRoute.isNotEmpty
                                    ? smHomePro.selectedDsrClearanceRoute
                                    : "All",
                              );
                            },
                          );
                        },
                        child: Container(
                          height: height / 17.5,
                          // width: width/2.2,/
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          // margin: const EdgeInsets.symmetric(horizontal: 15),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                  text: smHomePro.dsrClearReqFromDate.isNotEmpty
                                      ? smHomePro.dsrClearReqFromDate
                                      : "From Date",
                                  fontSize: isWeb?font15:font13),
                              const SizedBox(
                                width: 7,
                              ),
                              const Icon(
                                Icons.calendar_month_outlined,
                                color: violet3F9D,
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  sizedBoxWT15,
                  Consumer<SalesManagerHomeScreenProvider>(
                      builder: (context44, smHomePro, child) {
                    return Expanded(
                      flex: 1,
                      child: InkWell(
                        // onTap: (){
                        //   selectDateDialogue(
                        //     context: context,
                        //     lastDate: DateTime.now(),
                        //     firstDate: DateTime(2015),
                        //     initialDate:DateTime.now() ,
                        //     iconColor: blue3F9D,
                        //     onDateSelected: (DateTime selectedDate) async {
                        //       if(smHomePro.dsrClearReqFromDateTime!=null){
                        //         if (!selectedDate.isBefore(smHomePro.dsrClearReqFromDateTime!)) {
                        //           DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                        //           smHomePro.dsrClearReqTodDate(selectedDate);
                        //           smHomePro.fetchDsrClearanceRequests(smHomePro.dsrClearReqFromDateTime!,endDate,"PENDING",regionId,smHomePro.selectedDsrClearanceRoute);
                        //           smHomePro.fetchDsrClearanceRequests(smHomePro.dsrClearReqFromDateTime!,endDate,"REQUESTED",regionId,smHomePro.selectedDsrClearanceRoute);
                        //
                        //         }else{
                        //           showSnackbar(context,"Please select a To Date that is after the From Date");
                        //         }
                        //       }else{
                        //         showSnackbar(context,"Please select from Date");
                        //       }
                        //
                        //     },
                        //   );
                        // },
                        onTap: () {
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate: DateTime.now(),
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              if (smHomePro.dsrClearReqFromDateTime != null) {
                                if (!selectedDate.isBefore(
                                    smHomePro.dsrClearReqFromDateTime!)) {
                                  DateTime endDate = DateTime(
                                      selectedDate.year,
                                      selectedDate.month,
                                      selectedDate.day,
                                      23,
                                      59,
                                      59,
                                      999);
                                  smHomePro.dsrClearReqTodDate(selectedDate);
                                  String status =
                                      smHomePro.dsrClearanceTabHome == 'Pending'
                                          ? 'PENDING'
                                          : smHomePro.dsrClearanceTabHome ==
                                                  'Requested'
                                              ? 'REQUESTED'
                                              : 'DSR_CLEARED';
                                  smHomePro.fetchDsrClearanceRequests(
                                    smHomePro.dsrClearReqFromDateTime!,
                                    endDate,
                                    status,
                                    regionId,
                                    smHomePro.selectedDsrClearanceRoute
                                            .isNotEmpty
                                        ? smHomePro.selectedDsrClearanceRoute
                                        : "All",
                                  );
                                } else {
                                  showSnackbar(context,
                                      "Please select a To Date that is after the From Date");
                                }
                              } else {
                                showSnackbar(
                                    context, "Please select from Date");
                              }
                            },
                          );
                        },
                        child: Container(
                          height: height / 17.5,
                          // width: width/2.2,/
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          // margin: const EdgeInsets.symmetric(horizontal: 15),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),

                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                  text: smHomePro.dsrClearReqToDate.isNotEmpty
                                      ? smHomePro.dsrClearReqToDate
                                      : "To Date",
                                  fontSize:isWeb?font15: font13),
                              const SizedBox(
                                width: 7,
                              ),
                              const Icon(
                                Icons.calendar_month_outlined,
                                color: violet3F9D,
                              )
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            Expanded(
              child: Consumer<SalesManagerHomeScreenProvider>(
                  builder: (context58, smHomePro, child) {
                print(smHomePro.dsrClearanceTabHome.toString());

                return smHomePro.dsrClearanceRequestsList.isNotEmpty
                    ? ListView.builder(
                        itemCount: smHomePro.dsrClearanceRequestsList.length,
                        shrinkWrap: true,
                        itemBuilder: (context25, int index) {
                          var item = smHomePro.dsrClearanceRequestsList[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 12),
                            margin: const EdgeInsets.only(
                                left: 16, right: 16, top: 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                            ),
                            child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 6),
                                    child: Text_Widget(
                                      text: 'Remark',
                                      textAlign: TextAlign.left,
                                      color: black5454,
                                      fontSize: font10,
                                      fontweight: wt500,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 6),
                                    child: Text_Widget(
                                      text: item.executiveRemark,
                                      textAlign: TextAlign.left,
                                      color: redF0303,
                                      fontSize: font12,
                                      fontweight: wt500,
                                    ),
                                  ),
                                  sizedBoxHT5,
                                  Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            //  constraints: BoxConstraints(maxWidth: width/1.8,),
                                            decoration: BoxDecoration(
                                              color: blueF3FF,
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            child: Row(
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(vertical: 3),
                                                  child: item.customerCategory ==
                                                          'Residence Customer'
                                                      ? const ImageIcon(
                                                          AssetImage(
                                                              'assets/icons/person.png'),
                                                          color: blue3F9D,
                                                          size: 13,
                                                        )
                                                      : item.customerCategory ==
                                                              'Corporate Customer'
                                                          ? const ImageIcon(
                                                              AssetImage(
                                                                  'assets/icons/corporate.png'),
                                                              color: blue3F9D,
                                                              size: 13,
                                                            )
                                                          : item.customerCategory ==
                                                                  'Shop'
                                                              ? const ImageIcon(
                                                                  AssetImage(
                                                                      'assets/icons/shop.png'),
                                                                  color:
                                                                      blue3F9D,
                                                                  size: 13,
                                                                )
                                                              : const ImageIcon(
                                                                  AssetImage(
                                                                      'assets/icons/watchman.png'),
                                                                  color:
                                                                      blue3F9D,
                                                                  size: 13,
                                                                ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 3,
                                                          bottom: 3,
                                                          left: 5),
                                                  child: Text_Widget(
                                                    text: item.customerCategory,
                                                    fontSize: font11,
                                                    color: blue3F9D,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(right: 6),
                                            child: Text_Widget(
                                              text: outputDateFormat1
                                                  .format(item.addedDate),
                                              color: black5454,
                                              fontSize: font12,
                                              fontweight: wt500,
                                            ),
                                          )
                                        ],
                                      ),
                                      sizedBoxHT8,
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.corporate_fare_outlined,
                                            color: black0000,
                                            size: 24,
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(left: 8),
                                            child: SizedBox(
                                              width: width / 1.35,
                                              child: Text_Widget(
                                                text: item.buildingName,
                                                // text: 'hloo',
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      CustomerCardWidget(
                                        items: EnquiryModel
                                            .fromDSRClearanceRequestModel(item),
                                      )
                                    ],
                                  ),
                                  sizedBoxHT10,

                                  item.managerRemark.isEmpty
                                      ? SizedBox()
                                      : Padding(
                                          padding:
                                              const EdgeInsets.only(left: 6),
                                          child: Text_Widget(
                                            text: 'Manager Remark',
                                            textAlign: TextAlign.left,
                                            color: black5454,
                                            fontSize: font10,
                                            fontweight: wt500,
                                          ),
                                        ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 6),
                                    child: Text_Widget(
                                      text: item.managerRemark.isEmpty
                                          ? ''
                                          : item.managerRemark,
                                      textAlign: TextAlign.left,
                                      color: Colors.black,
                                      fontSize: font12,
                                      fontweight: wt500,
                                    ),
                                  ),
                                  // Row(
                                  //   children: [
                                  //     item.managerRemarkStatus=="NO"?
                                  //     Expanded(
                                  //       child: OutlinedButton(
                                  //         onPressed: () {
                                  //           showDialog(
                                  //           context: context,
                                  //           builder: (context) =>  AddRemarkDialog(docId: item.docId,),);
                                  //         },
                                  //         style: OutlinedButton.styleFrom(
                                  //           shape: RoundedRectangleBorder(
                                  //             borderRadius: BorderRadius.circular(24),
                                  //           ),
                                  //           side: const BorderSide(color: Colors.black),
                                  //         ),
                                  //         child: const Text(
                                  //           'Add Remark',
                                  //           style: TextStyle(
                                  //             color: Colors.black,
                                  //             fontSize: 13,
                                  //             fontWeight: FontWeight.bold,
                                  //           ),
                                  //         ),
                                  //       ),
                                  //     ):const SizedBox.shrink(),
                                  //     const SizedBox(width: 10),
                                  //    item.status=="PENDING"? Expanded(
                                  //       child: Consumer<SalesManagerHomeScreenProvider>(
                                  //           builder: (context56,smHomePro,child) {
                                  //             return ElevatedButton(
                                  //               onPressed: () {
                                  //                 smHomePro.sendDsrClearanceRequestFromSM(context,item.docId,addedbyname,addedbyid,);
                                  //               },
                                  //               style: ElevatedButton.styleFrom(
                                  //                 backgroundColor: Colors.red,
                                  //                 foregroundColor: Colors.white,
                                  //                 shape: RoundedRectangleBorder(
                                  //                   borderRadius: BorderRadius.circular(24),
                                  //                 ),
                                  //               ),
                                  //               child: const Text(
                                  //                 'Send request',
                                  //                 style: TextStyle(fontWeight: FontWeight.bold,fontSize: 13),
                                  //               ),
                                  //             );
                                  //           }
                                  //       ),
                                  //     ):SizedBox(),
                                  //   ],
                                  // ),

                                  //remarks
                                  GestureDetector(
                                    onTap: () {
                                      // //dummy db function
                                      // smHomePro.createDummyDuplicateDsrClearance('1772999822055');
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                DsrClearanceRemarks(customerId: item.customerId,),
                                          ));
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 5),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: black5454),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "Remarks",
                                            style: GoogleFonts.openSans(
                                                color: black5454,
                                                fontSize: font12,
                                                fontWeight: wt500),
                                          ),
                                          const Icon(Icons.keyboard_arrow_right)
                                        ],
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      item.status == "PENDING"
                                          ? Expanded(
                                              child: Consumer<
                                                  SalesManagerHomeScreenProvider>(
                                                builder: (context56, smHomePro,
                                                    child) {
                                                  return ElevatedButton(
                                                    onPressed: () {
                                                      showDialog(
                                                        context: context,
                                                        builder: (BuildContext
                                                            context) {
                                                          return AddRemarkDialog(
                                                            docId: item.docId,
                                                            addedbyid:
                                                                addedbyid,
                                                            addedbyname:
                                                                addedbyname,
                                                          );
                                                        },
                                                      );
                                                    },
                                                    style: ElevatedButton
                                                        .styleFrom(
                                                      backgroundColor:
                                                          Colors.red,
                                                      foregroundColor:
                                                          Colors.white,
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(24),
                                                      ),
                                                    ),
                                                    child: const Text(
                                                      'Send request',
                                                      style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 13),
                                                    ),
                                                  );
                                                },
                                              ),
                                            )
                                          : SizedBox(),
                                    ],
                                  )
                                ]),
                          );
                        })
                    : Container(
                        alignment: Alignment.center,
                        height: height / 2,
                        child: Text_Widget(
                          text: "No Data found !!!",
                          fontSize: font14,
                          fontweight: wt500,
                          color: Colors.black,
                        ),
                      );
              }),
            ),
            sizedBoxHT10,
          ],
        ),
      ),
    );
  }
}

class AddRemarkDialog extends StatelessWidget {
  String docId;
  String addedbyname;
  String addedbyid;
  AddRemarkDialog(
      {super.key,
      required this.docId,
      required this.addedbyname,
      required this.addedbyid});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      backgroundColor: whiteF4F4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Container(
        padding: const EdgeInsets.all(10),
        width: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Add Remark',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 24),
            Consumer<SalesManagerHomeScreenProvider>(
                builder: (context56, smHomePro, child) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white),
                ),
                child: TextFormField(
                  maxLines: 5,
                  minLines: 1,
                  keyboardType: TextInputType.multiline,
                  controller: smHomePro.dsrClearanceRemarkForSMCt,
                  decoration: const InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    hintText: 'Remark',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 15),
                    contentPadding: EdgeInsets.all(16),
                    border: InputBorder.none,
                  ),
                ),
              );
            }),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      side: const BorderSide(color: blue2C3F),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        color: blue2C3F,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Consumer<SalesManagerHomeScreenProvider>(
                      builder: (context56, smHomePro, child) {
                    return ElevatedButton(
                      onPressed: () {
                        if (smHomePro
                            .dsrClearanceRemarkForSMCt.text.isNotEmpty) {
                          smHomePro.addDSRClearanceRemarkForSm(
                              docId, addedbyname);
                          smHomePro.sendDsrClearanceRequestFromSM(
                            context,
                            docId,
                            addedbyname,
                            addedbyid,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Remark added successfully')),
                          );
                          Navigator.of(context).pop();
                        } else {
                          showSnackbar(context, "Please enter remark");
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue2C3F,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Submit',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 14),
                      ),
                    );
                  }),
                ),
              ],
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
