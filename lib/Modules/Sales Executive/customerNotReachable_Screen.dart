// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:riviere/Modules/Sales%20Executive/custometNotReachebleCard.dart';
//
// import '../../Constants/SizedBox.dart';
// import '../../Constants/fontSize.dart';
// import '../../Constants/fontWeights.dart';
// import '../../Constants/myColors.dart';
// import '../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
// import '../../Widgets/containerWidgets/homeContainer_Widget.dart';
// import '../../Widgets/searchBar_Widget.dart';
// import '../../Widgets/textWidget/texts_Widget.dart';
// import 'customerDetails_Screen.dart';
//
// class CustomerNotReacheble_Screen extends StatefulWidget {
//   const CustomerNotReacheble_Screen({super.key});
//
//   @override
//   State<CustomerNotReacheble_Screen> createState() => _CustomerNotReacheble_ScreenState();
// }
//
// class _CustomerNotReacheble_ScreenState extends State<CustomerNotReacheble_Screen> {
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
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
//           child: SearchBar_Widget(
//             label: 'Search',
//             controller: searchController,
//             containerWidget: selectedContainer.isNotEmpty
//                 ? Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                   decoration: BoxDecoration(
//                     color: blueF3FF,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text_Widget(
//                     text: selectedContainer,
//                     fontSize: font14,
//                     fontweight: wt400,
//                     color: blue3F9D,
//                   ),
//                 ),
//
//                 IconButton(
//                   icon: Icon(Icons.close, color: blue3F9D),
//                   onPressed: () {
//                     clearContainer();
//                     searchController.clear();
//                   },
//                   constraints: BoxConstraints(),
//                   padding: EdgeInsets.zero,
//                 ),
//               ],
//             )
//                 : null,
//             onChanged: (value) {
//
//             },
//             suffixIcon: searchController.text.isNotEmpty
//                 ? IconButton(
//               icon: const Icon(Icons.close, color: blue3F9D),
//               onPressed: () {
//                 searchController.clear();
//               },
//             )
//                 : null,
//           ),
//         ),
//
//         // Only show these containers if no container is selected in the search bar
//         if (selectedContainer.isEmpty)
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () => onContainerSelected('Customer'),
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                       decoration: BoxDecoration(
//                         color: blueF3FF,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Text_Widget(
//                         text: 'Customer',
//                         fontSize: font14,
//                         fontweight: wt400,
//                         color: blue3F9D,
//                       ),
//                     ),
//                   ),
//                 ),
//                 sizedBoxWT10,
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () => onContainerSelected('Building'),
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                       decoration: BoxDecoration(
//                         color: blueF3FF,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Text_Widget(
//                         text: 'Building',
//                         fontSize: font14,
//                         fontweight: wt400,
//                         color: blue3F9D,
//                       ),
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//         sizedBoxHT10,
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 16),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               Container(
//                 padding: const EdgeInsets.only(left: 12, top: 2),
//                 height: height / 17.5,
//                 width: width / 2.2,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(14),
//                   color: whiteFFFF,
//                 ),
//                 child: const CalendarTextfield_Widget(
//                   label: 'From Date',
//                   iconColor: black0000,
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.only(left: 12, top: 2),
//                 height: height / 17.5,
//                 width: width / 2.2,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(14),
//                   color: whiteFFFF,
//                 ),
//                 child: const CalendarTextfield_WidgetToDate(
//                   label: 'To Date',
//                   iconColor: black0000,
//                 ),
//               )
//             ],
//           ),
//         ),
//         ListView.builder(
//             physics: NeverScrollableScrollPhysics(),
//             itemCount: 3,
//             shrinkWrap: true,
//             itemBuilder: (context, index) {
//               return InkWell(
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) => CustomerDetailsScreen()),
//                     );
//                   },
//                   child: CustomerNotReachablecard());
//             }),
//       ],
//     );
//   }
// }
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showShiftLocationDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/activity_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/custometNotReachebleCard.dart';
import 'package:riviere/Modules/Sales%20Executive/inhand_products_for_executive.dart';
import 'package:riviere/Modules/Sales%20Executive/phoneOrder_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/sales_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/serviceAgreements_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../Widgets/containerWidgets/homeContainer_Widget.dart';
import '../../Widgets/searchBar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'controller/salesExecutiveHomeScreenProvider.dart';
import 'controller/salesExecutiveProvider.dart';
import 'customerDetails_Screen.dart';

