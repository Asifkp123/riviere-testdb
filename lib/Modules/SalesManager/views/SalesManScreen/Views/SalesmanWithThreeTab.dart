import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_saleman_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/CustomeTabbarthree.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/PendingSalesmenList_Salesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/cancelledOrderList_salesmenSalesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/completedSalesmenList_salesmanager.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import '../Widgets/LinearProgressIndicator.dart';
import 'Customer/CustomersSalesman_salesManager.dart';
import 'VehicleStatus.dart';

class SalesmanWithThreeTab extends StatelessWidget {
  const SalesmanWithThreeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final phoneOrderProvider =
        Provider.of<SalesmanProvider_SalesManager>(context);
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
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () {},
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
                                height: height / 11,
                                width: width / 5,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image: DecorationImage(
                                      image: AssetImage(
                                        "assets/images/Rahman.png",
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
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: "Ahsan Abdullah",
                                              fontSize: 14,
                                              fontweight: FontWeight.w500,
                                              color: black1111,
                                            ),
                                            RichText(
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: "EMP ID ",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 10,
                                                      color: grey5454,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: "1030",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 12,
                                                      color: blue008E,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Text_Widget(
                                              text: "055 7483347",
                                              fontSize: 10,
                                              fontweight: FontWeight.w400,
                                              color: grey5454,
                                            ),
                                            Text_Widget(
                                              text: "EID 784 9876 1234567 1",
                                              fontSize: 10,
                                              fontweight: FontWeight.w400,
                                              color: grey5454,
                                            ),
                                          ],
                                        ),
                                        Flexible(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  callNext(
                                                      EditSalesManForRoute(),
                                                      context);
                                                },
                                                child: Image.asset(
                                                  "assets/images/edits.png",
                                                  scale: 4,
                                                ),
                                              ),
                                              sizedBoxHT10,
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  sizedBoxWT5,
                                                  Image.asset(
                                                    'assets/mapButton.png',
                                                    scale: 2.9,
                                                  ),
                                                  //sizedBoxWT5,
                                                  Image.asset(
                                                    'assets/whatsAppButton.png',
                                                    scale: 3.1,
                                                  ),
                                                  //sizedBoxWT5,
                                                  Image.asset(
                                                    'assets/callButton.png',
                                                    scale: 2.8,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),

                                        // Column(
                                        //   children: [
                                        //     InkWell(
                                        //       onTap: () => callNext(
                                        //           EditSalesManForRoute(), context),
                                        //       child: Image.asset(
                                        //         "assets/images/edits.png",
                                        //         scale: 4,
                                        //       ),
                                        //     ),
                                        //     Expanded(
                                        //       child: Row(
                                        //         mainAxisAlignment:
                                        //         MainAxisAlignment.spaceEvenly,
                                        //         children: [
                                        //           Image.asset(
                                        //             'assets/mapButton.png',
                                        //             scale: 2.8,
                                        //           ),
                                        //           //sizedBoxWT5,
                                        //           Image.asset(
                                        //             'assets/whatsAppButton.png',
                                        //             scale: 2.8,
                                        //           ),
                                        //           //sizedBoxWT5,
                                        //           Image.asset(
                                        //             'assets/callButton.png',
                                        //             scale: 2.6,
                                        //           ),
                                        //         ],
                                        //       ),
                                        //     ),
                                        //   ],
                                        // ),
                                      ],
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
                                padding: EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 6),
                                decoration: BoxDecoration(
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
                                    Text_Widget(
                                        text: "In charge Route",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: blue2C3F),
                                    sizedBoxWT5,
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(18)),
                                      child: Center(
                                        child: Text_Widget(
                                          text: "102",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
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
              Container(
                padding: EdgeInsets.symmetric(vertical: 17),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
                child: HorizontalCalendar(),
              ),
              sizedBoxHT10,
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

              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.only(left: 18),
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
                    padding: EdgeInsets.only(left: 18),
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
              Container(
                padding: EdgeInsets.symmetric(horizontal: 5, vertical: 16),
                // height: height / 7,
                width: width / 1,
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
                child: SizedBox(
                  height: 50,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            callNext(VehicleSatusForSalesman_ForSalesManager(),
                                context);
                          },
                          child: Container(
                            height: 50,
                            // width: width / 7.5,
                            // height: height / 16,
                            padding: EdgeInsets.symmetric(
                                horizontal: 5, vertical: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: blue8ED0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/icons/vehicleStatus_icon.png",
                                  scale: 2,
                                ),
                                Text_Widget(
                                  text: "Vehicle\n Status",
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: whiteFFFF,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            callNext(CustomersSalesman_salesManager(), context);
                          },
                          child: Container(
                              height: 50,
                              // width: width / 7.5,
                              // height: height / 16,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 10),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: blue8ED0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.person_2_outlined,
                                    color: whiteFFFF,
                                    size: 24,
                                  ),
                                  Text_Widget(
                                    text: "Customers",
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: whiteFFFF,
                                  )
                                ],
                              )),
                        ),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            callNext(
                                SalesReportScreen(
                                  showAppBar: true,
                                ),
                                context);
                          },
                          child: Container(
                              height: 50,
                              // width: width / 7.5,
                              // height: height / 16,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 10),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: blue8ED0),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/icons/salesReport_Icon.png",
                                    scale: 2,
                                    color: whiteFFFF,
                                  ),
                                  Text_Widget(
                                    text: " Report",
                                    fontSize: font12,
                                    fontweight: wt400,
                                    color: whiteFFFF,
                                  )
                                ],
                              )),
                        ),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
              CustomTabBarThree(
                showServiceTab: false,
                onCategorySelected: (categoryn) {
                  phoneOrderProvider.setSalesMenCategory(categoryn);
                },
              ),
              sizedBoxHT10,
              const SearchBar_Widget(
                label: "Search",
              ),
              // sizedBoxHT28,
              sizedBoxHT18,
              getContentForSelectedCategory(
                phoneOrderProvider.selectedSalesMenCategory,
              ),
              sizedBoxHT35,
            ],
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String categoryn) {
    // Condition to display the "Phone Order" button for specific categories
    bool showPhoneOrderButton =
        categoryn != "Pending" && categoryn != "Cancelled";

    switch (categoryn) {
      case "Pending":
        // return CompactModePendingDeliveryCardList();
        return PendingSalesmenList_Salesmanager();
      case "Completed":
        return completedSalesmenList_salesmanager();
      case "Cancelled":
        return cancelledOrderList_salesmenSalesmanager();
      // return CancelledOrdersList_Driver();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
