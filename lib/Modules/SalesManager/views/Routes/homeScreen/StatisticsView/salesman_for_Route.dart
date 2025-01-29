import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../controllers/Salesman/salesmanController_SalesManager.dart';
import '../../../SalesManScreen/Views/Customer/CustomersSalesman_salesManager.dart';
import '../../../SalesManScreen/Views/VehicleStatus.dart';
import '../../../SalesManScreen/Widgets/CustomeTabbarthree.dart';
import '../../../SalesManScreen/Widgets/LinearProgressIndicator.dart';
import '../../../SalesManScreen/Widgets/PendingSalesmenList_Salesmanager.dart';
import '../../../SalesManScreen/Widgets/cancelledOrderList_salesmenSalesmanager.dart';
import '../../../SalesManScreen/Widgets/completedSalesmenList_salesmanager.dart';
import '../edit_saleman_for_route.dart';

class SalesManForRoute extends StatelessWidget {
  String personName;
  String personImage;
  List<String> personRoute;
  SalesManForRoute({super.key,required this.personName,required this.personImage,required this.personRoute});

  @override
  Widget build(BuildContext context) {
    final phoneOrderProvider =
        Provider.of<SalesmanController_SalesManager>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Salesman",
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13),
          child: Column(
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () {
                    // callNext(Driverview(), context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 15),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                height: height / 12,
                                width: width / 5.8,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image:  DecorationImage(
                                      image: AssetImage(
                                       personImage
                                      ),
                                      fit: BoxFit.fill),
                                ),
                              ),
                              sizedBoxWT5,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                         Text_Widget(
                                          text: personName,
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        InkWell(
                                          onTap: () {
                                            callNext(
                                                const EditSalesManForRoute(),
                                                context);
                                          },
                                          child: Image.asset(
                                            "assets/images/edits.png",
                                            scale: 4,
                                          ),
                                        ),
                                      ],
                                    ),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "EMP ID ",
                                            style: GoogleFonts.poppins(
                                              fontSize: 10,
                                              color: grey5454,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          TextSpan(
                                            text: "1030",
                                            style: GoogleFonts.poppins(
                                              fontSize: 12,
                                              color: blue008E,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxWT3,
                                    const Text_Widget(
                                      text: "055 7483347",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: grey5454,
                                    ),
                                    sizedBoxWT3,
                                    const Text_Widget(
                                      text: "EID 784 9876 1234567 1",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                // padding: const EdgeInsets.symmetric(
                                //     horizontal: 15, vertical: 6),
                                padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(26),
                                    bottomRight: Radius.circular(26),
                                  ),
                                  color: blueDBF3,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text_Widget(
                                        text: "In charge Route",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: blue2C3F),
                                    sizedBoxWT5,
                                    ...personRoute.map((route) {
                                      return  Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius:
                                            BorderRadius.circular(18)),
                                        child:  Center(
                                          child: Text_Widget(
                                            text: route,
                                            fontSize: 12,
                                            fontweight: FontWeight.w400,
                                            color: Colors.black,
                                          ),
                                        ),
                                      );
                                    },).toList(),
                                  ],
                                ),
                              ),
                              Consumer<SalesmanController_SalesManager>(
                                builder: (context,lValue,child) {
                                  return Row(
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          lValue.launchGoogleMaps();
                                        },
                                        child: Image.asset(
                                          'assets/mapButton.png',
                                          scale: 4,
                                        ),
                                      ),
                                      sizedBoxWT5,
                                      InkWell(
                                        onTap: () {
                                          lValue.launchWhatsApp();
                                        },
                                        child: Image.asset(
                                          'assets/whatsAppButton.png',
                                          scale: 4,
                                        ),
                                      ),
                                      sizedBoxWT5,
                                      InkWell(
                                        onTap: () {
                                          lValue.launchPhoneDialer();
                                        },
                                        child: Image.asset(
                                          'assets/callButton.png',
                                          scale: 4,
                                        ),
                                      ),
                                    ],
                                  );
                                }
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              sizedBoxHT5,
              ///calender
              Container(
                padding: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
                child: const HorizontalCalendar(),
              ),
              sizedBoxHT10,
              ///progressbar
              ProgressBarListWidget(
                width: MediaQuery.of(context).size.width,
                whiteFFFF: Colors.white,
                blue2C3F: Colors.blue,
                greenC759: Colors.green,
                red3B30: Colors.red,
                blue32AD: Colors.lightBlue,
                grey5454: Colors.grey,
                blueDBF3: Colors.blue[200]!,
                black1111: Colors.black,
              ),
              // Linearprogressindicator(),
              // DeliveryProgressIndicator(
              //   cancelledCount: 32,
              //   deliveredCount: 63,
              //   pendingCount: 5,
              // ),
              sizedBoxHT10,
              ///service agreement and lost adjustment
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.only(left: 18),
                    height: height / 13,
                    width: width / 2.3,
                    decoration: BoxDecoration(
                        color: blueEEF8,
                        borderRadius: BorderRadius.circular(13)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          "assets/icons/ServiceAgreementIcon.png",
                          color: blue8ED0,
                        ),
                        sizedBoxWT10,
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "8",
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            ),
                            Text_Widget(
                              text: "Service Agreements",
                              fontSize: font10,
                              fontweight: wt500,
                              color: grey5454,
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(left: 18),
                    height: height / 13,
                    width: width / 2.3,
                    decoration: BoxDecoration(
                        color: blueEEF8,
                        borderRadius: BorderRadius.circular(13)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          "assets/icons/LostAdjustments.png",
                          scale: 3,
                        ),
                        sizedBoxWT10,
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "1",
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            ),
                            Text_Widget(
                              text: "Lost Adjustments",
                              fontSize: font10,
                              fontweight: wt500,
                              color: grey5454,
                            )
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
              sizedBoxHT18,
              ///vehicle status,customers, report
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                width: width / 1,
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        InkWell(
                          onTap: () {
                            callNext(
                                const VehicleSatusForSalesman_ForSalesManager(),
                                context);
                          },
                          child: Container(
                            width: width / 7.5,
                            height: height / 16,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: blue8ED0),
                            child: Image.asset(
                              "assets/icons/vehicleStatus_icon.png",
                              scale: 2,
                            ),
                          ),
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "Vehicle Status",
                          fontSize: font13,
                          fontweight: wt400,
                          color: black1111,
                        )
                      ],
                    ),
                    Column(
                      children: [
                        InkWell(
                          onTap: () {
                            callNext(const CustomersSalesman_salesManager(),
                                context);
                          },
                          child: Container(
                              width: width / 7.5,
                              height: height / 16,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: blue8ED0),
                              child: const Icon(
                                Icons.person_2_outlined,
                                color: whiteFFFF,
                                size: 28,
                              )),
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "Customers",
                          fontSize: font13,
                          fontweight: wt400,
                          color: black1111,
                        )
                      ],
                    ),
                    Column(
                      children: [
                        InkWell(
                          onTap: () {
                            callNext(
                                const SalesReportScreen(
                                  showAppBar: true,
                                ),
                                context);
                          },
                          child: Container(
                              width: width / 7.5,
                              height: height / 16,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: blue8ED0),
                              child: Image.asset(
                                "assets/icons/salesReport_Icon.png",
                                scale: 2,
                                color: whiteFFFF,
                              )),
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: " Report",
                          fontSize: font13,
                          fontweight: wt400,
                          color: black1111,
                        )
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              CustomTabBarThree(
                showServiceTab: false,
                onCategorySelected: (category) {
                  phoneOrderProvider.onCategorySelected(category);
                },
              ),
              sizedBoxHT10,
              ///search
              const SearchBar_Widget(
                label: "Search",
              ),
              // sizedBoxHT28,
              sizedBoxHT18,
              getContentForSelectedCategory(
                phoneOrderProvider.selectedCategory2,
              ),
              sizedBoxHT10,
            ],
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    category != "Pending" && category != "Cancelled";

    switch (category) {
      case "Pending":
        // return CompactModePendingDeliveryCardList();
        return const PendingSalesmenList_Salesmanager();
      case "Completed":
        return const completedSalesmenList_salesmanager();
      case "Cancelled":
        return const cancelledOrderList_salesmenSalesmanager();
      // return CancelledOrdersList_Driver();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
