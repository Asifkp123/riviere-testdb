import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'dart:math';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

import '../../../Customer Care (Web)/modalClass/modals.dart';
import '../../controllers/admin_controllers.dart';

class ServiceAgreementReportScreen extends StatelessWidget {
  ServiceAgreementReportScreen({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final homeProvider = Provider.of<AdminProviderTwo>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer<AdminProvider>(
              builder: (context1, filterProvider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset:
                            const Offset(0, 4), // changes position of shadow
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          sidebarProvider.isReportSidebarVisible == false
                              ? Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: whiteF4F5,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: InkWell(
                                  onTap: () {
                                    sidebarProvider
                                        .toggleReportSidebarVisibility();
                                  },
                                  child: Image.asset(
                                    'assets/arrow-right-double.png',
                                    scale: 4,
                                  )),
                            ),
                          )
                              : SizedBox(),
                          SizedBox(width: 16),
                          Text_Widget(
                            text: "Service Agreement Report",
                            fontSize: 22,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    // Filter Chips

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        children: [
                          Consumer<AdminProvider>(
                              builder: (context,adPro,_) {
                                return Container(
                                  width: 250,
                                  decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(30.0),
                                    ),
                                    // color: whiteFFFF,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.5),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(
                                            0, 1), // changes position of shadow
                                      ),
                                    ],
                                  ),
                                  child:  TextField(
                                    controller: adPro.agreementSearchController,
                                    decoration: InputDecoration(
                                      fillColor: whiteFFFF,
                                      filled: true,
                                      hintText: 'Search Name,ID,Building Name',
                                      prefixIcon: Padding(
                                        padding: EdgeInsets.only(left: 10.0),
                                        child: Icon(Icons.search),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(color: grey),
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(30.0),
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: grey),
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(30.0),
                                        ),
                                      ),
                                      disabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(color: grey),
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(30.0),
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                        BorderRadius.all(Radius.circular(30.0)),
                                      ),
                                    ),
                                  ),
                                );
                              }
                          ),
                          sizedBoxWT10,
                          Expanded(
                            flex: 14,
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () {
                                      homeProvider.selectFromDate(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Colors.white,
                                        border: Border.all(color: Colors.grey),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 1,
                                            blurRadius: 2,
                                            offset: const Offset(0, 0),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.calendar_month,
                                            color: grey5454,
                                            size: 24,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            homeProvider
                                                .formattedSelectedFromDate,
                                            style: TextStyle(
                                              fontSize: 15,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16.0),
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () {
                                      homeProvider.selectToDate(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Colors.white,
                                        border: Border.all(color: Colors.grey),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 1,
                                            blurRadius: 2,
                                            offset: const Offset(0, 0),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.calendar_month,
                                            color: grey5454,
                                            size: 24,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            homeProvider.formattedSelectedToDate,
                                            style: TextStyle(
                                              fontSize: 15,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16.0),
                                Expanded(
                                    flex: 1,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 1,
                                            blurRadius: 2,
                                            offset: const Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                      child: DropdownButtonExample(
                                        options: [
                                          'Region',
                                          'All',
                                          'Dubai',
                                          'Sharjah',
                                          'Al Ain',
                                          'Ajman',
                                          'Abu Dhabi'
                                        ],
                                        initialValue: 'Region',
                                      ),
                                    )),
                                SizedBox(width: 16.0),
                                Expanded(
                                    flex: 1,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 1,
                                            blurRadius: 2,
                                            offset: const Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                      child: CustomAutocomplete(
                                        showTitle: false,
                                        title: "",
                                        hintText: "Route",
                                        options: const [
                                          '101',
                                          '102',
                                          '103',
                                          '104',
                                          '105',
                                          '106'
                                        ],
                                        onSelected: (String selection) {},
                                        borderRadius: 30,
                                        borderColor: grey,
                                      ),
                                    )),
                                SizedBox(width: 16.0),
                                Expanded(
                                    flex: 1,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 1,
                                            blurRadius: 2,
                                            offset: const Offset(0, 1),
                                          ),
                                        ],
                                      ),
                                      child: DropdownButtonExample(
                                        options: [
                                          'Product',
                                          'All',
                                          'Pet Bottles',
                                          'Five Gallon',
                                          'Hot & Cool Dispenser',
                                          'Bottle Rack',
                                          'Manual Pump',
                                          'Tissue',
                                          'Mini Water Dispenser'
                                        ],
                                        initialValue: 'Product',
                                      ),
                                    )),
                              ],
                            ),
                          ),

                          SizedBox(width: 10.0),
                          // Expanded(flex: 2, child: SizedBox()),
                          Row(
                            children: [
                              Consumer<AdminProvider>(
                                  builder: (context1,adPro,_) {
                                    return InkWell(
                                      onTap: (){
                                        adPro.applyInitialPendingFilter(adPro.selectedServiceAgreementFilter,context);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 12, horizontal: 15),
                                        decoration: BoxDecoration(
                                            color: blue3F9D,
                                            borderRadius: BorderRadius.circular(27)),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.search,
                                              color: whiteFFFF,
                                            ),
                                            sizedBoxWT5,
                                            Text_Widget(
                                              text: 'Search',
                                              fontSize: 15,
                                              fontweight: FontWeight.w500,
                                              color: whiteF4F4,
                                            )
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                              ),
                              const SizedBox(width: 10.0),
                              Container(
                                  height: 50,
                                  width: 50,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: grey),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.replay,
                                      size: 30,
                                      color: black0000,
                                    ),
                                  )),
                            ],
                          ),
                          sizedBoxWT10,
                          Consumer<AdminProvider>(
                              builder: (context1,adminPro,_) {
                                return InkWell(
                                  onTap: (){
                                    adminPro.getDownLoadExcelForFilter(adminPro.selectedServiceAgreementFilter,context);
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 12),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(30),
                                        border: Border.all(color: blue3F9D)),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/icons/excel.png',
                                          scale: 4,
                                          color: blue3F9D,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 16.0, bottom: 16.0, right: 16.0),
                      child: Row(
                        children: [
                          Row(
                            children: ['New', 'Extra', 'Return', 'Lost', 'Cancel']
                                .map((filter) {
                              return Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 4),
                                child: InkWell(
                                  onTap: () {
                                    filterProvider
                                        .setSelectedServiceAgreementFilter(
                                        filter == 'New'?'NEW':filter == 'Extra'?'EXTRA':filter == 'Return'?'RETURN'
                                            :filter == 'Lost'?'LOST':filter == 'Cancel'?'CANCEL':'NEW', context);
                                  },
                                  child: Container(
                                    height: 45,
                                    width: 100,
                                    padding: const EdgeInsets.only(
                                        top: 8, bottom: 8, left: 16, right: 16),
                                    decoration: BoxDecoration(
                                      color: filterProvider.selectedServiceAgreementFilter =='NEW'? filter == 'New'? const Color(0xFF3F9DE0) : Colors.white
                                          :filterProvider.selectedServiceAgreementFilter =='EXTRA'? filter == 'Extra'? const Color(0xFF3F9DE0) : Colors.white
                                          :filterProvider.selectedServiceAgreementFilter =='RETURN'? filter == 'Return'? const Color(0xFF3F9DE0) : Colors.white
                                          :filterProvider.selectedServiceAgreementFilter =='LOST'? filter == 'Lost'? const Color(0xFF3F9DE0) : Colors.white
                                          :filterProvider.selectedServiceAgreementFilter =='CANCEL'? filter == 'Cancel' ? const Color(0xFF3F9DE0) : Colors.white
                                          :Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          blurRadius: 6,
                                          spreadRadius: -0.25,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          filter,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: filterProvider.selectedServiceAgreementFilter =='NEW'? filter == 'New'? Colors.white : Colors.black
                                                :filterProvider.selectedServiceAgreementFilter =='EXTRA'? filter == 'Extra'? Colors.white : Colors.black
                                                :filterProvider.selectedServiceAgreementFilter =='RETURN'? filter == 'Return'? Colors.white : Colors.black
                                                :filterProvider.selectedServiceAgreementFilter =='LOST'? filter == 'Lost'? Colors.white : Colors.black
                                                :filterProvider.selectedServiceAgreementFilter =='CANCEL'? filter == 'Cancel' ? Colors.white : Colors.black
                                                :Colors.black,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          Expanded(
                              flex: 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: DropdownButtonExample(
                                  options: [
                                    'Customer Type',
                                    'Residence Customer',
                                    'Corporate customer',
                                    'Watch Man',
                                    'Shop',
                                  ],
                                  initialValue: 'Customer Type',
                                ),
                              )),
                          sizedBoxWT10,
                          Expanded(
                              flex: 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: DropdownButtonExample(
                                  options: [
                                    'Service Day',
                                    'Monday',
                                    'Tuesday',
                                    'Wednesday',
                                    'Thursday',
                                    'Saturday',
                                    'Sunday',
                                  ],
                                  initialValue: 'Service Day',
                                ),
                              )),
                          sizedBoxWT10,
                          Expanded(
                              flex: 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: DropdownButtonExample(
                                  options: [
                                    'Sales Executive',
                                    'John Doe',
                                    'Jane Smith',
                                    'Michael Brown',
                                    'Emily Davis',
                                    'Chris Green',
                                    'David Wilson',
                                    'Patricia White',
                                    'Daniel Martinez',
                                    'Linda Lewis',
                                    'Paul Walker',
                                  ],
                                  initialValue: 'Sales Executive',
                                ),
                              )),
                          sizedBoxWT10,
                          Expanded(
                              flex: 1,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.5),
                                      spreadRadius: 1,
                                      blurRadius: 2,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: DropdownButtonExample(
                                  options: [
                                    'Salesman',
                                    'George King',
                                    'Sarah Hall',
                                    'Henry Scott',
                                    'Laura Young',
                                    'Irene Baker',
                                    'Kevin Nelson',
                                    'Jackie Perez',
                                    'Louis Turner',
                                    'Karen Roberts',
                                    'Mark Phillips',
                                    'Jackie Evans'
                                  ],
                                  initialValue: 'Salesman',
                                ),
                              )),
                        ],
                      ),
                    ),

                  ],
                );
              },
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Container(
                child: Consumer<AdminProvider>(
                  builder: (context1, filterProvider, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Container(
                        //   padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                        //   decoration: BoxDecoration(
                        //     color: whiteFFFF,
                        //     boxShadow: [
                        //       BoxShadow(
                        //         color: Colors.grey.withOpacity(0.1),
                        //         spreadRadius: 1,
                        //         blurRadius: 2,
                        //         offset:
                        //             const Offset(0, 4), // changes position of shadow
                        //       ),
                        //     ],
                        //   ),
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.start,
                        //     children: [
                        //       sidebarProvider.isReportSidebarVisible == false
                        //           ? Container(
                        //               height: 40,
                        //               width: 40,
                        //               decoration: BoxDecoration(
                        //                 color: whiteF4F5,
                        //                 borderRadius: BorderRadius.circular(10),
                        //               ),
                        //               child: Center(
                        //                 child: InkWell(
                        //                     onTap: () {
                        //                       sidebarProvider
                        //                           .toggleReportSidebarVisibility();
                        //                     },
                        //                     child: Image.asset(
                        //                       'assets/arrow-right-double.png',
                        //                       scale: 4,
                        //                     )),
                        //               ),
                        //             )
                        //           : SizedBox(),
                        //       SizedBox(width: 16),
                        //       Text_Widget(
                        //         text: "Service Agreement Report",
                        //         fontSize: 22,
                        //         fontweight: wt500,
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // sizedBoxHT10,
                        // // Filter Chips
                        //
                        // Padding(
                        //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        //   child: Row(
                        //     children: [
                        //       Consumer<AdminProvider>(
                        //         builder: (context,adPro,_) {
                        //           return Container(
                        //             width: 250,
                        //             decoration: BoxDecoration(
                        //               borderRadius: const BorderRadius.all(
                        //                 Radius.circular(30.0),
                        //               ),
                        //               // color: whiteFFFF,
                        //               boxShadow: [
                        //                 BoxShadow(
                        //                   color: Colors.grey.withOpacity(0.5),
                        //                   spreadRadius: 1,
                        //                   blurRadius: 2,
                        //                   offset: const Offset(
                        //                       0, 1), // changes position of shadow
                        //                 ),
                        //               ],
                        //             ),
                        //             child:  TextField(
                        //               controller: adPro.agreementSearchController,
                        //               decoration: InputDecoration(
                        //                 fillColor: whiteFFFF,
                        //                 filled: true,
                        //                 hintText: 'Search Name,ID,Building Name',
                        //                 prefixIcon: Padding(
                        //                   padding: EdgeInsets.only(left: 10.0),
                        //                   child: Icon(Icons.search),
                        //                 ),
                        //                 border: OutlineInputBorder(
                        //                   borderSide: BorderSide(color: grey),
                        //                   borderRadius: BorderRadius.all(
                        //                     Radius.circular(30.0),
                        //                   ),
                        //                 ),
                        //                 enabledBorder: OutlineInputBorder(
                        //                   borderSide: BorderSide(color: grey),
                        //                   borderRadius: BorderRadius.all(
                        //                     Radius.circular(30.0),
                        //                   ),
                        //                 ),
                        //                 disabledBorder: OutlineInputBorder(
                        //                   borderSide: BorderSide(color: grey),
                        //                   borderRadius: BorderRadius.all(
                        //                     Radius.circular(30.0),
                        //                   ),
                        //                 ),
                        //                 focusedBorder: OutlineInputBorder(
                        //                   borderRadius:
                        //                       BorderRadius.all(Radius.circular(30.0)),
                        //                 ),
                        //               ),
                        //             ),
                        //           );
                        //         }
                        //       ),
                        //       sizedBoxWT10,
                        //       Expanded(
                        //         flex: 14,
                        //         child: Row(
                        //           children: [
                        //             Expanded(
                        //               flex: 1,
                        //               child: InkWell(
                        //                 onTap: () {
                        //                   homeProvider.selectFromDate(context);
                        //                 },
                        //                 child: Container(
                        //                   padding: const EdgeInsets.symmetric(
                        //                       vertical: 12),
                        //                   decoration: BoxDecoration(
                        //                     borderRadius: BorderRadius.circular(30),
                        //                     color: Colors.white,
                        //                     border: Border.all(color: Colors.grey),
                        //                     boxShadow: [
                        //                       BoxShadow(
                        //                         color: Colors.grey.withOpacity(0.5),
                        //                         spreadRadius: 1,
                        //                         blurRadius: 2,
                        //                         offset: const Offset(0, 0),
                        //                       ),
                        //                     ],
                        //                   ),
                        //                   child: Row(
                        //                     mainAxisAlignment:
                        //                         MainAxisAlignment.center,
                        //                     children: [
                        //                       Icon(
                        //                         Icons.calendar_month,
                        //                         color: grey5454,
                        //                         size: 24,
                        //                       ),
                        //                       SizedBox(width: 5),
                        //                       Text(
                        //                         homeProvider
                        //                             .formattedSelectedFromDate,
                        //                         style: TextStyle(
                        //                           fontSize: 15,
                        //                         ),
                        //                         overflow: TextOverflow.ellipsis,
                        //                       ),
                        //                     ],
                        //                   ),
                        //                 ),
                        //               ),
                        //             ),
                        //             SizedBox(width: 16.0),
                        //             Expanded(
                        //               flex: 1,
                        //               child: InkWell(
                        //                 onTap: () {
                        //                   homeProvider.selectToDate(context);
                        //                 },
                        //                 child: Container(
                        //                   padding: const EdgeInsets.symmetric(
                        //                       vertical: 12),
                        //                   decoration: BoxDecoration(
                        //                     borderRadius: BorderRadius.circular(30),
                        //                     color: Colors.white,
                        //                     border: Border.all(color: Colors.grey),
                        //                     boxShadow: [
                        //                       BoxShadow(
                        //                         color: Colors.grey.withOpacity(0.5),
                        //                         spreadRadius: 1,
                        //                         blurRadius: 2,
                        //                         offset: const Offset(0, 0),
                        //                       ),
                        //                     ],
                        //                   ),
                        //                   child: Row(
                        //                     mainAxisAlignment:
                        //                         MainAxisAlignment.center,
                        //                     children: [
                        //                       Icon(
                        //                         Icons.calendar_month,
                        //                         color: grey5454,
                        //                         size: 24,
                        //                       ),
                        //                       SizedBox(width: 5),
                        //                       Text(
                        //                         homeProvider.formattedSelectedToDate,
                        //                         style: TextStyle(
                        //                           fontSize: 15,
                        //                         ),
                        //                         overflow: TextOverflow.ellipsis,
                        //                       ),
                        //                     ],
                        //                   ),
                        //                 ),
                        //               ),
                        //             ),
                        //             SizedBox(width: 16.0),
                        //             Expanded(
                        //                 flex: 1,
                        //                 child: Container(
                        //                   decoration: BoxDecoration(
                        //                     borderRadius: BorderRadius.circular(30),
                        //                     boxShadow: [
                        //                       BoxShadow(
                        //                         color: Colors.grey.withOpacity(0.5),
                        //                         spreadRadius: 1,
                        //                         blurRadius: 2,
                        //                         offset: const Offset(0, 1),
                        //                       ),
                        //                     ],
                        //                   ),
                        //                   child: DropdownButtonExample(
                        //                     options: [
                        //                       'Region',
                        //                       'All',
                        //                       'Dubai',
                        //                       'Sharjah',
                        //                       'Al Ain',
                        //                       'Ajman',
                        //                       'Abu Dhabi'
                        //                     ],
                        //                     initialValue: 'Region',
                        //                   ),
                        //                 )),
                        //             SizedBox(width: 16.0),
                        //             Expanded(
                        //                 flex: 1,
                        //                 child: Container(
                        //                   decoration: BoxDecoration(
                        //                     borderRadius: BorderRadius.circular(30),
                        //                     boxShadow: [
                        //                       BoxShadow(
                        //                         color: Colors.grey.withOpacity(0.5),
                        //                         spreadRadius: 1,
                        //                         blurRadius: 2,
                        //                         offset: const Offset(0, 1),
                        //                       ),
                        //                     ],
                        //                   ),
                        //                   child: CustomAutocomplete(
                        //                     showTitle: false,
                        //                     title: "",
                        //                     hintText: "Route",
                        //                     options: const [
                        //                       '101',
                        //                       '102',
                        //                       '103',
                        //                       '104',
                        //                       '105',
                        //                       '106'
                        //                     ],
                        //                     onSelected: (String selection) {},
                        //                     borderRadius: 30,
                        //                     borderColor: grey,
                        //                   ),
                        //                 )),
                        //             SizedBox(width: 16.0),
                        //             Expanded(
                        //                 flex: 1,
                        //                 child: Container(
                        //                   decoration: BoxDecoration(
                        //                     borderRadius: BorderRadius.circular(30),
                        //                     boxShadow: [
                        //                       BoxShadow(
                        //                         color: Colors.grey.withOpacity(0.5),
                        //                         spreadRadius: 1,
                        //                         blurRadius: 2,
                        //                         offset: const Offset(0, 1),
                        //                       ),
                        //                     ],
                        //                   ),
                        //                   child: DropdownButtonExample(
                        //                     options: [
                        //                       'Product',
                        //                       'All',
                        //                       'Pet Bottles',
                        //                       'Five Gallon',
                        //                       'Hot & Cool Dispenser',
                        //                       'Bottle Rack',
                        //                       'Manual Pump',
                        //                       'Tissue',
                        //                       'Mini Water Dispenser'
                        //                     ],
                        //                     initialValue: 'Product',
                        //                   ),
                        //                 )),
                        //           ],
                        //         ),
                        //       ),
                        //
                        //       SizedBox(width: 10.0),
                        //       // Expanded(flex: 2, child: SizedBox()),
                        //       Row(
                        //         children: [
                        //           Consumer<AdminProvider>(
                        //             builder: (context1,adPro,_) {
                        //               return InkWell(
                        //                 onTap: (){
                        //                   adPro.applyInitialPendingFilter(adPro.selectedServiceAgreementFilter,context);
                        //                 },
                        //                 child: Container(
                        //                   padding: EdgeInsets.symmetric(
                        //                       vertical: 12, horizontal: 15),
                        //                   decoration: BoxDecoration(
                        //                       color: blue3F9D,
                        //                       borderRadius: BorderRadius.circular(27)),
                        //                   child: Row(
                        //                     mainAxisAlignment: MainAxisAlignment.center,
                        //                     children: [
                        //                       Icon(
                        //                         Icons.search,
                        //                         color: whiteFFFF,
                        //                       ),
                        //                       sizedBoxWT5,
                        //                       Text_Widget(
                        //                         text: 'Search',
                        //                         fontSize: 15,
                        //                         fontweight: FontWeight.w500,
                        //                         color: whiteF4F4,
                        //                       )
                        //                     ],
                        //                   ),
                        //                 ),
                        //               );
                        //             }
                        //           ),
                        //           const SizedBox(width: 10.0),
                        //           Container(
                        //               height: 50,
                        //               width: 50,
                        //               padding: EdgeInsets.all(10),
                        //               decoration: BoxDecoration(
                        //                 border: Border.all(color: grey),
                        //                 shape: BoxShape.circle,
                        //               ),
                        //               child: Center(
                        //                 child: Icon(
                        //                   Icons.replay,
                        //                   size: 30,
                        //                   color: black0000,
                        //                 ),
                        //               )),
                        //         ],
                        //       ),
                        //       sizedBoxWT10,
                        //       Consumer<AdminProvider>(
                        //         builder: (context1,adminPro,_) {
                        //           return InkWell(
                        //             onTap: (){
                        //               adminPro.getDownLoadExcelForFilter(adminPro.selectedServiceAgreementFilter,context);
                        //             },
                        //             child: Container(
                        //               padding: EdgeInsets.symmetric(
                        //                   vertical: 12, horizontal: 12),
                        //               decoration: BoxDecoration(
                        //                   color: whiteFFFF,
                        //                   borderRadius: BorderRadius.circular(30),
                        //                   border: Border.all(color: blue3F9D)),
                        //               child: Row(
                        //                 mainAxisAlignment: MainAxisAlignment.center,
                        //                 children: [
                        //                   Image.asset(
                        //                     'assets/icons/excel.png',
                        //                     scale: 4,
                        //                     color: blue3F9D,
                        //                   ),
                        //                 ],
                        //               ),
                        //             ),
                        //           );
                        //         }
                        //       ),
                        //     ],
                        //   ),
                        // ),
                        // sizedBoxHT10,
                        // Padding(
                        //   padding: const EdgeInsets.only(
                        //       left: 16.0, bottom: 16.0, right: 16.0),
                        //   child: Row(
                        //     children: [
                        //       Row(
                        //         children: ['New', 'Extra', 'Return', 'Lost', 'Cancel']
                        //             .map((filter) {
                        //           return Padding(
                        //             padding:
                        //                 const EdgeInsets.symmetric(horizontal: 4),
                        //             child: InkWell(
                        //               onTap: () {
                        //                 filterProvider
                        //                     .setSelectedServiceAgreementFilter(
                        //                         filter == 'New'?'NEW':filter == 'Extra'?'EXTRA':filter == 'Return'?'RETURN'
                        //                             :filter == 'Lost'?'LOST':filter == 'Cancel'?'CANCEL':'NEW', context);
                        //               },
                        //               child: Container(
                        //                 height: 45,
                        //                 width: 100,
                        //                 padding: const EdgeInsets.only(
                        //                     top: 8, bottom: 8, left: 16, right: 16),
                        //                 decoration: BoxDecoration(
                        //                   color: filterProvider.selectedServiceAgreementFilter =='NEW'? filter == 'New'? const Color(0xFF3F9DE0) : Colors.white
                        //                       :filterProvider.selectedServiceAgreementFilter =='EXTRA'? filter == 'Extra'? const Color(0xFF3F9DE0) : Colors.white
                        //                       :filterProvider.selectedServiceAgreementFilter =='RETURN'? filter == 'Return'? const Color(0xFF3F9DE0) : Colors.white
                        //                       :filterProvider.selectedServiceAgreementFilter =='LOST'? filter == 'Lost'? const Color(0xFF3F9DE0) : Colors.white
                        //                       :filterProvider.selectedServiceAgreementFilter =='CANCEL'? filter == 'Cancel' ? const Color(0xFF3F9DE0) : Colors.white
                        //                       :Colors.white,
                        //                   boxShadow: [
                        //                     BoxShadow(
                        //                       color: Colors.black.withOpacity(0.2),
                        //                       blurRadius: 6,
                        //                       spreadRadius: -0.25,
                        //                       offset: const Offset(0, 4),
                        //                     ),
                        //                   ],
                        //                   borderRadius: BorderRadius.circular(16),
                        //                 ),
                        //                 child: Row(
                        //                   mainAxisAlignment: MainAxisAlignment.center,
                        //                   crossAxisAlignment:
                        //                       CrossAxisAlignment.center,
                        //                   children: [
                        //                     Text(
                        //                       filter,
                        //                       textAlign: TextAlign.center,
                        //                       style: TextStyle(
                        //                         color: filterProvider.selectedServiceAgreementFilter =='NEW'? filter == 'New'? Colors.white : Colors.black
                        //                             :filterProvider.selectedServiceAgreementFilter =='EXTRA'? filter == 'Extra'? Colors.white : Colors.black
                        //                             :filterProvider.selectedServiceAgreementFilter =='RETURN'? filter == 'Return'? Colors.white : Colors.black
                        //                             :filterProvider.selectedServiceAgreementFilter =='LOST'? filter == 'Lost'? Colors.white : Colors.black
                        //                             :filterProvider.selectedServiceAgreementFilter =='CANCEL'? filter == 'Cancel' ? Colors.white : Colors.black
                        //                             :Colors.black,
                        //                         fontSize: 14,
                        //                         fontWeight: FontWeight.w600,
                        //                       ),
                        //                     ),
                        //                   ],
                        //                 ),
                        //               ),
                        //             ),
                        //           );
                        //         }).toList(),
                        //       ),
                        //       Expanded(
                        //           flex: 1,
                        //           child: Container(
                        //             decoration: BoxDecoration(
                        //               borderRadius: BorderRadius.circular(30),
                        //               boxShadow: [
                        //                 BoxShadow(
                        //                   color: Colors.grey.withOpacity(0.5),
                        //                   spreadRadius: 1,
                        //                   blurRadius: 2,
                        //                   offset: const Offset(0, 1),
                        //                 ),
                        //               ],
                        //             ),
                        //             child: DropdownButtonExample(
                        //               options: [
                        //                 'Customer Type',
                        //                 'Residence Customer',
                        //                 'Corporate customer',
                        //                 'Watch Man',
                        //                 'Shop',
                        //               ],
                        //               initialValue: 'Customer Type',
                        //             ),
                        //           )),
                        //       sizedBoxWT10,
                        //       Expanded(
                        //           flex: 1,
                        //           child: Container(
                        //             decoration: BoxDecoration(
                        //               borderRadius: BorderRadius.circular(30),
                        //               boxShadow: [
                        //                 BoxShadow(
                        //                   color: Colors.grey.withOpacity(0.5),
                        //                   spreadRadius: 1,
                        //                   blurRadius: 2,
                        //                   offset: const Offset(0, 1),
                        //                 ),
                        //               ],
                        //             ),
                        //             child: DropdownButtonExample(
                        //               options: [
                        //                 'Service Day',
                        //                 'Monday',
                        //                 'Tuesday',
                        //                 'Wednesday',
                        //                 'Thursday',
                        //                 'Saturday',
                        //                 'Sunday',
                        //               ],
                        //               initialValue: 'Service Day',
                        //             ),
                        //           )),
                        //       sizedBoxWT10,
                        //       Expanded(
                        //           flex: 1,
                        //           child: Container(
                        //             decoration: BoxDecoration(
                        //               borderRadius: BorderRadius.circular(30),
                        //               boxShadow: [
                        //                 BoxShadow(
                        //                   color: Colors.grey.withOpacity(0.5),
                        //                   spreadRadius: 1,
                        //                   blurRadius: 2,
                        //                   offset: const Offset(0, 1),
                        //                 ),
                        //               ],
                        //             ),
                        //             child: DropdownButtonExample(
                        //               options: [
                        //                 'Sales Executive',
                        //                 'John Doe',
                        //                 'Jane Smith',
                        //                 'Michael Brown',
                        //                 'Emily Davis',
                        //                 'Chris Green',
                        //                 'David Wilson',
                        //                 'Patricia White',
                        //                 'Daniel Martinez',
                        //                 'Linda Lewis',
                        //                 'Paul Walker',
                        //               ],
                        //               initialValue: 'Sales Executive',
                        //             ),
                        //           )),
                        //       sizedBoxWT10,
                        //       Expanded(
                        //           flex: 1,
                        //           child: Container(
                        //             decoration: BoxDecoration(
                        //               borderRadius: BorderRadius.circular(30),
                        //               boxShadow: [
                        //                 BoxShadow(
                        //                   color: Colors.grey.withOpacity(0.5),
                        //                   spreadRadius: 1,
                        //                   blurRadius: 2,
                        //                   offset: const Offset(0, 1),
                        //                 ),
                        //               ],
                        //             ),
                        //             child: DropdownButtonExample(
                        //               options: [
                        //                 'Salesman',
                        //                 'George King',
                        //                 'Sarah Hall',
                        //                 'Henry Scott',
                        //                 'Laura Young',
                        //                 'Irene Baker',
                        //                 'Kevin Nelson',
                        //                 'Jackie Perez',
                        //                 'Louis Turner',
                        //                 'Karen Roberts',
                        //                 'Mark Phillips',
                        //                 'Jackie Evans'
                        //               ],
                        //               initialValue: 'Salesman',
                        //             ),
                        //           )),
                        //     ],
                        //   ),
                        // ),

                        // Data Table
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _getTableForFilter(
                              filterProvider.selectedServiceAgreementFilter, context),
                        ),

                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          Container(
            width: width,
            color: clFFFFFF,
            child: Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Center(child: const paginationWidget()),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== NEW AGREEMENT TABLE ====================
class NewAgreementTable extends StatelessWidget {
  const NewAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingFetchPendingTask) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: CircularProgressIndicator(color: Color(0xFF3F9DFF),),),
      );
    }

    if (agreementProvider.filterServiceAgreementReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    // List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
    //     agreementProvider.filterServiceAgreementReportList
    // );
    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Date&Time', style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff', style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Type',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Name',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer ID',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Phone Number',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Service Day',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('DSR Bottles',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Address',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Name',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Number',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Floor',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Room Number',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Products & Quantity',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),

          ],
          rows: List.generate(agreementProvider.filterServiceAgreementReportList.length, (index) {
            final model = agreementProvider.filterServiceAgreementReportList[index];

            return DataRow(
              color: MaterialStateProperty.all(
                  index.isEven ? Colors.white : const Color(0xFFF5F5F5)
              ),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(model.region,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.route,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByDateMillis != null
                    ? DateFormat('dd/MM/yyyy hh:mm a').format(
                    DateTime.fromMillisecondsSinceEpoch(model.addedByDateMillis!)) : '',
                  style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerId,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerPhone,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.serviceDay,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.streetName??'',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingNumber,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(_buildProductAndQuantityCell(model)),

              ],
            );
          }),
        ),
      ),
    );
  }

}

