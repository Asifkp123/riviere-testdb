import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/salesHomeScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/phoneOrder2_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarWidgets/calendarBox_Widget.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import '../../controller/salesExecutiveProvider.dart';
import 'enquiryHomeScreen.dart';
import 'followUpHomeScreen.dart';
import '../../models/EnquiryModel.dart';

class HomeScreenForSalesExecutive extends StatelessWidget {
  String userId, userName, userPhone, region, regionId, taskId;
  HomeScreenForSalesExecutive({
    super.key,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    required this.taskId,
  });

  @override
  Widget build(BuildContext context) {
    print("kjrbfvhebrgthrbg ");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
  final isWeb=width>600;
    SalesExecutiveProvider salesExecutiveProvider =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: isWeb?70:50,
              width: width / 1.03,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              margin: const EdgeInsets.symmetric(vertical: 13, horizontal: 13),
              decoration: BoxDecoration(
                border: Border.all(color: whiteE6E6, width: 0.5),
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Consumer2<MainProvider, SalesExecutiveProvider>(
                  builder: (context56, value, saleExProvider, child) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    value.currentTabHome == 'Enquiries'
                        ? FittedBox(
                            child: CustomButton(
                              height: isWeb?45:35,
                              text: 'Enquiries',
                              text1: saleExProvider.filterEnquiriesList
                                  .where((e) => e.orderStatus != "CANCEL")
                                  .length
                                  .toString(),
                              fontSize: isWeb?13:11,
                              radius: 12,
                              backgroundColor: blue3F9D,
                              textColor: whiteFFFF,
                              onPressed: () {
                                if (saleExProvider.isHomeListLoading == true) {
                                  return;
                                }
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Enquiries');
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                final tomorrowEnd = DateTime(day.year,
                                    day.month, day.day, 23, 59, 59, 999);
                                saleExProvider.setHomeFromDate(day);
                                saleExProvider.setHomeToDate(day);
                                if (!saleExProvider.isHomeListLoading) {
                                  saleExProvider.fetchEnquiries(
                                      userId,
                                      "SAVED",
                                      regionId,
                                      saleExProvider.homeSelectedRoute,
                                      firstDate,
                                      tomorrowEnd);
                                }
                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              height: isWeb?45:35,
                              fontSize: isWeb?13:11,
                              text: 'Enquiries',
                              text1: saleExProvider.filterEnquiriesList
                                  .where((e) => e.orderStatus != "CANCEL")
                                  .length
                                  .toString(),
                              radius: 12,
                              backgroundColor: greyF3F3,
                              textColor: black0000,
                              onPressed: () {
                                if (saleExProvider.isHomeListLoading == true) {
                                  return;
                                }
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Enquiries');
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                final tomorrowEnd = DateTime(day.year,
                                    day.month, day.day, 23, 59, 59, 999);
                                saleExProvider.setHomeFromDate(day);
                                saleExProvider.setHomeToDate(day);
                                if (!saleExProvider.isHomeListLoading) {
                                  saleExProvider.fetchEnquiries(
                                      userId,
                                      "SAVED",
                                      regionId,
                                      saleExProvider.homeSelectedRoute,
                                      firstDate,
                                      tomorrowEnd);
                                }
                              },
                            ),
                          ),
                    sizedBoxWT5,
                    value.currentTabHome == 'Sales'
                        ? FittedBox(
                            child: CustomButton(
                              text: 'Sales',
                              fontSize: isWeb?13:11,
                              height: isWeb?45:35,
                              text1: saleExProvider.filterEnquiriesList
                                  .where((e) => e.orderStatus != "CANCEL")
                                  .length
                                  .toString(),
                              radius: 12,
                              backgroundColor: blue3F9D,
                              textColor: whiteFFFF,
                              onPressed: () {
                                if (saleExProvider.isHomeListLoading == true) {
                                  return;
                                }
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Sales');
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                final tomorrowEnd = DateTime(day.year,
                                    day.month, day.day, 23, 59, 59, 999);
                                saleExProvider.setHomeFromDate(day);
                                saleExProvider.setHomeToDate(day);
                                if (!saleExProvider.isHomeListLoading) {
                                  saleExProvider.fetchEnquiries(
                                      userId,
                                      "SALE",
                                      regionId,
                                      saleExProvider.homeSelectedRoute,
                                      firstDate,
                                      tomorrowEnd);
                                }
                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              text: 'Sales',
                              fontSize: isWeb?13:11,
                              height: isWeb?45:35,
                              text1: saleExProvider.filterEnquiriesList
                                  .where((e) => e.orderStatus != "CANCEL")
                                  .length
                                  .toString(),
                              radius: 12,
                              backgroundColor: greyF3F3,
                              textColor: black0000,
                              onPressed: () {
                                if (saleExProvider.isHomeListLoading == true) {
                                  return;
                                }
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Sales');
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                final tomorrowEnd = DateTime(day.year,
                                    day.month, day.day, 23, 59, 59, 999);
                                saleExProvider.setHomeFromDate(day);
                                saleExProvider.setHomeToDate(day);
                                if (!saleExProvider.isHomeListLoading) {
                                  saleExProvider.fetchEnquiries(
                                      userId,
                                      "SALE",
                                      regionId,
                                      saleExProvider.homeSelectedRoute,
                                      firstDate,
                                      tomorrowEnd);
                                }
                              },
                            ),
                          ),
                    sizedBoxWT5,
                    value.currentTabHome == 'Follow-Up'
                        ? FittedBox(
                            child: CustomButton(
                              text: 'Follow-Up',
                              text1: (saleExProvider.filterEnquiriesList
                                          .where(
                                              (e) => e.orderStatus != "CANCEL")
                                          .length +
                                      saleExProvider.followedUpEnquiriesList
                                          .where(
                                              (e) => e.orderStatus != "CANCEL")
                                          .length)
                                  .toString(),
                              fontSize: isWeb?13:11,
                              radius: 12,
                              height: isWeb?45:35,
                              backgroundColor: blue3F9D,
                              textColor: whiteFFFF,
                              onPressed: () {
                                value.updateTabHome('Follow-Up');
                                if (saleExProvider.isHomeListLoading == true) {
                                  return;
                                }
                                saleExProvider.clearCalenderController();
                                saleExProvider.enquiryStatusCount = 0;
                                saleExProvider.enquiriesList.clear();
                                saleExProvider.filterEnquiriesList.clear();
                                DateTime now = DateTime.now();
                                final todayStart =
                                    DateTime(now.year, now.month, now.day);
                                final todayEnd = DateTime(now.year, now.month,
                                    now.day, 23, 59, 59, 999);
                                saleExProvider.setHomeFromDate(now);
                                saleExProvider.setHomeToDate(now);
                                if (!saleExProvider.isHomeListLoading) {
                                  saleExProvider.fetchEnquiries(
                                      userId,
                                      "FOLLOW_UP",
                                      regionId,
                                      saleExProvider.homeSelectedRoute,
                                      todayStart,
                                      todayEnd);
                                }
                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              text: 'Follow-Up',
                              text1: (saleExProvider.filterEnquiriesList
                                          .where(
                                              (e) => e.orderStatus != "CANCEL")
                                          .length +
                                      saleExProvider.followedUpEnquiriesList
                                          .where(
                                              (e) => e.orderStatus != "CANCEL")
                                          .length)
                                  .toString(),
                              radius: 12,
                              fontSize: isWeb?13:11,
                              height: isWeb?45:35,
                              backgroundColor: greyF3F3,
                              textColor: black0000,
                              onPressed: () {
                                if (saleExProvider.isHomeListLoading == true) {
                                  return;
                                }
                                saleExProvider.clearCalenderController();
                                saleExProvider.setFollowupNotRequired(false);
                                value.updateTabHome('Follow-Up');
                                saleExProvider.enquiryStatusCount = 0;
                                saleExProvider.enquiriesList.clear();
                                saleExProvider.filterEnquiriesList.clear();
                                DateTime now = DateTime.now();
                                final todayStart =
                                    DateTime(now.year, now.month, now.day);
                                final todayEnd = DateTime(now.year, now.month,
                                    now.day, 23, 59, 59, 999);
                                saleExProvider.setHomeFromDate(now);
                                saleExProvider.setHomeToDate(now);
                                if (!saleExProvider.isHomeListLoading) {
                                  saleExProvider.fetchEnquiries(
                                      userId,
                                      "FOLLOW_UP",
                                      regionId,
                                      saleExProvider.homeSelectedRoute,
                                      todayStart,
                                      todayEnd);
                                }
                              },
                            ),
                          ),
                    sizedBoxWT5,
                    value.currentTabHome == 'Cancelled'
                        ? FittedBox(
                            child: CustomButton(
                              height: isWeb?45:35,
                              text: 'Cancelled',
                              text1: saleExProvider.filterEnquiriesList
                                  .where((e) => e.orderStatus == "CANCEL")
                                  .length
                                  .toString(),
                              fontSize: isWeb?13:11,
                              radius: 12,
                              backgroundColor: blue3F9D,
                              textColor: whiteFFFF,
                              onPressed: () {
                                if (saleExProvider.isHomeListLoading == true) {
                                  return;
                                }
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Cancelled');
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                final tomorrowEnd = DateTime(day.year,
                                    day.month, day.day, 23, 59, 59, 999);
                                saleExProvider.setHomeFromDate(day);
                                saleExProvider.setHomeToDate(day);
                                if (!saleExProvider.isHomeListLoading) {
                                  saleExProvider.fetchEnquiries(
                                      userId,
                                      "SAVED",
                                      regionId,
                                      saleExProvider.homeSelectedRoute,
                                      firstDate,
                                      tomorrowEnd);
                                }
                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              height: isWeb?45:35,
                              fontSize: isWeb?13:11,
                              text: 'Cancelled',
                              text1: saleExProvider.filterEnquiriesList
                                  .where((e) => e.orderStatus == "CANCEL")
                                  .length
                                  .toString(),
                              radius: 12,
                              backgroundColor: greyF3F3,
                              textColor: black0000,
                              onPressed: () {
                                if (saleExProvider.isHomeListLoading == true) {
                                  return;
                                }
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Cancelled');
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                final tomorrowEnd = DateTime(day.year,
                                    day.month, day.day, 23, 59, 59, 999);
                                saleExProvider.setHomeFromDate(day);
                                saleExProvider.setHomeToDate(day);
                                if (!saleExProvider.isHomeListLoading) {
                                  saleExProvider.fetchEnquiries(
                                      userId,
                                      "SAVED",
                                      regionId,
                                      saleExProvider.homeSelectedRoute,
                                      firstDate,
                                      tomorrowEnd);
                                }
                              },
                            ),
                          ),
                  ],
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Consumer2<SalesExecutiveProvider, MainProvider>(
                      builder: (context44, salesExPro, mainPro, child) {
                    return Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          print("clicked first culndedd");
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate: DateTime.now(),
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              // DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              // DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                              DateTime firstDate = DateTime(selectedDate.year,
                                  selectedDate.month, selectedDate.day);
                              DateTime endDate = DateTime(
                                      selectedDate.year,
                                      selectedDate.month,
                                      selectedDate.day,
                                      23,
                                      59,
                                      59,
                                      999)
                                  .toUtc();
                              salesExPro.setHomeFromDate(selectedDate);
                              salesExPro.fetchEnquiries(
                                  userId,
                                  salesExPro.enquiryStatusName(
                                      mainPro.currentTabHome),
                                  regionId,
                                  salesExPro.homeSelectedRoute,
                                  firstDate,
                                  endDate);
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
                                  text: salesExPro.homeFromDate.isNotEmpty
                                      ? salesExPro.homeFromDate
                                      : "From Date",
                                  fontSize: font13),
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
                  Consumer2<SalesExecutiveProvider, MainProvider>(
                      builder: (context44, salesExPro, mainPro, child) {
                    return Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          // print("clicked second culndedd");

                          DateTime now = DateTime.now();
                          DateTime tomorrow = now.add(const Duration(days: 1));
                          selectDateDialogue(
                            context: context,
                            lastDate: mainPro.currentTabHome == 'Follow-Up'
                                ? DateTime(2100)
                                : now,
                            firstDate: DateTime(2015),
                            initialDate: DateTime.now(),
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              if (salesExPro.homeFromDateTime != null) {
                                // if (!selectedDate.isBefore(salesExPro.homeFromDateTime!)) {

                                DateTime endDate = DateTime(
                                    selectedDate.year,
                                    selectedDate.month,
                                    selectedDate.day,
                                    23,
                                    59,
                                    59,
                                    999);
                                salesExPro.setHomeToDate(selectedDate);

                                salesExPro.fetchEnquiries(
                                    userId,
                                    salesExPro.enquiryStatusName(
                                        mainPro.currentTabHome),
                                    regionId,
                                    salesExPro.homeSelectedRoute,
                                    salesExPro.homeFromDateTime,
                                    endDate);
                                // }else{
                                //   showSnackbar(context,"Please select a To Date that is after the From Date");
                                // }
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
                                  text: salesExPro.homeToDate.isNotEmpty
                                      ? salesExPro.homeToDate
                                      : "To Date",
                                  fontSize: font13),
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
            sizedBoxHT10,
            Consumer2<SalesExecutiveProvider, MainProvider>(
              builder: (context58, salesExProvider, mainPro, child) {
                return Padding(
                  padding: const EdgeInsets.only(right: 13, left: 13),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: width * .94,
                    child: SearchBar_Widget(
                      controller: salesExProvider.homeSearchController,
                      fontSize: 11,
                      label: "Search by Building, Customer Name, or Phone",
                      length: width / 1.3,
                      onSubmitted: (text) {
                        salesExProvider.searchEnquiriesList(
                            text, mainPro.currentTabHome);
                      },
                      onChanged: (text) {
                        salesExProvider.searchEnquiriesList(
                            text, mainPro.currentTabHome);
                      },
                      suffixIcon:
                          salesExProvider.homeSearchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.close),
                                  onPressed: () {
                                    salesExProvider.clearTextField();
                                  },
                                )
                              : null,
                    ),
                  ),
                );
              },
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Consumer2<SalesManProvider, SalesExecutiveProvider>(
                  builder: (context15, salesManPro, saleExPro, child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        sizedBoxWT3,
                        SizedBox(
                          child: Row(
                            children: [
                              const Icon(
                                Icons.corporate_fare_outlined,
                                size: 12,
                                color: black0000,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: 'BLD',
                                fontSize: font12,
                                color: grey8181,
                              ),
                            ],
                          ),
                        ),
                        sizedBoxWT3,
                        SizedBox(
                          child: Row(
                            children: [
                              const Image(
                                image: AssetImage('assets/icons/stackIcon.png'),
                                width: 12,
                                color: black0000,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: 'floor',
                                fontSize: font12,
                                color: grey8181,
                              ),
                            ],
                          ),
                        ),
                        // SizedBox(
                        //   child: Row(
                        //     children: [
                        //       const Icon(
                        //         Icons.circle,
                        //         size: 12,
                        //         color: greenCF08,
                        //       ),
                        //       sizedBoxWT3,
                        //       Text_Widget(
                        //         text: 'New',
                        //         fontSize: font12,
                        //         color: grey8181,
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        sizedBoxWT3,
                        SizedBox(
                            child: Row(
                          children: [
                            const Icon(
                              Icons.remove_circle,
                              size: 12,
                              color: red30000,
                            ),
                            sizedBoxWT3,
                            Text_Widget(
                              text: 'DND',
                              fontSize: font12,
                              color: grey8181,
                            ),
                          ],
                        )),
                        sizedBoxWT3,
                        SizedBox(
                          child: Row(
                            children: [
                              const Image(
                                image: AssetImage('assets/petBottles/petBottleCustomerIcon.png'),
                                width: 13,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: 'PET',
                                fontSize: font12,
                                color: grey8181,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    Consumer2<SalesManProvider, SalesExecutiveProvider>(
                        builder: (context15, salesManPro, saleExPro, child) {
                      return StreamBuilder<int>(
                          stream: salesManPro
                              .getNotViewedPendingOrdersStreamSalesExecutive(
                                  saleExPro.homeSelectedRoute,
                                  regionId,
                                  userId),
                          initialData: 0,
                          builder: (context, snapshot) {
                            int notViewedCount = snapshot.data ?? 0;
                            return Stack(
                              children: [
                                Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
                            builder: (context58, salesManPro, salesHomePro, child) {
                              final bool isLoading = salesManPro.isPhoneOrdersLoading;

                              return Container(
                                padding: const EdgeInsets.only(top: 8),
                                child: InkWell(
                                  onTap: isLoading
                                      ? null
                                      : () => runOnce(() async {
                                    salesManPro.setPhoneOrdersLoading(true);

                                    try {
                                      salesManPro.buildingSearchClear();
                                      DateTime now = DateTime.now();
                                      DateTime firstDate =
                                      DateTime(now.year, now.month, now.day);
                                      DateTime endDate = firstDate.add(
                                        const Duration(hours: 23, minutes: 59, seconds: 59),
                                      );

                                      salesManPro.updatePhoneOrderDate(now);
                                      salesManPro.resetSaleState();

                                      await salesExecutiveProvider.fetchCouponRegionWise(region);

                                      await salesManPro.fetchPhoneOrdersForSalesMan(
                                        regionId,
                                        'Sales Executive',
                                        salesExecutiveProvider.homeSelectedRoute,
                                        "PENDING",
                                        firstDate,
                                        endDate,
                                      );

                                      salesHomePro.selectCategoryPhoneOrder('Pending');

                                      callNext(
                                        PhoneOrderScreen(
                                          addedByName: userName,
                                          addedById: userId,
                                          addedByPhone: userPhone,
                                          userRouteNumber:
                                          salesExecutiveProvider.homeSelectedRoute,
                                          fromWhere: 'SALES_EXECUTIVE',
                                          userDesignation: 'Sales Executive',
                                          isFromPhoneOrder: 'YES',
                                        ),
                                        context,
                                      );

                                      await salesManPro.markOrdersAsViewed(userId);
                                    } catch (e) {
                                      print("Error: $e");
                                    } finally {
                                      salesManPro.setPhoneOrdersLoading(false);
                                    }
                                  }),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 9),
                                    margin: const EdgeInsets.symmetric(horizontal: 6),
                                    decoration: BoxDecoration(
                                      color: blue8ED0,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        if (isLoading) ...[
                                          SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2.5,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ] else ...[
                                          Image.asset('assets/icons/order.png', scale: 1.5),
                                        ],
                                        const SizedBox(width: 8),
                                        Text_Widget(
                                          text: isLoading ? "Loading..." : "Phone Orders",
                                          fontSize: 14,
                                          fontweight: wt400,
                                          color: whiteFFFF,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                            ),
                                if (notViewedCount > 0)
                                  Positioned(
                                    right: 3,
                                    top: 3,
                                    child: CircleAvatar(
                                      backgroundColor: const Color.fromARGB(
                                          255, 250, 78, 78),
                                      radius: 10,
                                      child: Text(
                                        notViewedCount.toString(),
                                        // '78',
                                        style: const TextStyle(
                                            color: whiteFFFF, fontSize: 10),
                                      ),
                                    ),
                                  )
                              ],
                            );
                          });
                    }),

                    // Row(
                    //   children: [
                    //     Stack(
                    //       children: [
                    //         Container(
                    //           padding: const EdgeInsets.only(
                    //             top: 5,
                    //           ),
                    //           child: IconTextButton_Widget(
                    //               image: 'assets/icons/order.png',
                    //               label: 'Phone Orders',
                    //               height: height / 24.7,
                    //               width: width / 3.5,
                    //               backgroundColor: blue8ED0,
                    //               onPressed: () {
                    //                 Navigator.push(
                    //                     context,
                    //                     MaterialPageRoute(
                    //                         builder: (context) =>
                    //                             PhoneOrder2Screen()));
                    //               }),
                    //         ),
                    //         showPhoneOrderCount == true
                    //             ? Positioned(
                    //                 right: 0,
                    //                 top: 0,
                    //                 child: CircleAvatar(
                    //                   backgroundColor:
                    //                       const Color.fromARGB(255, 250, 78, 78),
                    //                   radius: 8.5,
                    //                   child: Text(
                    //                     phoneOrderCount.toString(),
                    //                     style: const TextStyle(
                    //                         color: whiteFFFF, fontSize: 10),
                    //                   ),
                    //                 ),
                    //               )
                    //             : SizedBox()
                    //       ],
                    //     ),
                    //   ],
                    // )
                  ],
                );
              }),
            ),
            Consumer<MainProvider>(builder: (context56, value, child) {
              return value.currentTabHome == 'Follow-Up'
                  ? FollowUpHomeScreen_salesExecutive(
                      userId: userId,
                      userName: userName,
                      userPhone: userPhone,
                      region: region,
                      regionId: regionId,
                    )
                  : EnquiryHomeScreen_salesExecutive(
                      userId: userId,
                      userName: userName,
                      userPhone: userPhone,
                      region: region,
                      regionId: regionId,
                      isCancelled: value.currentTabHome == 'Cancelled',
                    );

              // value.currentTabHome == 'Enquiries'
              //   ? EnquiryHomeScreen_salesExecutive()
              //   : value.currentTabHome == 'Sales'
              //       ? SalesHomeScreen_salesExecutive()
              //       : FollowUpHomeScreen_salesExecutive();
            }),
            sizedBoxHT10
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
      floatingActionButton:
          Consumer<MainProvider>(builder: (context56, value, child) {
        return value.currentTabHome != 'Enquiries'
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsets.only(bottom: 10.0, right: 10),
                child: Consumer<SalesExecutiveProvider>(
                    builder: (context2, provider, child) {
                  return FloatingActionButton(
                    shape: const CircleBorder(),
                    backgroundColor: blue3F9D,
                    onPressed: () => runOnce(() async {
                      provider.setAddEnquiryLoading(true);
                      try {
                        provider.clearCalenderController();
                        provider.setHomeRouteForEnquiryRoute();
                        provider.clearAddEnquiryControllers();
                        await provider.fetchCouponRegionWise(region);
                        provider.fetchSuppliers();

                        // provider.fetchPetBottlesAndAccessories(region);
                        provider.fetchPetBottlesAndAccessories(region);
                        await provider.fetchLocation(provider.homeSelectedRoute, region);
                        provider.updateIndex('Residence Customer');
                        provider.setSelectedCategory('Residence Customer');
                        provider.fetchWaterPriceByRegion();
                        provider.fetchBuildings(region, provider.homeSelectedRoute, '', fromLoc: true);

                        print(provider.homeSelectedRoute);
                        print("ddddddddddexecccccccccc");
                        callNext(
                            EnquiryButtonTabScreen(
                              userId: userId,
                              userName: userName,
                              userPhone: userPhone,
                              customerPhone: "customerPhone",
                              region: region,
                              regionId: regionId,
                              fromWhere: 'NEW',
                              enquiryId: '',
                              userJobRole: 'Sales Executive',
                              taskId: taskId,
                              isFromTask: false,
                              customerId: '',
                              logId: '',
                              callType: '',
                              isFromCustReq: false,
                            ),
                            context);
                      } catch (e) {
                        print(e);
                      } finally {
                        provider.setAddEnquiryLoading(false);
                      }
                    }),
                    child: provider.isAddEnquiryLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ))
                        : const Icon(
                            Icons.add,
                            color: whiteFFFF,
                          ),
                  );
                }),
              );
      }),
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final FontWeight? fontweight;
  final String text1;
  final double radius;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;
  double? width;
  double? height;
  double? fontSize;

  CustomButton({
    Key? key,
    required this.text,
    required this.text1,
    required this.radius,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
    this.width,
    this.height,
    this.fontSize,
    this.fontweight,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        height: height ?? 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: backgroundColor,
        ),
        child: Consumer<MainProvider>(builder: (context1, val, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              val.currentTabHome == text
                  ? Row(
                      children: [
                        Text_Widget(
                          text: text,
                          fontSize: fontSize ?? font13,
                          fontweight: fontweight,
                          color: textColor,
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 3, bottom: 4, top: 4),
                          child: CircleAvatar(
                            backgroundColor: white24,
                            radius: radius,
                            child: Text_Widget(
                              text: text1,
                              fontSize: fontSize ?? font12,
                              color: textColor,
                            ),
                          ),
                        )
                      ],
                    )
                  : Text_Widget(
                      text: text,
                      fontSize: fontSize ?? font13,
                      fontweight: fontweight,
                      color: textColor,
                    ),
            ],
          );
        }),
      ),
    );
  }
}