class CustomerInactive_Screen extends StatelessWidget {
  CustomerInactive_Screen({super.key});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<SalesExecutiveHomeScreenProvider>(
        builder: (context, sePro, child) {
      return Column(
        children: [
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
                          padding: const EdgeInsets.symmetric(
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
                          icon: const Icon(Icons.close, color: blue3F9D),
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
                padding: const EdgeInsets.only(left: 14, right: 14, bottom: 14),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => sePro.onContainerSelected('Customer'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                padding: const EdgeInsets.only(left: 12, top: 2),
                height: height / 17.5,
                width: width / 2.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const CalendarTextfield_Widget(
                  label: 'From Date',
                  iconColor: black0000,
                ),
              ),
              Container(
                padding: const EdgeInsets.only(left: 12, top: 2),
                height: height / 17.5,
                width: width / 2.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const CalendarTextfield_WidgetToDate(
                  label: 'To Date',
                  iconColor: black0000,
                ),
              )
            ],
          ),
          Consumer2<SalesExecutiveProvider,MainProvider>(
              builder: (context15,salesExPro,mainPro,child) {
                return
                  salesExPro.isLoadingCustomers?
                  Image.asset('assets/loading.gif', scale: 4.5,):
                  salesExPro.filterCustomersList.isEmpty?SizedBox(
                    height: height/2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/saleExecutive/emptyCustomerLIst.png",scale: 1.1,),
                        Text_Widget(
                          text: "No customers found",
                          fontSize: font14,
                          fontweight: wt500,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ):
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: salesExPro.filterCustomersList.length,
                    shrinkWrap: true,
                    itemBuilder: (context85, index) {
                      var item=salesExPro.filterCustomersList[index];
                      return InkWell(
                        onTap: () {
                          callNext(CustomerDetailsScreen(data: item), context);
                        },
                        child: HomeContainer_Widget(items: item,),
                      );
                    },
                  );
              }
          ),
        ],
      );
    });
  }
}

