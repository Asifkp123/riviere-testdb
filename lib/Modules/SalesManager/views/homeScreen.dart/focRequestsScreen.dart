import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/approvedFOCRequestsScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/pendingFOCRequestsScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Widgets/CustomTabBar_ForRoute.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';

class FocRequestsScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
  String addedRegionId;

   FocRequestsScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion,required this.addedRegionId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Appbar_Widget(
        title: "FOC Requests",
        fontSize: 16,
        fontWeight: wt600,
      ),
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer<MainProvider>(builder: (context, value, child) {
          String selectedCategory = value.selectedFocScreenCategory;
          return Column(
            children: [
              // Consumer<SalesManagerMainProvider>(
              //     builder: (context32,salesManagerPro,child) {
              //     return CustomToggleSwitchForRoute(
              //       categories: const ['Pending', 'Approved'],
              //       selectedCategory: selectedCategory,
              //       onCategorySelected: (category) {
              //         value.setFocScreenCategory(category);
              //       },
              //       onToggleIndexChanged: (index)async {
              //         DateTime day = DateTime.now();
              //         DateTime firstDate = DateTime(day.year, day.month, day.day);
              //         DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
              //         value.setPageIndex;
              //         if(  selectedCategory=='Pending'){
              //           salesManagerPro.selectedRoute='';
              //           salesManagerPro.salesReportFromDate='';
              //           salesManagerPro.salesReportToDate='';
              //           await salesManagerPro.fetchFOCStatusWiseData(addedRegion,'PENDING',firstDate,endDate);
              //         }else{
              //           salesManagerPro.selectedRoute='';
              //           salesManagerPro.salesReportFromDate='';
              //           salesManagerPro.salesReportToDate='';
              //           await salesManagerPro.fetchFOCStatusWiseData(addedRegion,'APPROVED',firstDate,endDate);
              //         }
              //         },
              //     );
              //   }
              // ),
              Consumer<SalesManagerMainProvider>(
                builder: (context, salesManagerPro, child) {
                  return salesManagerPro.isLoadingForFoc
                      ? const Center(
                    child: CircularProgressIndicator(),
                  )
                      : CustomToggleSwitchForRoute(
                    categories: const ['Pending', 'Approved'],
                    selectedCategory: selectedCategory,
                    onCategorySelected: (category) {
                      value.setFocScreenCategory(category);
                    },
                    onToggleIndexChanged: (index) {
                      Future.microtask(() async {
                        DateTime day = DateTime.now();
                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(
                            const Duration(hours: 23, seconds: 59, minutes: 59));

                        value.setPageIndex;

                        salesManagerPro.setLoading(true);
                        salesManagerPro.selectedRoute = '';
                        salesManagerPro.salesReportFromDate = '';
                        salesManagerPro.salesReportToDate = '';

                        if (selectedCategory == 'Pending') {
                          await salesManagerPro.fetchFOCStatusWiseData(
                              addedRegion, 'PENDING', firstDate, endDate);
                        } else {
                          await salesManagerPro.fetchFOCStatusWiseData(
                              addedRegion, 'APPROVED', firstDate, endDate);
                        }

                        salesManagerPro.setLoading(false);
                      });
                    },
                  );
                },
              ),

              Expanded(
                child:
                    _getContentForSelectedCategory(selectedCategory, context,addedById,addedByName,addedByPhone),
              )
            ],
          );
        }),
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context,String addedById,String addedByName,String addedByPhone) {
    switch (category) {
      case "Pending":
        return PendingFocRequestsScreen(addedById: addedById,addedByName: addedByName,addedByPhone: addedByPhone, addedRegion:addedRegion ,regionId:addedRegionId);
      case "Approved":
        return ApprovedFocRequestsScreen(addedRegion: addedRegion,);
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}

class CustomerCardWidgetForSalesManager extends StatelessWidget {
  const CustomerCardWidgetForSalesManager(
      {super.key,
      this.roomType,
      this.roomNumber,
      this.customereName,
      this.customerPhone,
      this.customerId,
      this.floor,
      this.building,
      this.price,
      this.bottlecount,
      this.customerlat,
      this.customerlong,
      this.routenumber,
      this.showContactButtons});
  final String? roomType;
  final String? roomNumber;
  final String? customereName;
  final String? customerPhone;
  final String? customerId;
  final String? floor;
  final String? building;
  final String? price;
  final String? bottlecount;
  final String? customerlat;
  final String? customerlong;
  final String? routenumber;
  final bool? showContactButtons;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: height / 13,
                    width: width / 5.5,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      color: blue8ED0,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text_Widget(
                          text: roomType ?? 'Room',
                          fontSize: font14,
                          color: whiteFFFF,
                          fontweight: wt500,
                        ),
                        Text_Widget(
                          text: roomNumber?? '',
                          fontSize: 20,
                          fontweight: wt700,
                          color: whiteFFFF,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: -2,
                    left: 20,
                    right: 20,
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(2),
                          bottomRight: Radius.circular(2)),
                      child: Container(
                        height: 4,
                        width: 15,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Stack(
                children: [
                  Container(
                    height: height / 30,
                    width: width / 5.5,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                      color: blue8ED0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/icons/water_bottle.png",
                          scale: 3.5,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: bottlecount??"",
                          fontSize: font16,
                          color: whiteFFFF,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: -2,
                    left: 15,
                    right: 15,
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(2),
                          topRight: Radius.circular(2)),
                      child: Container(
                        height: 4,
                        width: 20,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
          SizedBox(
            width: 14,
          ),
          Expanded(
            child: Column(
              children: [
                Container(
                  // width: width / 1.44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromARGB(125, 244, 244, 245),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                          text: customereName ?? 'Customer Name',
                          color: black0000,
                          fontweight: wt500,
                          fontSize: font13),
                      sizedBoxHT5,
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: customerPhone??"",
                                fontSize: font13,
                                color: grey5A5A,
                              ),
                              Text_Widget(
                                text:customerId??"",
                                fontSize: font13,
                                color: grey5A5A,
                              ),
                            ],
                          ),
                          showContactButtons == true
                              ? Expanded(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          print('map Button clicked');
                                          final double latitude = double.tryParse(customerlat.toString()) ?? 0.0;
                                          final double longitude = double.tryParse(customerlong.toString()) ?? 0.0;

                                          launchMaps(latitude, longitude);
                                        },
                                        child: Image.asset(
                                          'assets/mapButton.png',
                                          scale: 2.7,
                                        ),
                                      ),
                                      //sizedBoxWT5,
                                      InkWell(
                                        onTap: () {
                                          whatsappLaunch(number:customerPhone, message: '');
                                        },
                                        child: Image.asset(
                                          'assets/whatsAppButton.png',
                                          scale: 2.8,
                                        ),
                                      ),
                                      //sizedBoxWT5,
                                      InkWell(
                                        onTap: () {
                                          launchUrl(Uri.parse("tel://$customerPhone"));
                                        },
                                        child: Image.asset(
                                          'assets/callButton.png',
                                          scale: 2.6,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : SizedBox()
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 13,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// Left part wrapped in Flexible and horizontal scroll
                    Flexible(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(42),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.corporate_fare_outlined,
                                    color: black0000,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 2),
                                  Text_Widget(
                                    text: building ?? "",
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(42),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    "assets/icons/route-03New.png",
                                    color: Colors.black,
                                    scale: 4,
                                  ),
                                  const SizedBox(width: 2),
                                  Text_Widget(
                                    text: floor ?? '',
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(42),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.route,
                                    color: black0000,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 2),
                                  Text_Widget(
                                    text: routenumber ?? "0",
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// Price on the right side
                    Text_Widget(
                      text: price != null ? '$price AED' : '',
                      fontSize: font16,
                      fontweight: wt600,
                      color: blue3F9D,
                    ),
                  ],
                )

              ],
            ),
          ),
        ],
      ),
    );
  }
}