Widget _buildProductAndQuantityCell(ServiceAgreementModel model) {
  final List<String> productNames = [];
  final List<String> productQuantities = [];

  /// Five Gallon (Deposit / Facility / Sales)
  if ((model.fiveGallonBottle?['DEPOSIT'] ?? 0) > 0) {
    productNames.add("Five Gallon - Deposit");
    productQuantities.add(model.fiveGallonBottle?['DEPOSIT'].toString() ?? "0");
  }
  if ((model.fiveGallonBottle?['FACILITY'] ?? 0) > 0) {
    productNames.add("Five Gallon - Facility");
    productQuantities.add(model.fiveGallonBottle?['FACILITY'].toString() ?? "0");
  }
  if ((model.fiveGallonBottle?['TOTAL_COUNT'] ?? 0) > 0) {
    productNames.add("Five Gallon - Sales");
    productQuantities.add(model.fiveGallonBottle?['TOTAL_COUNT'].toString() ?? "0");
  }

  /// Other Products
  if ((model.products?['HOT_COOL_DISPENSER'] ?? 0) > 0) {
    productNames.add("Hot & Cool Dispenser");
    productQuantities.add(model.products?['HOT_COOL_DISPENSER'].toString() ?? "0");
  }
  if ((model.products?['BOTTLE_RACK'] ?? 0) > 0) {
    productNames.add("Bottle Rack");
    productQuantities.add(model.products?['BOTTLE_RACK'].toString() ?? "0");
  }
  if ((model.products?['MINI_DISPENSER'] ?? 0) > 0) {
    productNames.add("Mini Dispenser");
    productQuantities.add(model.products?['MINI_DISPENSER'].toString() ?? "0");
  }

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: productNames.isEmpty
          ? [Text("")]
          : List.generate(productNames.length, (i) {
        return Text("${productNames[i]} (${productQuantities[i]})",
          style: const TextStyle(
            color: Color(0xFF545454),
            fontSize: 14,
            fontWeight: FontWeight.w600),);
      }),
    ),
  );
}