class CustomerDetailsScreen1 extends StatelessWidget {
  final String customerType;
  CustomerDetailsScreen1({super.key, required this.customerType});
  int selectedindex = 0;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Customer Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Consumer<MainProvider>(builder: (context, value, child) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.1),
                      spreadRadius: 0.5,
                      blurRadius: 1,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            sizedBoxHT10,
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: whiteFFFF,
                              backgroundImage:
                                  AssetImage('assets/icons/person2_Icon.png'),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: 'Muhammed Al Waris P ',
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                            Text_Widget(
                              text: '+0548392361',
                              fontSize: font14,
                            ),
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.person_2_outlined,
                                    color: blue3F9D,
                                    size: 12,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 2),
                                    child: Text_Widget(
                                      text: customerType,
                                      // text: "Normal Customer customerType",
                                      fontSize: font10,
                                      color: blue3F9D,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                        IconTextButton_Widget(
                          image: 'assets/icons/edit_Icon.png',
                          label: 'Edit',
                          onPressed: () {},
                          backgroundColor: blue8ED0,
                          iconColor: whiteFFFF,
                          width: 70,
                          height: 30,
                          borderRadius: 4,
                        )
                      ],
                    ),

                    Row(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 16),
                          padding: const EdgeInsets.symmetric(
                              vertical: 11, horizontal: 30),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: greyF4F5,
                          ),
                          child: Column(
                            children: [
                              Text_Widget(
                                  text: 'Customer Status', fontSize: font10),
                              sizedBoxHT3,
                              Text_Widget(
                                text: 'Inactive',
                                fontSize: font16,
                                fontweight: wt700,
                                color: red04700,
                              )
                            ],
                          ),
                        ),
                        sizedBoxWT5,
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.symmetric(
                                vertical: 11, horizontal: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: greyF4F5,
                            ),
                            child: Column(
                              children: [
                                Text_Widget(
                                    text: 'Weekly Average Consumption',
                                    fontSize: font10),
                                sizedBoxHT3,
                                Text_Widget(
                                  text: '2',
                                  fontSize: font16,
                                  fontweight: wt700,
                                  color: blue8ED0,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Text_Widget(
                        text: "Building Name",
                        color: grey9B9B,
                        fontSize: font12),
                    sizedBoxHT5,

                    Text_Widget(
                        text: "Shadhiya STC Building", fontSize: font14),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Region",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: "Dubai", fontSize: font14),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Route",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: "105", fontSize: font14),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Floor",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: "12", fontSize: font14),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Room Number",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: "313", fontSize: font14),
                            ],
                          ),
                        )
                      ],
                    ),
                    sizedBoxHT10,

                    // Expanded content
                    if (value.isExpanded)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Bottle Price",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "6.5 AED", fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Customer ID",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "12313", fontSize: font14),
                                  ],
                                ),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Service Day",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "Monday", fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Next Service Date",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "12/12/2024", fontSize: font14),
                                  ],
                                ),
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "WhatsApp Number",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "+027741491", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Email ID",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: "customer@gmail.com", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Location",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "Location Name", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Street Name",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "Street Name", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Main Road",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "Road Name", fontSize: font14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Salesman",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "Salesman Name",
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Sales Executive",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "Sales Executive Name",
                                        fontSize: font14),
                                  ],
                                ),
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Previous Supplier",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: "Rainbow Water LLC", fontSize: font14),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Remarks",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: "Proffered deliver time 8 AM- 12 PM",
                              fontSize: font14),
                        ],
                      ),

                    Align(
                      alignment: Alignment.center,
                      child: InkWell(
                          onTap: () {
                            value.toggle(); // Toggle function from provider
                          },
                          child: Container(
                            height: height / 20,
                            width: width / 1,
                            decoration: BoxDecoration(
                                color: whiteF7F7,
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/foldIcon.png",
                                    scale: 4,
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Text_Widget(
                                    text: value.isExpanded
                                        ? "View Less"
                                        : "View More",
                                    fontSize: 16,
                                    color: blue3F9D,
                                    fontweight: wt500,
                                    // textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          )

                          // Container(
                          //     margin: EdgeInsets.symmetric(vertical: 8),
                          //     padding: const EdgeInsets.all(5),
                          //     width: width / 1.2,
                          //     alignment: Alignment.center,
                          //     decoration: BoxDecoration(
                          //       borderRadius: BorderRadius.circular(8),
                          //       color: greyF4F5,
                          //     ),
                          //     child: Row(
                          //       mainAxisAlignment: MainAxisAlignment.center,
                          //       children: [
                          //         value.isExpanded
                          //             ? Image.asset(
                          //                 'assets/icons/compactModeIcon.png',
                          //                 scale: 3,
                          //                 color: blue3F9D,
                          //               )
                          //             : Image.asset(
                          //                 'assets/icons/ExpandModeIcon.png',
                          //                 scale: 3,
                          //                 color: blue3F9D,
                          //               ),
                          //         sizedBoxWT5,
                          //         Text_Widget(
                          //           text: value.isExpanded ? 'Compact' : 'Expand',
                          //           fontSize: font16,
                          //           color: blue3F9D,
                          //         ),
                          //       ],
                          //     )),
                          ),
                    ),
                  ],
                ),
              );
            }),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ActivityScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.only(left: 15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            Text_Widget(
                              text: "Activity",
                              fontSize: font14,
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => ActivityScreen()),
                                );
                              },
                              icon: Icon(
                                Icons.navigate_next_outlined,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT5,
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => SalesScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.only(left: 15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            Text_Widget(
                              text: "Sales",
                              fontSize: font14,
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SalesScreen()),
                                );
                              },
                              icon: Icon(
                                Icons.navigate_next_outlined,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            InkWell(
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PhoneOrderScreen(),
                  )),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: blueF0FF,
                      child: ImageIcon(AssetImage('assets/icons/order.png'),
                          color: blue66FF, size: 23),
                    ),
                    sizedBoxWT10,
                    Text_Widget(
                      text: "Phone Order",
                      fontSize: font14,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => PhoneOrderScreen()),
                        );
                      },
                      icon: Icon(
                        Icons.navigate_next_outlined,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () {
                showShiftLocationDialog(context);
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: blueFAFC,
                      child: ImageIcon(
                          AssetImage('assets/icons/shiftCustomer_Icon.png'),
                          color: blueC6E1,
                          size: 20),
                    ),
                    sizedBoxWT10,
                    Text_Widget(
                      text: "Shift Customer",
                      fontSize: font14,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        showShiftLocationDialog(context);
                      },
                      icon: Icon(
                        Icons.navigate_next_outlined,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // InkWell(
            //   onTap: () {
            //     showDeactivateCustomersDialog(context);
            //   },
            //   child: Container(
            //     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            //     padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(8),
            //       color: whiteFFFF,
            //     ),
            //     child: Row(
            //       children: [
            //         const CircleAvatar(
            //           backgroundColor: redDE6E6,
            //           child: ImageIcon(
            //               AssetImage(
            //                   'assets/icons/deactivateCustomer_Icon.png'),
            //               color: red70000,
            //               size: 20),
            //         ),
            //         sizedBoxWT10,
            //         Text_Widget(
            //           text: "Deactivate Customer",
            //           fontSize: font14,
            //         ),
            //         const Spacer(),
            //         IconButton(
            //           onPressed: () => showDeactivateCustomersDialog(context),
            //           icon: Icon(
            //             Icons.navigate_next_outlined,
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            ///mark vacations
            InkWell(
              onTap: () {
                showMarkVacationDialog(context);
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: yellowFBE6,
                      child: ImageIcon(
                          AssetImage('assets/icons/markVacation_Img.png'),
                          color: yellowD300,
                          size: 20),
                    ),
                    sizedBoxWT10,
                    Text_Widget(
                      text: "Mark Vacation",
                      fontSize: font14,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => showMarkVacationDialog(context),
                      icon: Icon(
                        Icons.navigate_next_outlined,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            ///service agreement
            InkWell(
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ServiceAgreementsScreen(),
                  )),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: greenFCE6,
                      child: ImageIcon(
                          AssetImage('assets/icons/serviceAgreements_Icon.png'),
                          color: greenE100,
                          size: 20),
                    ),
                    sizedBoxWT10,
                    Text_Widget(
                      text: "Service Agreements",
                      fontSize: font14,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ServiceAgreementsScreen()),
                        );
                      },
                      icon: Icon(
                        Icons.navigate_next_outlined,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () {
                callNext(const InhandProductsForExecutive(), context);
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: violet00DA,
                      child: ImageIcon(
                          AssetImage(
                            'assets/icons/inHandIcon.png',
                          ),
                          color: violet100DA,
                          size: 20),
                    ),
                    sizedBoxWT10,
                    Text_Widget(
                      text: "In Hand Products",
                      fontSize: font14,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        showShiftLocationDialog(context);
                      },
                      icon: Icon(
                        Icons.navigate_next_outlined,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            sizedBoxHT10,
          ],
        ),
      ),
    );
  }
}
