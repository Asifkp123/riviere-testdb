import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/customerRefucedcard.dart';
import 'package:riviere/Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/containerWidgets/homeContainer_Widget.dart';
import '../../Widgets/searchBar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'controller/salesExecutiveHomeScreenProvider.dart';
import 'customerDetails_Screen.dart';

class CustomerRefused_Screen extends StatelessWidget {
  CustomerRefused_Screen({super.key});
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

    TextEditingController searchController = TextEditingController();
    String selectedContainer = "";

    void clearContainer() {
      selectedContainer = "";
      searchController.clear();
    }

    return SingleChildScrollView(
      child: Consumer<SalesExecutiveHomeScreenProvider>(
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
                  sePro.showSearchFilters();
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
                  padding:
                      const EdgeInsets.only(left: 14, right: 14, bottom: 14),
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
            // sizedBoxHT10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      sePro.onTapFunction(context);
                    },
                    child: Container(
                        height: 45,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                  text: sePro.selectedFromoDate, fontSize: 12),
                              Icon(Icons.calendar_month_outlined)
                            ],
                          ),
                        )),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.only(left: 12, top: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: CalendarTextfield_WidgetToDate(
                      label: 'To Date',
                      iconColor: black0000,
                    ),
                  ),
                ),
              ],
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
                                  )),
                        );
                      },
                      child: Customerrefucedcard(customers: customers[index]));
                }),
          ],
        );
      }),
    );
  }
}



// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:riviere/Modules/Sales%20Executive/customerRefucedcard.dart';
// import 'package:riviere/Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
//
// import '../../Constants/SizedBox.dart';
// import '../../Constants/fontSize.dart';
// import '../../Constants/fontWeights.dart';
// import '../../Constants/myColors.dart';
// import '../../Widgets/containerWidgets/homeContainer_Widget.dart';
// import '../../Widgets/searchBar_Widget.dart';
// import '../../Widgets/textWidget/texts_Widget.dart';
// import 'customerDetails_Screen.dart';
//
// class CustomerRefused_Screen extends StatefulWidget {
//   const CustomerRefused_Screen({super.key});
//
//   @override
//   State<CustomerRefused_Screen> createState() => _CustomerRefused_ScreenState();
// }
//
// class _CustomerRefused_ScreenState extends State<CustomerRefused_Screen> {
//   String selectedCategory = "Customers";
//   String selectedContainer = ""; // Initialize as empty
//   TextEditingController searchController = TextEditingController();
//   bool isSearching = false;
//
//   void onContainerSelected(String container) {
//     setState(() {
//       selectedContainer = container;
//     });
//   }
//
//   void onCategorySelected(String category) {
//     setState(() {
//       selectedCategory = category;
//     });
//   }
//
//   void clearContainer() {
//     setState(() {
//       selectedContainer = "";
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
//             child: SearchBar_Widget(
//               label: 'Search',
//               controller: searchController,
//               containerWidget: selectedContainer.isNotEmpty
//                   ? Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                     decoration: BoxDecoration(
//                       color: blueF3FF,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Text_Widget(
//                       text: selectedContainer,
//                       fontSize: font14,
//                       fontweight: wt400,
//                       color: blue3F9D,
//                     ),
//                   ),
//
//                   IconButton(
//                     icon: Icon(Icons.close, color: blue3F9D),
//                     onPressed: () {
//                       clearContainer();
//                       searchController.clear();
//                     },
//                     constraints: BoxConstraints(),
//                     padding: EdgeInsets.zero,
//                   ),
//                 ],
//               )
//                   : null,
//               onChanged: (value) {
//               },
//               suffixIcon: searchController.text.isNotEmpty
//                   ? IconButton(
//                 icon: const Icon(Icons.close, color: blue3F9D),
//                 onPressed: () {
//                   searchController.clear();
//                 },
//               )
//                   : null,
//             ),
//           ),
//
//           // Only show these containers if no container is selected in the search bar
//           if (selectedContainer.isEmpty)
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 8,),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () => onContainerSelected('Customer'),
//                       child: Container(
//                         padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           color: blueF3FF,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text_Widget(
//                           text: 'Customer',
//                           fontSize: font14,
//                           fontweight: wt400,
//                           color: blue3F9D,
//                         ),
//                       ),
//                     ),
//                   ),
//                   sizedBoxWT10,
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () => onContainerSelected('Building'),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           color: blueF3FF,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Text_Widget(
//                           text: 'Building',
//                           fontSize: font14,
//                           fontweight: wt400,
//                           color: blue3F9D,
//                         ),
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 16),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Container(
//                   padding: const EdgeInsets.only(left: 12, top: 2),
//                   height: height / 17.5,
//                   width: width / 2.2,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(14),
//                     color: whiteFFFF,
//                   ),
//                   child: CalendarTextfield_Widget(
//                     label: 'From Date',
//                     iconColor: black0000,
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.only(left: 12, top: 2),
//                   height: height / 17.5,
//                   width: width / 2.2,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(14),
//                     color: whiteFFFF,
//                   ),
//                   child: CalendarTextfield_WidgetToDate(
//                     label: 'To Date',
//                     iconColor: black0000,
//                   ),
//                 )
//               ],
//             ),
//           ),
//           ListView.builder(
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: 3,
//               shrinkWrap: true,
//               itemBuilder: (context, index) {
//                 return InkWell(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context) => CustomerDetailsScreen()),
//                       );
//                     },
//                     child: Customerrefucedcard());
//               }),
//         ],
//       ),
//     );
//   }
// }