// ==================== EXTRA AGREEMENT TABLE ====================
class ExtraAgreementTable extends StatelessWidget {
  const ExtraAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingFetchPendingTask) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator(color: Color(0xFF3F9DFF),)));
    }

    if (agreementProvider.filterServiceAgreementReportList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),          columns: const [
            DataColumn(label: Text('SL', style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Date&Time',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Extra Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff', style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
          ],
          rows: List.generate(agreementProvider.filterServiceAgreementReportList.length, (index) {
            final model = agreementProvider.filterServiceAgreementReportList[index];

            return DataRow(
              color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(model.region,style: const TextStyle(
            color: Color(0xFF545454),
            fontSize: 14,
            fontWeight: FontWeight.w600),),),
                DataCell(Text(model.route,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByDateMillis != null
                    ? DateFormat('dd/MM/yyyy hh:mm a').format(
                    DateTime.fromMillisecondsSinceEpoch(model.addedByDateMillis!)) : '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text((model.extraDeposit + model.extraFacility).toString())),
                DataCell(Text(model.addedByName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerId,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerPhone,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.serviceDay,
                  style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.dsrBottle.toString(),
                  style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.streetName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingNumber,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(_buildProductAndQuantityCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }

}

// ==================== RETURN AGREEMENT TABLE ====================
class ReturnAgreementTable extends StatelessWidget {
  const ReturnAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingFetchPendingTask) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator(color: Color(0xFF3F9DFF),)));
    }

    if (agreementProvider.filterServiceAgreementReportList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Date&Time',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Returned Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Remarks',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
          ],
          rows: List.generate(agreementProvider.filterServiceAgreementReportList.length, (index) {
            final model = agreementProvider.filterServiceAgreementReportList[index];

            return DataRow(
              color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(model.region,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.route,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByDateMillis != null
                    ? DateFormat('dd/MM/yyyy hh:mm a').format(
                    DateTime.fromMillisecondsSinceEpoch(model.addedByDateMillis!)) : '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.requiredBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.remark,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerId,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerPhone,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.serviceDay,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.streetName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingNumber,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(_buildProductAndQuantityCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }

}

// ==================== LOST AGREEMENT TABLE ====================
class LostAgreementTable extends StatelessWidget {
  const LostAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingFetchPendingTask) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator(color: Color(0xFF3F9DFF),)));
    }

    if (agreementProvider.filterServiceAgreementReportList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    // List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
    //     agreementProvider.filterServiceAgreementReportList
    // );
    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Date&Time',   style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Lost Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Remarks',   style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
          ],
          rows: List.generate(agreementProvider.filterServiceAgreementReportList.length, (index) {
            final model = agreementProvider.filterServiceAgreementReportList[index];

            return DataRow(
              color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(model.region,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.route,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByDateMillis != null
                    ? DateFormat('dd/MM/yyyy hh:mm a').format(
                    DateTime.fromMillisecondsSinceEpoch(model.addedByDateMillis!)) : '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.requiredBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.remark,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerId,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerPhone,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.serviceDay,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.streetName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingNumber,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(_buildProductAndQuantityCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ==================== CANCEL AGREEMENT TABLE ====================
class CancelAgreementTable extends StatelessWidget {
  const CancelAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingFetchPendingTask) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator(color: Color(0xFF3F9DFF),)));
    }

    if (agreementProvider.filterServiceAgreementReportList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Date&Time',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Cancelled Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Remarks',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
          ],
          rows: List.generate(agreementProvider.filterServiceAgreementReportList.length, (index) {
            final model = agreementProvider.filterServiceAgreementReportList[index];

            return DataRow(
              color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(model.region,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.route,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByDateMillis != null
                    ? DateFormat('dd/MM/yyyy hh:mm a').format(
                    DateTime.fromMillisecondsSinceEpoch(model.addedByDateMillis!)) : '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.requiredBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.remark,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerId,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerPhone,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.serviceDay,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.streetName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingNumber,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(_buildProductAndQuantityCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }

}

Widget _getTableForFilter(String filter, BuildContext context) {
  switch (filter) {
    case 'NEW':
      return const NewAgreementTable();
    case 'EXTRA':
      return const ExtraAgreementTable();
    case 'RETURN':
      return const ReturnAgreementTable();
    case 'LOST':
      return const LostAgreementTable();
    case 'CANCEL':
      return const CancelAgreementTable();
    default:
      return const NewAgreementTable();
  }
}



class FirestorePaginationWidget extends StatelessWidget {
  final int totalDocCount;
  final int pageSize;
  final int currentPageIndex;
  final bool isLoading;
  final String callType;
  final Function(int pageIndex, String callType) onPageSelected;
  final Function() onPreviousPage;
  final Function(String callType) onNextPage;
  final Color selectedColor;
  final Color unselectedColor;
  final Color borderColor;
  final Color textColor;
  final Color selectedTextColor;

  const FirestorePaginationWidget({
    Key? key,
    required this.totalDocCount,
    required this.pageSize,
    required this.currentPageIndex,
    required this.isLoading,
    required this.callType,
    required this.onPageSelected,
    required this.onPreviousPage,
    required this.onNextPage,
    this.selectedColor = const Color(0xFF3F9DFF),
    this.unselectedColor = Colors.white,
    this.borderColor = const Color(0xFF9B9B9B),
    this.textColor = const Color(0xFF111111),
    this.selectedTextColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final int totalPages = (totalDocCount / pageSize).ceil();
    final int displayPage = currentPageIndex + 1; // Convert 0-based to 1-based for display

    print('Pagination Widget: totalDocs=$totalDocCount, pageSize=$pageSize, '
        'totalPages=$totalPages, currentIndex=$currentPageIndex, displayPage=$displayPage');

    if (totalPages <= 0) {
      return const SizedBox.shrink();
    }

    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Previous Button
            _buildPageButton(
              icon: Icons.chevron_left,
              onPressed: currentPageIndex > 0 && !isLoading
                  ? () {
                print('Previous button pressed, currentIndex: $currentPageIndex');
                onPreviousPage();
              }
                  : null,
            ),

            // Page Number Buttons
            ...List.generate(
              totalPages > 5 ? 5 : totalPages,
                  (index) {
                // Calculate which page numbers to show
                int startPage = displayPage > 3 ? displayPage - 2 : 1;
                if (startPage + 4 > totalPages) {
                  startPage = (totalPages - 4).clamp(1, totalPages);
                }
                final pageNumber = startPage + index;
                final pageIndex = pageNumber - 1; // Convert back to 0-based index

                return _buildPageButton(
                  text: pageNumber.toString(),
                  isSelected: pageIndex == currentPageIndex,
                  onPressed: !isLoading
                      ? () {
                    print('Selecting page: $pageNumber (index: $pageIndex)');
                    onPageSelected(pageIndex, callType);
                  }
                      : null,
                );
              },
            ),

            // Next Button
            _buildPageButton(
              icon: Icons.chevron_right,
              onPressed: currentPageIndex < totalPages - 1 && !isLoading
                  ? () {
                print('Next button pressed, currentIndex: $currentPageIndex, totalPages: $totalPages');
                onNextPage(callType);
              }
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageButton({
    String? text,
    IconData? icon,
    bool isSelected = false,
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? selectedColor : unselectedColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: onPressed == null ? borderColor.withOpacity(0.3) : borderColor,
            ),
          ),
          child: Center(
            child: text != null
                ? Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isSelected ? selectedTextColor : textColor,
              ),
            )
                : Icon(
              icon,
              color: onPressed == null
                  ? (isSelected ? selectedTextColor : textColor).withOpacity(0.3)
                  : (isSelected ? selectedTextColor : textColor),
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

class paginationWidget extends StatelessWidget {
  const paginationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Replace YourProvider with your actual provider name
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.pendingTaskDocCount,
          pageSize: provider.pendingTaskPageSize,
          currentPageIndex: provider.pendingTaskCurrentPageIndex,
          isLoading: provider.isLoadingFetchPendingTask,
          callType: provider.selectedServiceAgreementFilter,
          onPageSelected: (pageIndex, callType) {
            provider.fetchActivityAtPage(pageIndex, callType);
          },
          onPreviousPage: () {
            provider.fetchPreviousActivity();
          },
          onNextPage: (callType) {
            provider.fetchNextActivity(callType);
          },
          // Optional: Customize colors
          selectedColor: const Color(0xFF3F9DFF),
          unselectedColor: Colors.white,
          borderColor: const Color(0xFF9B9B9B),
          textColor: const Color(0xFF111111),
          selectedTextColor: Colors.white,
        );
      },
    );
  }
}