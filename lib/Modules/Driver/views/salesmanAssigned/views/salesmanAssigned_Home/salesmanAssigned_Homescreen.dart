// ignore: file_names

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Widgets/HomeTabBars.dart';
import 'package:riviere/Modules/Driver/expandedModeCancelledList.dart';
import 'package:riviere/Modules/Driver/expandedModeCompletedListForDriver.dart';
import 'package:riviere/Modules/Driver/expandedModependingListForDriver.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Salesman/views/homeScreen/widgets/customTabBar.dart';
import '../reportScreen/reportsScreen_ForDriver.dart';

class SalesmanAssignedHomeScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   SalesmanAssignedHomeScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Consumer<MainProvider>(builder: (context, val, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT10,
                CustomTabBarHome(
                  onCategorySelected: (category) {
                    val.setSelectedSalesmanCategory(category);
                  },
                ),
                sizedBoxHT15,
                SizedBox(
                  height: 45,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 9,
                        child: SearchBar_Widget(
                          label: 'Search',
                          length: width / 1.6,
                        ),
                      ),
                      sizedBoxWT5,
                      Expanded(
                        flex: 5,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ReportScreenForDriver(),
                                ));
                          },
                          child: Container(
                            height: 45,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: blue8ED0,
                            ),
                            child: FittedBox(
                              child: Row(
                                children: [
                                  Image.asset("assets/icons/inventory_Icon.png",
                                      scale: 3),
                                  sizedBoxWT8,
                                  Text_Widget(
                                    text: "Sales Report",
                                    fontSize: 13,
                                    fontweight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.corporate_fare_outlined,
                      size: 12,
                      color: black0000,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: 'Building',
                      fontSize: font12,
                      color: grey8181,
                    ),
                    sizedBoxWT5,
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
                    sizedBoxWT5,
                    const Icon(
                      Icons.circle,
                      size: 12,
                      color: greenCF08,
                    ),
                    sizedBoxWT3,
                    Text_Widget(
                      text: 'New',
                      fontSize: font12,
                      color: grey8181,
                    ),
                    sizedBoxWT5,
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
                    sizedBoxWT5,
                  ],
                ),
                sizedBoxHT28,
                // Row(
                //   children: [
                //     Expanded(
                //       child: TextFormField(
                //         decoration: InputDecoration(
                //           border: OutlineInputBorder(
                //             borderSide: BorderSide.none,
                //             borderRadius: BorderRadius.circular(12),
                //           ),
                //           hintText: "Search Customer",
                //           contentPadding: EdgeInsets.only(top: 5),
                //           hintStyle: TextStyle(
                //               color: grey5454, fontWeight: FontWeight.w400),
                //           fillColor: whiteFFFF,
                //           filled: true,
                //           prefixIcon: const Icon(Icons.search),
                //         ),
                //       ),
                //     ),
                //     sizedBoxWT10,
                //     // Modesection(),
                //   ],
                // ),

                // const DeliveryInfoCardWidgets(
                //     showFloorToggleButton: false,
                //     showDeliveryButton: false,
                //     locationName: "109 A - SHADIYA STC BUILDING",
                //     bottleCount: '100'),
                // sizedBoxHT10,

                Consumer<MainProvider>(
                  builder: (context, categoryProvider, child) {
                    return getContentForSelectedCategory(
                        categoryProvider.selectedSalesmanCategory);
                  },
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return expandedModependingListForDriver(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,);
            // return SalesmanAssignedOrderDetails(
            //   isCancelled: false,
            // );
          },
        );
      case "Completed":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return expandedModeCompletedListForDriver(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,);
            // return const Padding(
            //   padding: EdgeInsets.only(bottom: 10),
            //   child: SalesmanAssignedOrderDetails(
            //     isCancelled: false,
            //   ),
            // );
          },
        );
      case "Cancelled":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return expandedModeCancelledList(addedByName: addedByName,addedByPhone: addedByPhone,addedById: addedById,);
            // return const Padding(
            //   padding: EdgeInsets.only(bottom: 10),
            //   child: SalesmanAssignedOrderDetails(
            //     isCancelled: true,
            //   ),
            // );
          },
        );
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
