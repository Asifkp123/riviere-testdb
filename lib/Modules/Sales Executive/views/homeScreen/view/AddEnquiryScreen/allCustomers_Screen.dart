import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/customerDetails_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/phoneOrder2_Screen.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/filter_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/containerWidgets/homeContainer_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../controller/salesExecutiveHomeScreenProvider.dart';

class AllCustomersScreen extends StatelessWidget {
  AllCustomersScreen({super.key});

  final List<String> customers = [
    "Normal Customer",
    "Corporate Customer",
    "Watchman",
    "Shop"
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<SalesExecutiveHomeScreenProvider>(
        builder: (context, sePro, child) {
      return Column(
        children: [
          sizedBoxHT10,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: SearchBar_Widget(
              label: 'Search',
              controller: sePro.searchController,
              containerWidget: sePro.selectedContainer.isNotEmpty
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        sizedBoxWT5,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text_Widget(
                            text: sePro.selectedContainer,
                            fontSize: font14,
                            fontweight: wt400,
                            color: blue3F9D,
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.close, color: blue3F9D),
                          onPressed: () {
                            sePro.clearContainer();
                          },
                          constraints: BoxConstraints(),
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    )
                  : null,
              onSubmitted: (value) {
                sePro.isTextFieldIsActivated = false;
              },
              onTap: () {
                sePro.showSearchFilters();
              },
              onChanged: (text) {
                // Handle search functionality if needed
              },
              suffixIcon: sePro.isSearching
                  ? IconButton(
                      icon: const Icon(Icons.close, color: blue3F9D),
                      onPressed: () {
                        sePro.searchController.clear();
                      },
                    )
                  : null,
            ),
          ),
          if (sePro.isTextFieldIsActivated == true)
            if (sePro.selectedContainer.isEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 14, right: 14, bottom: 14),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => sePro.onContainerSelected('Customer'),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text_Widget(
                            text: 'Customers',
                            fontSize: font14,
                            fontweight: wt400,
                            color: blue3F9D,
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    Expanded(
                      child: GestureDetector(
                        onTap: () => sePro.onContainerSelected('Building'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text_Widget(
                            text: 'Buildings',
                            fontSize: font14,
                            fontweight: wt400,
                            color: blue3F9D,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else
              SizedBox(),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 8),
          //   child: SearchBar_Widget(
          //     label: 'Search',
          //     controller: TextEditingController(),
          //     containerWidget: null,
          //     onChanged: (value) {},
          //     suffixIcon: null,
          //   ),
          // ),
          //
          // /// Only show these containers if no container is selected in the search bar
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          //   child: Row(
          //     children: [
          //       Expanded(
          //         child: GestureDetector(
          //           onTap: () {},
          //           child: Container(
          //             padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          //             decoration: BoxDecoration(
          //               color: blueF3FF,
          //               borderRadius: BorderRadius.circular(8),
          //             ),
          //             child: Text_Widget(
          //               text: 'Customer',
          //               fontSize: font14,
          //               fontweight: wt400,
          //               color: blue3F9D,
          //             ),
          //           ),
          //         ),
          //       ),
          //       sizedBoxWT10,
          //       Expanded(
          //         child: GestureDetector(
          //           onTap: () {},
          //           child: Container(
          //             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          //             decoration: BoxDecoration(
          //               color: blueF3FF,
          //               borderRadius: BorderRadius.circular(8),
          //             ),
          //             child: Text_Widget(
          //               text: 'Building',
          //               fontSize: font14,
          //               fontweight: wt400,
          //               color: blue3F9D,
          //             ),
          //           ),
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          // sizedBoxHT10,

          ///roww
          SizedBox(
            width: width / 1.08,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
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
                        text: 'Building',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      const Image(
                        image: AssetImage('assets/icons/stackIcon.png'),
                        width: 12,
                        color: black0000,
                      ),
                      SizedBox(width: 2),
                      Text_Widget(
                        text: 'floor',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.circle,
                        size: 12,
                        color: greenCF08,
                      ),
                      SizedBox(width: 2),
                      Text_Widget(
                        text: 'New',
                        fontSize: font12,
                        color: grey8181,
                      ),
                    ],
                  ),
                ),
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
                  ),
                ),
                sizedBoxWT5,
                IconTextButton_Widget(
                  image: 'assets/icons/order.png',
                  label: 'Phone Orders',
                  height: height / 24.7,
                  width: width / 2.9,
                  backgroundColor: blue8ED0,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PhoneOrder2Screen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: customers.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CustomerDetailsScreen(
                        customerType: customers[index],
                      ),
                    ),
                  );
                },
                child: HomeContainer_Widget(customers: customers[index]),
              );
            },
          ),
        ],
      );
    });
  }
}
