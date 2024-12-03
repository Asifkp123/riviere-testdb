// ignore: file_names

import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:provider/provider.dart';
import '../../../../../Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import '../../../../../Salesman/views/homeScreen/widgets/modeSection.dart';
import '../reportScreen/reportsScreen_ForDriver.dart';
import '../widgets/salesmanAssigned_Orderdetails.dart';

class SalesmanAssignedHomeScreen extends StatelessWidget {
  const SalesmanAssignedHomeScreen({super.key});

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
                CustomTabBar(
                  onCategorySelected: (category) {
                    val.setSelectedSalesmanCategory(category);
                  },
                ),
                sizedBoxHT10,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SearchBar_Widget(
                      label: 'Search',
                      length: width / 1.6,
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ReportScreenForDriver(),
                            ));
                      },
                      child: Container(
                        height: height / 18.5,
                        width: width / 3.35,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: blue8ED0,
                        ),
                        child: Row(
                          children: [
                            Image.asset("assets/icons/inventory_Icon.png",
                                scale: 3),
                            sizedBoxWT10,
                            const Text_Widget(
                              text: "Reports",
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT28,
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
                Row(
                  children: [
                    Container(
                      width: width / 2.25,
                      height: height / 18,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: blue3F9D,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/icons/ExpandModeIcon.png',
                            scale: 2.5,
                            color: whiteFFFF,
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "Expand Mode",
                            fontSize: font14,
                            fontweight: wt400,
                            color: whiteFFFF,
                          )
                        ],
                      ),
                    ),
                    sizedBoxWT10,
                    Container(
                      width: width / 2.25,
                      height: height / 18,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/icons/compactModeIcon.png',
                            scale: 2.5,
                            color: blue3F9D,
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "Compact Mode",
                            fontSize: font14,
                            fontweight: wt400,
                            color: blue3F9D,
                          )
                        ],
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                const DeliveryInfoCardWidgets(
                    showFloorToggleButton: false,
                    showDeliveryButton: false,
                    locationName: "109 A - SHADIYA STC BUILDING",
                    bottleCount: '100'),
                sizedBoxHT10,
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
            return const Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: SalesmanAssignedOrderDetails(
                isCancelled: false,
              ),
            );
          },
        );
      case "Completed":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: SalesmanAssignedOrderDetails(
                isCancelled: false,
              ),
            );
          },
        );
      case "Cancelled":
        return ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 10),
              child: SalesmanAssignedOrderDetails(
                isCancelled: true,
              ),
            );
          },
        );
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
