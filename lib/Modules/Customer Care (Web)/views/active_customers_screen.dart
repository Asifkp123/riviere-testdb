import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/paginations/active_customer_pagination.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/widgets/widget_for_customer_care_manager.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class ActiveCustomersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CustomerCareWebMainProvider>(context);

    // Initialize both regions and routes when screen builds

    print(provider.customerList.length);
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Scaffold(
        backgroundColor: whiteF4F4,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              // sizedBoxHT16,
              Container(
                height: height / 10,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(30)),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Row(
                    children: [
                      InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: const Icon(
                            Icons.arrow_back_ios_new,
                            color: grey4F4F,
                            size: 15,
                          )),

                      const SizedBox(width: 10),
                      const Text_Widget(
                        text: "Customers",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                      const SizedBox(width: 10.0),

                     SizedBox(
                       width: width/1.25,
                       child: SingleChildScrollView(
                         scrollDirection: Axis.horizontal,
                         child: Row(
                           children: [
                             Container(
                               height: 40,
                               width: width/5,
                               decoration: BoxDecoration(
                                 borderRadius: BorderRadius.circular(26.0),
                                 border: Border.all(color: grey9B9B),


                                 color: whiteFFFF,
                                 // boxShadow: [
                                 //   BoxShadow(
                                 //     color: Colors.black.withOpacity(0.1),
                                 //     blurRadius: 10,
                                 //     spreadRadius: 2,
                                 //     offset: Offset(0, 1),
                                 //   ),
                                 // ],
                               ),
                               // alignment: Alignment.center,
                               child: Row(
                                 crossAxisAlignment: CrossAxisAlignment.center,
                                 children: [
                                   SizedBox(
                                     width:width/6,
                                     child: TextField(
                                       controller: provider.searchCustomerCtrl,
                                       // onChanged: (value) {
                                       //   provider.setSearchQuery(value);
                                       // },
                                       decoration: InputDecoration(
                                         contentPadding: EdgeInsets.symmetric(
                                             horizontal: 27, vertical: 12),
                                         // suffix: InkWell(
                                         //   onTap: (){
                                         //
                                         //     provider.fetchInitialCustomers();
                                         //   },
                                         //   child: Container(
                                         //     margin: EdgeInsets.only(top: 10),
                                         //     width: 35,
                                         //     height: 35,
                                         //     // padding: EdgeInsets.all(5),
                                         //     decoration: BoxDecoration(
                                         //       shape: BoxShape.circle,
                                         //       color: blue3F9D,
                                         //     ),
                                         //     alignment: Alignment.center,
                                         //     child: const Icon(
                                         //       Icons.search,
                                         //       color: Colors.white,
                                         //     ),
                                         //   ),
                                         // ),
                                         hintText: 'Search by Name and ID',
                                         hintStyle: TextStyle(
                                             color: grey9B9B,
                                             fontSize: 15,
                                             fontWeight: FontWeight.w400),
                                         focusedBorder: OutlineInputBorder(
                                           borderSide: BorderSide(color: Colors.white),
                                           borderRadius: BorderRadius.circular(26.0),
                                         ),
                                         enabledBorder: OutlineInputBorder(
                                           borderSide: BorderSide(color: Colors.white),
                                           borderRadius: BorderRadius.circular(26.0),
                                         ),
                                         border: OutlineInputBorder(
                                           borderSide: BorderSide(color: Colors.white),
                                           borderRadius: BorderRadius.circular(26.0),
                                         ),
                                       ),
                                     ),
                                   ),
                                   InkWell(
                                     onTap: (){
                                       if(provider.searchCustomerCtrl.text.isNotEmpty) {
                                         provider.setSearchQuery(provider.searchCustomerCtrl.text);
                                          provider.fetchInitialCustomers();
                                        }
                                      },
                                     child: Container(
                                       // margin: EdgeInsets.only(top: 10),
                                       width: 35,
                                       height: 35,
                                       // padding: EdgeInsets.all(5),
                                       decoration: BoxDecoration(
                                         shape: BoxShape.circle,
                                         color: blue3F9D,
                                       ),
                                       alignment: Alignment.center,
                                       child: const Icon(
                                         Icons.search,
                                         color: Colors.white,
                                       ),
                                     ),
                                   )
                                 ],
                               ),
                             ),
                             const SizedBox(width: 10.0),
                             GestureDetector(
                               onTap: () {
                                 showDialog(
                                   context: context,
                                   builder: (context) => AlertDialog(
                                     title: const Text("Select Date Range"),
                                     content: SizedBox(
                                       height: 300,
                                       width: 300,
                                       child: SfDateRangePicker(
                                         selectionMode: DateRangePickerSelectionMode.range,
                                         onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                                           if (args.value is PickerDateRange) {


                                             // provider.setActivityAllDate(args);
                                             provider.setActiveCusJoinedAllDate(args);



                                           }
                                         },
                                         initialSelectedRange: PickerDateRange(provider.selectedFromDate, provider.selectedToDate),
                                         maxDate: DateTime.now(),

                                       ),
                                     ),
                                     actions: [
                                       TextButton(
                                         onPressed: () => Navigator.pop(context),
                                         child: const Text("OK"),
                                       ),
                                       TextButton(
                                         onPressed: () {
                                           provider.setActiveCusJoinedAllDateClear();
                                         },
                                         child: const Text("Clear"),
                                       ),
                                     ],
                                   ),
                                 );
                               },
                               child: Container(
                                 height: 40,
                                 padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                 decoration: BoxDecoration(
                                   border: Border.all(color: grey9B9B),
                                   borderRadius: BorderRadius.circular(30),
                                 ),
                                 child: Row(
                                   children: [
                                     const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                                     const SizedBox(width: 5),
                                     Text(
                                       provider.selectedFromDate != null && provider.selectedToDate != null
                                           ? "${provider.selectedFromDate!.day}/${provider.selectedFromDate!.month}/${provider.selectedFromDate!.year} - ${provider.selectedToDate!.day}/${provider.selectedToDate!.month}/${provider.selectedToDate!.year}"
                                           : "Select Date Range",

                                       style: TextStyle(
                                         fontSize: 14,
                                         color: provider.selectedFromDate != null && provider.selectedToDate != null ? Colors.black : grey9B9B,
                                       ),
                                     ),
                                   ],
                                 ),
                               ),
                             ),
                             const SizedBox(width: 10.0),
                             Container(
                                 padding: EdgeInsets.symmetric(horizontal: 10),
                                 decoration: BoxDecoration(
                                     border: Border.all(color: grey),
                                     color: whiteFFFF,
                                     borderRadius: BorderRadius.circular(30)),
                                 height: 40,
                                 width: 160,
                                 child: Consumer<CustomerCareWebMainProvider>(
                                   builder:
                                       (context, categoryProvider, child) {
                                     return DropdownButtonHideUnderline(
                                       child: DropdownButton<String>(
                                         value: categoryProvider
                                             .selectedCustomerRegion
                                             .isNotEmpty
                                             ? categoryProvider
                                             .selectedCustomerRegion
                                             : null,
                                         hint: Text("Select Region"),
                                         style: TextStyle(
                                             color: categoryProvider
                                                 .selectedCustomerRegion
                                                 .isNotEmpty ? Colors.black:grey9B9B,
                                             fontSize: 14,
                                             fontWeight: FontWeight.w400),
                                         items: categoryProvider
                                             .regionModelList
                                             .map((region) {
                                           return DropdownMenuItem<String>(
                                             value: region.regionName,
                                             child: Text(region.regionName,
                                                 style: TextStyle(
                                                     fontSize: 14,
                                                     color: Colors.black)),
                                           );
                                         }).toList(),
                                         onChanged: (value) {
                                           categoryProvider
                                               .updateCustomerRegion(
                                             value!,
                                           );
                                         },
                                         icon: Icon(
                                           Icons
                                               .keyboard_arrow_down_outlined,
                                           color: grey4F4F, size: 18,),
                                       ),
                                     );
                                   },
                                 )),
                             const SizedBox(width: 10.0),
                             Container(
                               padding: EdgeInsets.symmetric(horizontal: 10),
                               decoration: BoxDecoration(
                                   border: Border.all(color: grey),
                                   color: whiteFFFF,
                                   borderRadius: BorderRadius.circular(30)),
                               height: 40,
                               width: 160,
                               child: Consumer<CustomerCareWebMainProvider>(
                                 builder: (context, categoryProvider, child) {
                                   categoryProvider.getRoutesByRegion(
                                       context,
                                       categoryProvider
                                           .selectedCustomerRegion);
                                   List<String> filteredRoutes =
                                   categoryProvider.selectedCustomerRegion
                                       .isNotEmpty
                                       ? categoryProvider
                                       .getRoutesByRegion(
                                       context,
                                       categoryProvider
                                           .selectedCustomerRegion)
                                       : [];

                                   return DropdownButtonHideUnderline(
                                     child: DropdownButton<String>(
                                       value: categoryProvider
                                           .selectedCustomerRoute
                                           .isNotEmpty
                                           ? categoryProvider
                                           .selectedCustomerRoute
                                           : null,
                                       hint: Text("Select Route"),
                                       style: TextStyle(
                                           color: categoryProvider
                                               .selectedCustomerRoute
                                               .isNotEmpty ? Colors.black:grey9B9B,
                                           fontSize: 14,
                                           fontWeight: FontWeight.w400),
                                       items: filteredRoutes.map((route) {
                                         return DropdownMenuItem<String>(
                                           value: route,
                                           child: Text(route,
                                               style: TextStyle(
                                                   fontSize: 16,
                                                   color: Colors.black)),
                                         );
                                       }).toList(),
                                       onChanged: (value) {
                                         if (value != null) {
                                           categoryProvider
                                               .updateCustomerRoute(value);
                                         }
                                       },
                                       icon: Icon(
                                         Icons
                                             .keyboard_arrow_down_outlined,
                                         color: grey4F4F, size: 18,),
                                     ),
                                   );
                                 },
                               ),
                             ),
                             const SizedBox(width: 10.0),
                             SizedBox(
                               height: 40,
                               width: 160,
                               child: Container(
                                 padding: EdgeInsets.symmetric(horizontal: 10),
                                 decoration: BoxDecoration(
                                     border: Border.all(color: grey),
                                     color: whiteFFFF,
                                     borderRadius: BorderRadius.circular(30)),
                                 child: DropdownButtonHideUnderline(
                                   child: DropdownButton<String>(
                                     value: provider
                                         .selectedStatusForFilterActiveCustomer,
                                     hint: Text("Select Status",
                                       style: TextStyle(
                                           color: grey9B9B,
                                           fontSize: 14,
                                           fontWeight: FontWeight.w400),),

                                     style: TextStyle(
                                         color: Colors.black,
                                         fontSize: 14,
                                         fontWeight: FontWeight.w400),
                                     items: [
                                       'Selected Status',
                                       'ACTIVE',
                                       'ON VACATION',
                                       'INACTIVE',
                                     ].map((status) {
                                       return DropdownMenuItem<String>(
                                         value: status,
                                         child: Text(status),
                                       );
                                     }).toList(),
                                     selectedItemBuilder: (BuildContext context) {
                                       return [
                                         'Selected Status',
                                         'ACTIVE',
                                         'ON VACATION',
                                         'INACTIVE',
                                       ].map((item) {
                                         return Container(
                                           alignment: Alignment.centerLeft,
                                           child: Text(
                                             item,
                                             style: TextStyle(
                                                 color: provider
                                                     .selectedStatusForFilterActiveCustomer != null ?Colors.black:grey9B9B,
                                                 fontSize: 14,
                                                 fontWeight: FontWeight.w400),
                                           ),
                                         );
                                       }).toList();
                                     },
                                     onChanged: (value) {
                                       if (value != null) {
                                         provider.setSelectedStatus(value);
                                       }
                                     },
                                     icon: Icon(
                                       Icons
                                           .keyboard_arrow_down_outlined,
                                       color: grey4F4F, size: 18,),
                                   ),
                                 ),
                               ),
                             ),
                             const SizedBox(width: 10.0),
                             InkWell(
                               onTap: () {
                                 provider.setSearchQuery(provider.searchCustomerCtrl.text);
                                 // provider.getFilteredCustomers([]);
                                 provider.fetchInitialCustomers();
                               }, //extraProvider.searchAgreements(),
                               child: Container(
                                 height: 40,
                                 width: 150,
                                 // padding: EdgeInsets.symmetric(vertical: 12),
                                 decoration: BoxDecoration(
                                     color: provider.isActiveCustomerFilterBool?blue3F9D:clr818181,
                                     borderRadius: BorderRadius.circular(27)),
                                 alignment: Alignment.center,
                                 child: Row(
                                   mainAxisAlignment: MainAxisAlignment.center,
                                   children: [
                                     // Icon(
                                     //   Icons.search,
                                     //   color: whiteFFFF,
                                     // ),
                                     sizedBoxWT5,
                                     Text_Widget(
                                       text: 'Apply',
                                       fontSize: 15,
                                       fontweight: FontWeight.w500,
                                       color: whiteF4F4,
                                     )
                                   ],
                                 ),
                               ),
                             ),
                             const SizedBox(width: 10.0),
                             InkWell(
                               onTap: () {
                                 provider.resetFilters();
                                 provider.clearDateFilters();
                                 provider.resetActiveCusFilter();
                                 provider.refreshCustomers();
                               },
                               child: Container(
                                 width: 40,
                                 // padding: EdgeInsets.all(10),
                                 decoration: BoxDecoration(
                                   shape: BoxShape.circle,
                                   color: blue3F9D,
                                 ),
                                 alignment: Alignment.center,
                                 child: Icon(
                                   Icons.replay,
                                   size: 25,
                                   color: whiteFFFF,
                                 ),
                               ),
                             ),
                           ],
                         ),
                       ),
                     )
                    ],
                  ),
                ),
              ),
              sizedBoxHT8,
              // Row(
              //   children: [
              //     Expanded(
              //       flex: 14,
              //       child: Row(
              //         children: [
              //           Expanded(
              //             flex: 3,
              //             child: Container(
              //               decoration: BoxDecoration(
              //                 borderRadius: BorderRadius.circular(26.0),
              //                 color: whiteFFFF,
              //                 boxShadow: [
              //                   BoxShadow(
              //                     color: Colors.black.withOpacity(0.1),
              //                     blurRadius: 10,
              //                     spreadRadius: 2,
              //                     offset: Offset(0, 1),
              //                   ),
              //                 ],
              //               ),
              //               child: TextField(
              //                 onChanged: (value) {
              //                   provider.searchCustomer(value);
              //                 },
              //                 decoration: InputDecoration(
              //                   contentPadding: EdgeInsets.symmetric(
              //                       horizontal: 27, vertical: 12),
              //                   prefixIcon: const Icon(
              //                     Icons.search,
              //                     color: grey9B9B,
              //                   ),
              //                   hintText: 'Search by Name and ID',
              //                   hintStyle: TextStyle(
              //                       color: grey9B9B,
              //                       fontSize: 15,
              //                       fontWeight: FontWeight.w400),
              //                   focusedBorder: OutlineInputBorder(
              //                     borderSide: BorderSide(color: grey9B9B),
              //                     borderRadius: BorderRadius.circular(26.0),
              //                   ),
              //                   enabledBorder: OutlineInputBorder(
              //                     borderSide: BorderSide(color: grey9B9B),
              //                     borderRadius: BorderRadius.circular(26.0),
              //                   ),
              //                   border: OutlineInputBorder(
              //                     borderSide: BorderSide(color: grey9B9B),
              //                     borderRadius: BorderRadius.circular(26.0),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //           ),
              //           const SizedBox(width: 16.0),
              //           Expanded(
              //             flex: 6,
              //             child: SingleChildScrollView(
              //               scrollDirection: Axis.horizontal,
              //               child: Row(
              //                 children: [
              //                   InkWell(
              //                     onTap: () {
              //                       CustomerCareWebMainProvider homeProvider =
              //                           Provider.of<CustomerCareWebMainProvider>(
              //                               context,
              //                               listen: false);
              //                       homeProvider.selectFromDate(context);
              //                     },
              //                     child: Container(
              //                       width: 160,
              //                       padding:
              //                           const EdgeInsets.symmetric(vertical: 12),
              //                       decoration: BoxDecoration(
              //                         borderRadius: BorderRadius.circular(30),
              //                         color: Colors.white,
              //                         border: Border.all(color: Colors.grey),
              //                       ),
              //                       child: Row(
              //                         mainAxisAlignment: MainAxisAlignment.center,
              //                         children: [
              //                           Icon(
              //                             Icons.calendar_month,
              //                             color: grey5454,
              //                             size: 24,
              //                           ),
              //                           SizedBox(width: 5),
              //                           Text(
              //                             provider.formattedSelectedFromDate,
              //                             style: TextStyle(
              //                               fontSize: 15,
              //                             ),
              //                             overflow: TextOverflow.ellipsis,
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ),
              //                   SizedBox(width: 16.0),
              //                   InkWell(
              //                     onTap: () {
              //                       provider.selectToDate(context);
              //                     },
              //                     child: Container(
              //                       width: 160,
              //                       padding:
              //                           const EdgeInsets.symmetric(vertical: 12),
              //                       decoration: BoxDecoration(
              //                         borderRadius: BorderRadius.circular(30),
              //                         color: Colors.white,
              //                         border: Border.all(color: Colors.grey),
              //                       ),
              //                       child: Row(
              //                         mainAxisAlignment: MainAxisAlignment.center,
              //                         children: [
              //                           Icon(
              //                             Icons.calendar_month,
              //                             color: grey5454,
              //                             size: 24,
              //                           ),
              //                           SizedBox(width: 5),
              //                           Text(
              //                             provider.formattedSelectedToDate,
              //                             style: TextStyle(
              //                               fontSize: 15,
              //                             ),
              //                             overflow: TextOverflow.ellipsis,
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ),
              //                   const SizedBox(width: 16.0),
              //                   Container(
              //                       padding: EdgeInsets.symmetric(horizontal: 10),
              //                       decoration: BoxDecoration(
              //                           border: Border.all(color: grey),
              //                           color: whiteFFFF,
              //                           borderRadius: BorderRadius.circular(30)),
              //                       height: 50,
              //                       width: 160,
              //                       child: Consumer<CustomerCareWebMainProvider>(
              //                         builder:
              //                             (context, categoryProvider, child) {
              //                           return DropdownButtonHideUnderline(
              //                             child: DropdownButton<String>(
              //                               value: categoryProvider
              //                                       .selectedCustomerRegion
              //                                       .isNotEmpty
              //                                   ? categoryProvider
              //                                       .selectedCustomerRegion
              //                                   : null,
              //                               hint: Text("Select Region"),
              //                               items: categoryProvider
              //                                   .regionModelList
              //                                   .map((region) {
              //                                 return DropdownMenuItem<String>(
              //                                   value: region.regionName,
              //                                   child: Text(region.regionName,
              //                                       style: TextStyle(
              //                                           fontSize: 16,
              //                                           color: Colors.black)),
              //                                 );
              //                               }).toList(),
              //                               onChanged: (value) {
              //                                 categoryProvider
              //                                     .updateCustomerRegion(
              //                                   value!,
              //                                 );
              //                               },
              //                               icon: Icon(
              //                                   Icons
              //                                       .keyboard_arrow_down_outlined,
              //                                   color: Colors.black),
              //                             ),
              //                           );
              //                         },
              //                       )),
              //                   SizedBox(width: 16.0),
              //                   Container(
              //                     padding: EdgeInsets.symmetric(horizontal: 10),
              //                     decoration: BoxDecoration(
              //                         border: Border.all(color: grey),
              //                         color: whiteFFFF,
              //                         borderRadius: BorderRadius.circular(30)),
              //                     height: 50,
              //                     width: 160,
              //                     child: Consumer<CustomerCareWebMainProvider>(
              //                       builder: (context, categoryProvider, child) {
              //                         categoryProvider.getRoutesByRegion(
              //                             context,
              //                             categoryProvider
              //                                 .selectedCustomerRegion);
              //                         List<String> filteredRoutes =
              //                             categoryProvider.selectedCustomerRegion
              //                                     .isNotEmpty
              //                                 ? categoryProvider
              //                                     .getRoutesByRegion(
              //                                         context,
              //                                         categoryProvider
              //                                             .selectedCustomerRegion)
              //                                 : [];
              //
              //                         return DropdownButtonHideUnderline(
              //                           child: DropdownButton<String>(
              //                             value: categoryProvider
              //                                     .selectedCustomerRoute
              //                                     .isNotEmpty
              //                                 ? categoryProvider
              //                                     .selectedCustomerRoute
              //                                 : null,
              //                             hint: Text("Select Route"),
              //                             items: filteredRoutes.map((route) {
              //                               return DropdownMenuItem<String>(
              //                                 value: route,
              //                                 child: Text(route,
              //                                     style: TextStyle(
              //                                         fontSize: 16,
              //                                         color: Colors.black)),
              //                               );
              //                             }).toList(),
              //                             onChanged: (value) {
              //                               if (value != null) {
              //                                 categoryProvider
              //                                     .updateCustomerRoute(value);
              //                               }
              //                             },
              //                           ),
              //                         );
              //                       },
              //                     ),
              //                   ),
              //                   const SizedBox(width: 16.0),
              //                   SizedBox(
              //                     width: 160,
              //                     child: Container(
              //                       padding: EdgeInsets.symmetric(horizontal: 10),
              //                       decoration: BoxDecoration(
              //                           border: Border.all(color: grey),
              //                           color: whiteFFFF,
              //                           borderRadius: BorderRadius.circular(30)),
              //                       child: DropdownButtonHideUnderline(
              //                         child: DropdownButton<String>(
              //                           value: provider
              //                               .selectedStatusForFilterActiveCustomer,
              //                           hint: Text("Select Status"),
              //                           items: [
              //                             'Selected Status',
              //                             'ACTIVE',
              //                             'ON VACATION',
              //                             'NOT ACTIVE',
              //                           ].map((status) {
              //                             return DropdownMenuItem<String>(
              //                               value: status,
              //                               child: Text(status),
              //                             );
              //                           }).toList(),
              //                           onChanged: (value) {
              //                             if (value != null) {
              //                               provider.setSelectedStatus(value);
              //                             }
              //                           },
              //                         ),
              //                       ),
              //                     ),
              //                   ),
              //                 ],
              //               ),
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //     SizedBox(width: 16.0),
              //     Row(
              //       children: [
              //         InkWell(
              //           onTap: () {}, //extraProvider.searchAgreements(),
              //           child: Container(
              //             width: 160,
              //             padding: EdgeInsets.symmetric(vertical: 12),
              //             decoration: BoxDecoration(
              //                 color: blue3F9D,
              //                 borderRadius: BorderRadius.circular(27)),
              //             child: Row(
              //               mainAxisAlignment: MainAxisAlignment.center,
              //               children: [
              //                 Icon(
              //                   Icons.search,
              //                   color: whiteFFFF,
              //                 ),
              //                 sizedBoxWT5,
              //                 Text_Widget(
              //                   text: 'Search',
              //                   fontSize: 15,
              //                   fontweight: FontWeight.w500,
              //                   color: whiteF4F4,
              //                 )
              //               ],
              //             ),
              //           ),
              //         ),
              //         const SizedBox(width: 16.0),
              //         InkWell(
              //           onTap: () {
              //             provider.resetFilters();
              //             provider.clearDateFilters();
              //           },
              //           child: Container(
              //             width: 50,
              //             padding: EdgeInsets.all(10),
              //             decoration: BoxDecoration(
              //               shape: BoxShape.circle,
              //               color: blue3F9D,
              //             ),
              //             child: Icon(
              //               Icons.replay,
              //               size: 30,
              //               color: whiteFFFF,
              //             ),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ],
              // ),
              // sizedBoxHT20,
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context, categoryProvider, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: height / 15,
                        width: width / 5,
                        decoration: BoxDecoration(
                            color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Total Customers",
                                fontSize: width / 138,
                                fontweight: FontWeight.w500,
                              ),
                              // sizedBoxHT5,
                              sizedBoxWT15,
                              Text_Widget(
                                // text: categoryProvider.totalCustomers.toString(),
                                text: categoryProvider.customerDocCount.toString(),
                                fontSize: width / 98,
                                fontweight: FontWeight.w700,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
                      Container(
                        // height: height / 12.5,
                        height: height / 15,
                        width: width / 5,
                        decoration: BoxDecoration(
                            color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Active",
                                fontSize: width / 138,
                                fontweight: FontWeight.w500,
                              ),
                              // sizedBoxHT5,
                              sizedBoxWT15,
                              Text_Widget(
                                text: categoryProvider.counts != null
                                    ? (categoryProvider.counts['ACTIVE']?.toString() ?? '0')
                                    : '0',
                                fontSize: width / 98,
                                fontweight: FontWeight.w700,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
                      Container(
                        height: height / 15,
                        width: width / 5,
                        decoration: BoxDecoration(
                            color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "On Vacation",
                                fontSize: width / 138,
                                fontweight: FontWeight.w500,
                              ),
                              // sizedBoxHT5,
                              sizedBoxWT15,
                              Text_Widget(
                                text: categoryProvider.counts != null
                                    ? (categoryProvider.counts['VACATION']?.toString() ?? '0')
                                    : '0',
                                // text: categoryProvider.onVacationCustomers.toString(),
                                fontSize: width / 98,
                                fontweight: FontWeight.w700,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT5,
                      Container(
                        height: height / 15,
                        width: width / 5,
                        decoration: BoxDecoration(
                            color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "Inactive",
                                fontSize: width / 138,
                                fontweight: FontWeight.w500,
                              ),
                              // sizedBoxHT5,
                              sizedBoxWT15,
                              Text_Widget(
                                // text: categoryProvider.notActiveCustomers.toString(),
                                text: categoryProvider.counts != null
                                    ? (categoryProvider.counts['INACTIVE']?.toString() ?? '0')
                                    : '0',
                                fontSize: width / 98,
                                fontweight: FontWeight.w700,
                                color: blue3F9D,
                              ),
                            ],
                          ),
                        ),
                      ),
                      // sizedBoxWT5,
                      // Container(
                      //   height: height / 15,
                      //   width: width / 6.2,
                      //   decoration: BoxDecoration(
                      //       color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                      //   child: Padding(
                      //     padding: const EdgeInsets.all(5),
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.start,
                      //       crossAxisAlignment: CrossAxisAlignment.center,
                      //       children: [
                      //         Text_Widget(
                      //           text: "Deactivated",
                      //           fontSize: width / 138,
                      //           fontweight: FontWeight.w500,
                      //         ),
                      //         // sizedBoxHT5,
                      //         sizedBoxWT15,
                      //         Text_Widget(
                      //           text: categoryProvider.counts != null
                      //               ? (categoryProvider.counts['DEACTIVATED']?.toString() ?? '0')
                      //               : '0',
                      //           // text: categoryProvider.deactivatedCustomers.toString(),
                      //
                      //           fontSize: width / 98,
                      //           fontweight: FontWeight.w700,
                      //           color: blue3F9D,
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      sizedBoxWT5,
                      InkWell(
                        onTap: () {
                          // Get filtered customers and export to Excel
                         List<CustomerDetails>  filteredCustomers = provider.getFilteredCustomers(provider.customerList);
                          provider.exportCustomersToExcel(filteredCustomers);
                        },
                        child: Container(
                          height: height / 15,
                          width: width / 7.5,
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(28),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 6,
                                spreadRadius: -0.25,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/excel icon.png",
                                scale: 4.5,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Download Excel",
                                fontSize: width / 108,
                                fontweight: wt500,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }
              ),
              sizedBoxHT8,
              Flexible(
                fit: FlexFit.tight,
                child: provider.isLoading?
                    const Center(
                      child: CircularProgressIndicator(
                        color: blue0DED,
                      ),
                    ):
                provider.customerList.isEmpty
                    ? const Center(child: Text("No customers found"))
                    // : _buildActiveCustomerTable(provider.getFilteredCustomers(provider.customerList), context),
                    : _buildActiveCustomerTable(provider.customerList, context),
              ),
              const PaginationForActiveCustomerTaskWidget()
              // Container(
              //   padding: EdgeInsets.symmetric(vertical: 8.0),
              //   color: Colors.blueGrey[50],
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       IconButton(
              //         onPressed: provider.currentPage > 1
              //             ? () => provider.previousPage()
              //             : null,
              //         icon: Icon(Icons.keyboard_arrow_left),
              //       ),
              //       Text(
              //         "Page ${provider.currentPage} / ${provider.totalPages}",
              //         style: TextStyle(fontSize: 16),
              //       ),
              //       IconButton(
              //         onPressed: provider.currentPage < provider.totalPages
              //             ? () => provider.nextPage()
              //             : null,
              //         icon: Icon(Icons.keyboard_arrow_right),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  // Update the Consumer<MainProvider> part in the table:
  Widget _buildActiveCustomerTable(
      List<CustomerDetails> customers, BuildContext context) {
    final extraProvider = Provider.of<CustomerCareWebMainProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final headings = [
      "SL.No",
      "Region",
      "Route",
      "Customer Name",
      "Customer ID",
      "Joined Date",
      "Mobile Number",
      "Service Day",
      "DSR Bottles",
      "Address",
      "Building Name",
      "Floor Number",
      "Room Number",
      "Date Of Enquiry",
      "Follow Up Date",
      "Customer Status",
    ];

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Table(
                border: const TableBorder.symmetric(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10)),
                  inside: BorderSide(color: Colors.transparent, width: 1),
                ),
                columnWidths: {
                  for (int i = 0; i < headings.length; i++)
                    i: i==4?const FixedColumnWidth(200):const FixedColumnWidth(150),
                },
                children: [
                  _buildTableRow(headings, isHeading: true, width: width, height: height),
                  ...List.generate(customers.length, (index) {
                    final customer = customers[index];

                    final formattedJoinedDate = customer.addedDate != null
                        ? "${customer.addedDate!.day.toString().padLeft(2, '0')}/"
                            "${customer.addedDate!.month.toString().padLeft(2, '0')}/"
                            "${customer.addedDate!.year}"
                        : "";

                    final formattedFollowUpDate = customer.followUpDate != null
                        ? "${customer.followUpDate!.day.toString().padLeft(2, '0')}/"
                        "${customer.followUpDate!.month.toString().padLeft(2, '0')}/"
                        "${customer.followUpDate!.year}"
                        : "";

                    final formattedEnquiryDate = customer.enquiryDate != null
                        ? "${customer.enquiryDate!.day.toString().padLeft(2, '0')}/"
                        "${customer.enquiryDate!.month.toString().padLeft(2, '0')}/"
                        "${customer.enquiryDate!.year}"
                        : "";

                    final List<String> rowData = [
                      // (index + 1).toString(),
                      customer.slNO.toString(),
                      customer.region,
                      customer.routeNumber,
                      customer.customerName,
                      customer.customerId,
                      formattedJoinedDate,
                      customer.mobilenumber,
                      customer.serviceDay,
                      // "Monday",
                      customer.dsrBottleCount.toString(),
                      customer.location,
                      customer.buildingName,
                      customer.floor,
                      customer.roomNumber,
                      formattedEnquiryDate,
                      formattedFollowUpDate,
                      customer.status,
                    ];

                    return _buildTableRow(rowData,
                        isHeading: false,
                        isOddRow: index % 2 == 1,
                        customer: customer, width: width, height: height);
                  }),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  TableRow _buildTableRow(
    List<String> cells, {
    required bool isHeading,
    bool isOddRow = false,
    CustomerDetails? customer,
        required double width,
        required double height
  }) {

    List<String> status = ["ACTIVE", 'INACTIVE', "VACATION"];
    return TableRow(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft: isHeading ? Radius.circular(10) : Radius.circular(0),
            topRight: isHeading ? Radius.circular(10) : Radius.circular(0)),
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.map((cell) {
        Widget content = status.contains(cell)?
        Container(
          alignment: Alignment.center,
          height: height / 15,
          child: Container(
            width: width / 18,
            height: height / 26,
            decoration: BoxDecoration(
              color: cell == "ACTIVE" ? webFC7 : cell == "VACATION" ? yellowFF00 : webBC8,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                cell,
                textAlign: TextAlign.center,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: black1111,
                ),
              ),
            ),
          ),
        )
        :Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          child: Text(
            cell,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontWeight: wt500,
              fontSize: font12,
              color: black1111,
            ),
          ),
        );

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: content,
        );
      }).toList(),
    );
  }
}
