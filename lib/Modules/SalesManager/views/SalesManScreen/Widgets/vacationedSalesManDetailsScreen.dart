import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_saleman_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/Customer/CustomersSalesman_salesManager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/VehicleStatus.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/CustomeTabbarthree.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/PendingSalesmenList_Salesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/cancelledOrderList_salesmenSalesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/completedSalesmenList_salesmanager.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../Widgets/LinearProgressIndicator.dart';

class VacationedSalesManDetailsScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   VacationedSalesManDetailsScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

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
          padding: const EdgeInsets.symmetric(horizontal: 13),
          child: Column(
            children: [
              sizedBoxHT10,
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
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 90,
                            width: width / 3.8,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              image: DecorationImage(
                                  image: AssetImage(
                                    "assets/images/personimg.png",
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
                                      text: "Ahsan Abdullah",
                                      fontSize: 14,
                                      fontweight: FontWeight.w500,
                                      color: black1111,
                                    ),
                                    InkWell(
                                      onTap: () {
                                        callNext(
                                            EditSalesManForRoute(), context);
                                      },
                                      child: Image.asset(
                                        "assets/images/edits.png",
                                        scale: 4,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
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
                                        Text_Widget(
                                          text: "055 7483347",
                                          fontSize: 10,
                                          fontweight: FontWeight.w400,
                                          color: grey5454,
                                        ),
                                        sizedBoxWT3,
                                        Text_Widget(
                                          text: "EID 784 9876 123",
                                          fontSize: 10,
                                          fontweight: FontWeight.w400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                    Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Image.asset(
                                            'assets/mapButton.png',
                                            scale: 2.8,
                                          ),
                                          //sizedBoxWT5,
                                          Image.asset(
                                            'assets/whatsAppButton.png',
                                            scale: 2.8,
                                          ),
                                          //sizedBoxWT5,
                                          Image.asset(
                                            'assets/callButton.png',
                                            scale: 2.8,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "Start : ",
                                            style: GoogleFonts.poppins(
                                              fontSize: 10,
                                              color: grey5454,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          TextSpan(
                                            text: "01-12-2024",
                                            style: GoogleFonts.poppins(
                                              fontSize: 11,
                                              color: black0000,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxWT5,
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "End : ",
                                            style: GoogleFonts.poppins(
                                              fontSize: 10,
                                              color: grey5454,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          TextSpan(
                                            text: "04-12-2024",
                                            style: GoogleFonts.poppins(
                                              fontSize: 11,
                                              color: black0000,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 2),
                                  decoration: BoxDecoration(
                                      color: Colors.orange[100],
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Text_Widget(
                                    text: "On Vacation",
                                    fontSize: 12,
                                    fontweight: FontWeight.w600,
                                    color: Colors.orange[700],
                                  ),
                                ),
                              ],
                            ),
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
                child: HorizontalCalendar(staffRegionId: '',),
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
                            callNext(CustomersSalesman_salesManager(addedById: addedById, addedByName: addedByName, addedByPhone: addedByPhone,staffRoute: '123',), context);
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
                                  showAppBar: true, userId: '', route: '', fromWhere: '',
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
              sizedBoxHT15,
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
        return PendingSalesmenList_Salesmanager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedRegion: '',);
      case "Completed":
        return completedSalesmenList_salesmanager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedRegion: '',);
      case "Cancelled":
        return cancelledOrderList_salesmenSalesmanager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedRegion: '',);
      // return CancelledOrdersList_Driver();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
