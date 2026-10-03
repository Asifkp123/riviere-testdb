import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import 'serviceAgreementSub.dart';
import 'service_request_for_customer.dart';
import 'shiftloc_customer.dart';
import 'youAreOnVactionScreen.dart';
import '../../../widget/profile_info_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../widget/containerWidget.dart';
import '../../Login Screen/registrationScreen.dart';
import '../../LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import '../Home/views/doNotDisturbScreen_CA.dart';
import '../Home/views/myorder_subscriber.dart';
import 'CustomerSupportSub.dart';
import 'In_hand_Products.dart';
import 'bottleConsumption.dart';
import 'cancel_delivery_customer.dart';
import 'complaintRegistrationScreen.dart';
import 'markVacationScreen.dart';
import 'return_product_page.dart';
import 'switchAccountScreen.dart';

class ProfilescreenSubscriber extends StatelessWidget {
  String customerId;
  ProfilescreenSubscriber({super.key, required this.customerId});

  final List<String> gridimg = [
    'assets/icons/vac.png',
    'assets/icons/currency_exchange_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png',
    'assets/icons/gpp_bad_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png',
    'assets/icons/do_not_disturb_on.png',
    'assets/images/power-service-customer.png',
    'assets/icons/archive.png',
    'assets/cancelorder.png',
  ];

  final List<String> gridtitle = [
    'Mark Vacation',
    'Shift Location',
    'Register a Complaint',
    'DND\nDo not Disturb',
    'Service Request',
    'Return Product',
    'Cancel Delivery',
  ];

  final List<String> demoImage = [
    'assets/icons/package_2.png',
    'assets/icons/update.png',
    'assets/icons/activity.png',
    'assets/icons/archive.png',
    'assets/icons/support_agent.png',
  ];

  final List<String> head = [
    'My Orders',
    'Consumption History',
    'Service Agreements',
    'In Hand Products',
    'Customer Support',
  ];
  late final List<Widget> headPages = [
    const MyOrderSubscriber(),
    const MyOrderSubscriber(),
    // bottleConsumption(),
    serviceAgreementSub(
      customerId: customerId,
    ),
    In_hand_Products(
      customerId: customerId,
    ),
    const CustomerSupportSub()
  ];
  final List<String> headitem = [
    'Tap to see your orders',
    'Tap to see all consumption history',
    'Tap to see all consumption history',
    'Tap to see all Assets & Accessories',
    'Tap to any kind of customer support',
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> gridPage = [
      MarkVacationScreen(),
      const ShiftlocCustomer(),
      const ShiftlocCustomer(),
      // ComplaintRegistrationScreen(customerData: ,),
      // DoNotDisturbScreen(),
      // ServiceRequestForCustomer(),
      // ServiceRequestForCustomer(),
      const ShiftlocCustomer(),
      const ShiftlocCustomer(),
    ];

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final isWeb = width > 600;
    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteFFFF,
        appBar: AppBar(
          title: const Text_Widget(
              text: "Profile", fontSize: 18, fontweight: FontWeight.w500),
          centerTitle: true,
          backgroundColor: const Color(0xFFF9F9F9),
          elevation: 0,
          automaticallyImplyLeading: false,
          scrolledUnderElevation: 0,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Consumer<CustomerProvider>(builder: (context2, val, child) {
              final List<String> selectedDays = val.customer.serviceDay
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
              bool isTodayServiceDay = false;
              String currentDateStr = "";
              if (val.customer.serviceDay.isNotEmpty) {
                String currentDay = DateFormat('EEEE').format(DateTime.now());
                if (val.customer.serviceDay
                    .toLowerCase()
                    .contains(currentDay.toLowerCase())) {
                  isTodayServiceDay = true;
                  currentDateStr =
                      DateFormat('MMM dd, yyyy').format(DateTime.now());
                }
              }
              return Column(
                children: [
                  if (customerId.isNotEmpty)
                    Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.only(top: 70),
                              child: Container(
                                width: width,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 15),
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      offset:
                                          const Offset(0, 6), // bottom shadow
                                      blurRadius: 6,
                                      spreadRadius: 0,
                                    ),
                                  ],
                                  gradient: const LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF95D3F7),
                                        Colors.white,
                                      ]),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                // color: whiteFFFF,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    val.isExpandedsub
                                        ? const SizedBox()
                                        : Align(
                                            alignment: Alignment.topRight,
                                            child: Consumer2<CustomerProvider,
                                                    LoginProvider>(
                                                builder: (context3, custPro,
                                                    logPro, _) {
                                              return InkWell(
                                                onTap: () async {
                                                  custPro.setSelectedRegion(
                                                      custPro.customer.regionId
                                                                  .isNotEmpty &&
                                                              custPro.customer
                                                                      .regionId !=
                                                                  '_'
                                                          ? custPro.customer
                                                              .regionId
                                                          : custPro
                                                              .customer.region);
                                                  logPro.fetchToEditCustomer(
                                                      custPro.customer);
                                                  callNext(
                                                      EditSubscribedCustomer(
                                                        isNewRegistered: custPro
                                                            .customer
                                                            .newRegistered,
                                                      ),
                                                      context);
                                                },
                                                child: Container(
                                                  width: width / 3.0,
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 6),
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              21),
                                                      border: Border.all(
                                                          color: Colors
                                                              .grey.shade300),
                                                      color: const Color(0xffF8FAFC)),
                                                  child:Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      const Icon(
                                                        Icons.edit_outlined,
                                                        color:
                                                            Color(0xff334155),
                                                        size: 16,
                                                      ),
                                                      sizedBoxWT5,
                                                      const Text_Widget(
                                                        text: "Edit Profile",
                                                        fontSize: 14,
                                                        fontweight:
                                                            FontWeight.w500,
                                                        color:
                                                            Color(0xff334155),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            }),
                                          ),
                                    const SizedBox(height: 35),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: val.customer.name,
                                          fontSize: 16,
                                          fontweight: FontWeight.w600,
                                          color: black1111,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: val.customer.countryCode.isNotEmpty && val.customer.countryCode != '_' ? "${val.customer.countryCode} ${val.customer.phone}" : val.customer.phone,
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT5,
                                        Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 20, vertical: 5),
                                            decoration: BoxDecoration(
                                              color: const Color(0xffEBF9FF),
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              border: Border.all(
                                                  color: Colors.grey.shade500),
                                            ),
                                            child: Text_Widget(
                                              text: (val.customer
                                                              .customerCode ??
                                                          '')
                                                      .trim()
                                                      .replaceAll('_', '')
                                                      .isNotEmpty
                                                  ? val.customer.customerCode
                                                  : val.customer.customerId,
                                              fontSize: 12,
                                              fontweight: FontWeight.w400,
                                              color: black1111,
                                            )),
                                        sizedBoxHT10,
                                      ],
                                    ),
                                    // const SizedBox(
                                    //   height: 20,
                                    // ),
                                    // Column(
                                    //   crossAxisAlignment:
                                    //       CrossAxisAlignment.start,
                                    //   children: [
                                    //     Text_Widget(
                                    //       text: val.customer.name,
                                    //       fontSize: 20,
                                    //       fontweight: FontWeight.w600,
                                    //       color: black1111,
                                    //     ),
                                    //     sizedBoxHT5,
                                    //     Text_Widget(
                                    //       text: val.customer.phone,
                                    //       fontSize: 12,
                                    //       fontweight: FontWeight.w400,
                                    //       color: black1111,
                                    //     ),
                                    //     sizedBoxHT3,
                                    //     Row(
                                    //       crossAxisAlignment:
                                    //           CrossAxisAlignment.start,
                                    //       children: [
                                    //         const Text_Widget(
                                    //           text: "Customer Code : ",
                                    //           fontSize: 12,
                                    //           fontweight: FontWeight.w400,
                                    //           color: grey5454,
                                    //         ),
                                    //         sizedBoxHT5,
                                    //         // Text_Widget(
                                    //         //   text: val.customer.customerCode,
                                    //         //   fontSize: 12,
                                    //         //   fontweight: FontWeight.w400,
                                    //         //   color: black1111,
                                    //         // ),
                                    //         sizedBoxHT10,
                                    //       ],
                                    //     ),
                                    //     sizedBoxHT3,
                                    //     RichText(
                                    //       text: TextSpan(
                                    //         children: [
                                    //           TextSpan(
                                    //             text: "Customer ID : ",
                                    //             style: GoogleFonts.poppins(
                                    //               fontSize: 12,
                                    //               color: black1111,
                                    //               fontWeight: FontWeight.w400,
                                    //             ),
                                    //           ),
                                    //           TextSpan(
                                    //             text: val.customer.customerId,
                                    //             style: GoogleFonts.poppins(
                                    //               fontSize: 12,
                                    //               color: black1111,
                                    //               fontWeight: FontWeight.w600,
                                    //             ),
                                    //           ),
                                    //         ],
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),
                                    // SizedBox(
                                    //   height: val.isExpandedsub ? 20 : 0,
                                    // ),
                                    // Align(
                                    //   // alignment: AlignmentGeometry.center,
                                    //   child: InkWell(
                                    //     onTap: () {
                                    //       val.toggleSub();
                                    //     },
                                    //     child: val.isExpandedsub
                                    //         ? Container(
                                    //             width: width / 3.5,
                                    //             padding:
                                    //                 const EdgeInsets.symmetric(
                                    //                     horizontal: 15,
                                    //                     vertical: 10),
                                    //             decoration: BoxDecoration(
                                    //                 borderRadius:
                                    //                     BorderRadius.circular(
                                    //                         21),
                                    //                 border: Border.all(
                                    //                     color: blue2C3F)),
                                    //             child: const Row(
                                    //               mainAxisAlignment:
                                    //                   MainAxisAlignment.center,
                                    //               children: [
                                    //                 Text_Widget(
                                    //                   text: "Show More",
                                    //                   fontSize: 12,
                                    //                   fontweight:
                                    //                       FontWeight.w600,
                                    //                   color: blue2C3F,
                                    //                 ),
                                    //               ],
                                    //             ),
                                    //           )
                                    //         : const SizedBox(),
                                    //   ),
                                    // ),
                                    // val.isExpandedsub == true
                                    //     ? const SizedBox()
                                    //     : Column(
                                    //         crossAxisAlignment:
                                    //             CrossAxisAlignment.start,
                                    //         children: [
                                    //           sizedBoxHT10,
                                    //           Row(
                                    //             mainAxisAlignment:
                                    //                 MainAxisAlignment.start,
                                    //             children: [
                                    //               // SizedBox(
                                    //               //   width: width / 2,
                                    //               //   child: const Text_Widget(
                                    //               //     text: "Building Name",
                                    //               //     fontSize: 12,
                                    //               //     fontweight:
                                    //               //         FontWeight.w400,
                                    //               //     color: grey5454,
                                    //               //   ),
                                    //               // ),
                                    //               // SizedBox(
                                    //               //   width: width / 3,
                                    //               //   child: const Text_Widget(
                                    //               //     text: "Building Number",
                                    //               //     fontSize: 12,
                                    //               //     fontweight:
                                    //               //         FontWeight.w400,
                                    //               //     color: grey5454,
                                    //               //   ),
                                    //               // ),
                                    //             ],
                                    //           ),
                                    //           // sizedBoxHT5,
                                    //           // Row(
                                    //           //   mainAxisAlignment:
                                    //           //       MainAxisAlignment.start,
                                    //           //   children: [
                                    //           //     SizedBox(
                                    //           //       width: width / 2,
                                    //           //       child: Text_Widget(
                                    //           //         text: val.customer
                                    //           //             .buildingName,
                                    //           //         fontSize: 14,
                                    //           //         fontweight:
                                    //           //             FontWeight.w400,
                                    //           //         color: black1111,
                                    //           //       ),
                                    //           //     ),
                                    //           //     SizedBox(
                                    //           //       width: width / 3,
                                    //           //       child: Text_Widget(
                                    //           //         text: val.customer
                                    //           //             .buildingNumber,
                                    //           //         fontSize: 14,
                                    //           //         fontweight:
                                    //           //             FontWeight.w400,
                                    //           //         color: black1111,
                                    //           //       ),
                                    //           //     ),
                                    //           //   ],
                                    //           // ),
                                    //           // sizedBoxHT10,
                                    //           // Row(
                                    //           //   mainAxisAlignment:
                                    //           //       MainAxisAlignment
                                    //           //           .spaceBetween,
                                    //           //   children: [
                                    //           //     SizedBox(
                                    //           //       width: width / 2.5,
                                    //           //       child: Column(
                                    //           //         crossAxisAlignment:
                                    //           //             CrossAxisAlignment
                                    //           //                 .start,
                                    //           //         children: [
                                    //           //           const Text_Widget(
                                    //           //             text: "Floor",
                                    //           //             fontSize: 12,
                                    //           //             fontweight:
                                    //           //                 FontWeight.w400,
                                    //           //             color: grey5454,
                                    //           //           ),
                                    //           //           sizedBoxHT5,
                                    //           //           Text_Widget(
                                    //           //             text: val
                                    //           //                 .customer.floor,
                                    //           //             fontSize: 14,
                                    //           //             fontweight:
                                    //           //                 FontWeight.w400,
                                    //           //             color: black1111,
                                    //           //           ),
                                    //           //         ],
                                    //           //       ),
                                    //           //     ),
                                    //           //     SizedBox(
                                    //           //       width: width / 2.5,
                                    //           //       child: Column(
                                    //           //         crossAxisAlignment:
                                    //           //             CrossAxisAlignment
                                    //           //                 .start,
                                    //           //         children: [
                                    //           //           const Text_Widget(
                                    //           //             text: "Room Number",
                                    //           //             fontSize: 12,
                                    //           //             fontweight:
                                    //           //                 FontWeight.w400,
                                    //           //             color: grey5454,
                                    //           //           ),
                                    //           //           sizedBoxHT5,
                                    //           //           Text_Widget(
                                    //           //             text: val.customer
                                    //           //                 .roomNumber,
                                    //           //             fontSize: 14,
                                    //           //             fontweight:
                                    //           //                 FontWeight.w400,
                                    //           //             color: black1111,
                                    //           //           ),
                                    //           //         ],
                                    //           //       ),
                                    //           //     ),
                                    //           //   ],
                                    //           // ),
                                    //           // sizedBoxHT10,
                                    //           // const Text_Widget(
                                    //           //   text: "Location",
                                    //           //   fontSize: 12,
                                    //           //   fontweight: FontWeight.w400,
                                    //           //   color: grey5454,
                                    //           // ),
                                    //           // sizedBoxHT5,
                                    //           // Text_Widget(
                                    //           //   text: val.customer.location,
                                    //           //   fontSize: 14,
                                    //           //   fontweight: FontWeight.w400,
                                    //           //   color: black1111,
                                    //           // ),
                                    //           // sizedBoxHT10,
                                    //           // const Text_Widget(
                                    //           //   text: "Building Location",
                                    //           //   fontSize: 12,
                                    //           //   fontweight: FontWeight.w400,
                                    //           //   color: grey5454,
                                    //           // ),
                                    //           // sizedBoxHT5,
                                    //           // Text_Widget(
                                    //           //   text: val
                                    //           //       .customer.buildingLocation,
                                    //           //   fontSize: 14,
                                    //           //   fontweight: FontWeight.w400,
                                    //           //   color: black1111,
                                    //           // ),
                                    //           // sizedBoxHT10,
                                    //           // const Text_Widget(
                                    //           //   text: "WhatsApp Number",
                                    //           //   fontSize: 12,
                                    //           //   fontweight: FontWeight.w400,
                                    //           //   color: grey5454,
                                    //           // ),
                                    //           // sizedBoxHT5,
                                    //           // Text_Widget(
                                    //           //   text:
                                    //           //       "${val.customer.countryCode} ${val.customer.whatsApp}",
                                    //           //   fontSize: 14,
                                    //           //   fontweight: FontWeight.w400,
                                    //           //   color: black1111,
                                    //           // ),
                                    //           sizedBoxHT10,
                                    //           Column(
                                    //             crossAxisAlignment:
                                    //                 CrossAxisAlignment.start,
                                    //             children: [
                                    //               const Text_Widget(
                                    //                 text: "Secondary Number",
                                    //                 fontSize: 12,
                                    //                 fontweight: FontWeight.w400,
                                    //                 color: grey5454,
                                    //               ),
                                    //               sizedBoxHT5,
                                    //               SizedBox(
                                    //                 width: 300,
                                    //                 child: Text_Widget(
                                    //                   text: val
                                    //                       .customer.phoneNumbers
                                    //                       .join(', '),
                                    //                   fontSize: 12,
                                    //                   fontweight:
                                    //                       FontWeight.w400,
                                    //                   color: black1111,
                                    //                 ),
                                    //               ),
                                    //               sizedBoxHT10,
                                    //             ],
                                    //           ),
                                    //           Row(
                                    //             mainAxisAlignment:
                                    //                 MainAxisAlignment
                                    //                     .spaceBetween,
                                    //             children: [
                                    //               SizedBox(
                                    //                 width: width / 4,
                                    //                 child: Column(
                                    //                   crossAxisAlignment:
                                    //                       CrossAxisAlignment
                                    //                           .start,
                                    //                   children: [
                                    //                     const Text_Widget(
                                    //                       text: "Bottle Price",
                                    //                       fontSize: 12,
                                    //                       fontweight:
                                    //                           FontWeight.w400,
                                    //                       color: grey5454,
                                    //                     ),
                                    //                     sizedBoxHT5,
                                    //                     Text_Widget(
                                    //                       text: val
                                    //                           .customer.price,
                                    //                       fontSize: 14,
                                    //                       fontweight:
                                    //                           FontWeight.w400,
                                    //                       color: black1111,
                                    //                     ),
                                    //                   ],
                                    //                 ),
                                    //               ),
                                    //               SizedBox(
                                    //                 width: width / 2.8,
                                    //                 child: Column(
                                    //                   crossAxisAlignment:
                                    //                       CrossAxisAlignment
                                    //                           .start,
                                    //                   children: [
                                    //                     const Text_Widget(
                                    //                       text: "Region",
                                    //                       fontSize: 12,
                                    //                       fontweight:
                                    //                           FontWeight.w400,
                                    //                       color: grey5454,
                                    //                     ),
                                    //                     sizedBoxHT5,
                                    //                     Text_Widget(
                                    //                       text: val
                                    //                           .customer.region,
                                    //                       fontSize: 14,
                                    //                       fontweight:
                                    //                           FontWeight.w400,
                                    //                       color: black1111,
                                    //                     ),
                                    //                   ],
                                    //                 ),
                                    //               ),
                                    //               SizedBox(
                                    //                 width: width / 5,
                                    //                 child: Column(
                                    //                   crossAxisAlignment:
                                    //                       CrossAxisAlignment
                                    //                           .start,
                                    //                   children: [
                                    //                     const Text_Widget(
                                    //                       text: "Route",
                                    //                       fontSize: 12,
                                    //                       fontweight:
                                    //                           FontWeight.w400,
                                    //                       color: grey5454,
                                    //                     ),
                                    //                     sizedBoxHT5,
                                    //                     Text_Widget(
                                    //                       text: val
                                    //                           .customer.route,
                                    //                       fontSize: 14,
                                    //                       fontweight:
                                    //                           FontWeight.w400,
                                    //                       color: black1111,
                                    //                     ),
                                    //                   ],
                                    //                 ),
                                    //               ),
                                    //             ],
                                    //           ),
                                    //           sizedBoxHT10,
                                    //           Row(
                                    //             mainAxisAlignment:
                                    //                 MainAxisAlignment
                                    //                     .spaceBetween,
                                    //             children: [
                                    //               SizedBox(
                                    //                 width: width / 2.4,
                                    //                 child: Column(
                                    //                   crossAxisAlignment:
                                    //                       CrossAxisAlignment
                                    //                           .start,
                                    //                   children: [
                                    //                     const Text_Widget(
                                    //                       text: "Street Name ",
                                    //                       fontSize: 12,
                                    //                       fontweight:
                                    //                           FontWeight.w400,
                                    //                       color: grey5454,
                                    //                     ),
                                    //                     sizedBoxHT5,
                                    //                     Text_Widget(
                                    //                       text: val.customer
                                    //                           .streetName,
                                    //                       fontSize: 14,
                                    //                       fontweight:
                                    //                           FontWeight.w400,
                                    //                       color: black1111,
                                    //                     ),
                                    //                   ],
                                    //                 ),
                                    //               ),
                                    //               SizedBox(
                                    //                 width: width / 2.4,
                                    //                 child: Column(
                                    //                   crossAxisAlignment:
                                    //                       CrossAxisAlignment
                                    //                           .start,
                                    //                   children: [
                                    //                     const Text_Widget(
                                    //                       text: "Main Road",
                                    //                       fontSize: 12,
                                    //                       fontweight:
                                    //                           FontWeight.w400,
                                    //                       color: grey5454,
                                    //                     ),
                                    //                     sizedBoxHT5,
                                    //                     Text_Widget(
                                    //                       text: val.customer
                                    //                           .mainRoad,
                                    //                       fontSize: 14,
                                    //                       fontweight:
                                    //                           FontWeight.w400,
                                    //                       color: black1111,
                                    //                     ),
                                    //                   ],
                                    //                 ),
                                    //               )
                                    //             ],
                                    //           ),
                                    //           sizedBoxHT15,
                                    //           const Text_Widget(
                                    //             text: "Land Mark",
                                    //             fontSize: 12,
                                    //             fontweight: FontWeight.w400,
                                    //             color: grey5454,
                                    //           ),
                                    //           sizedBoxHT5,
                                    //           Text_Widget(
                                    //             text: val.customer.landmark,
                                    //             fontSize: 14,
                                    //             fontweight: FontWeight.w400,
                                    //             color: black1111,
                                    //           ),
                                    //           sizedBoxHT20,
                                    //           Center(
                                    //             child: InkWell(
                                    //               onTap: () {
                                    //                 val.toggleSub();
                                    //               },
                                    //               child: Container(
                                    //                 width: width / 3.5,
                                    //                 padding: const EdgeInsets
                                    //                     .symmetric(
                                    //                     horizontal: 15,
                                    //                     vertical: 10),
                                    //                 decoration: BoxDecoration(
                                    //                     borderRadius:
                                    //                         BorderRadius
                                    //                             .circular(21),
                                    //                     border: Border.all(
                                    //                         color: blue2C3F)),
                                    //                 child: const Row(
                                    //                   mainAxisAlignment:
                                    //                       MainAxisAlignment
                                    //                           .center,
                                    //                   children: [
                                    //                     Text_Widget(
                                    //                       text: "Show Less",
                                    //                       fontSize: 12,
                                    //                       fontweight:
                                    //                           FontWeight.w600,
                                    //                       color: blue2C3F,
                                    //                     ),
                                    //                   ],
                                    //                 ),
                                    //               ),
                                    //             ),
                                    //           )
                                    //         ],
                                    //       ),
                                    sizedBoxHT20,
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x1A000000),
                                            blurRadius: 15,
                                            spreadRadius: 2,
                                            offset: Offset(0, 0),
                                          ),
                                        ],
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Container(
                                                height: 48,
                                                width: 48,
                                                decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xFFEFF6FF),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: const Icon(
                                                  Icons.calendar_today_outlined,
                                                  color: Color(0xFF2962FF),
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                'Service Days',
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          Wrap(
                                            spacing: 12,
                                            runSpacing: 12,
                                            children: selectedDays.map((day) {
                                              return Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 14,
                                                  vertical: 8,
                                                ),
                                                decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xFF2563EB),
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: const Color(
                                                              0xFF2962FF)
                                                          .withOpacity(.25),
                                                      blurRadius: 8,
                                                      offset:
                                                          const Offset(0, 4),
                                                    ),
                                                  ],
                                                ),
                                                child: Text(
                                                  day.length >= 3
                                                      ? day.substring(0, 3)
                                                      : day,
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxHT15,
                                    ProfileCard(
                                      title: 'Contact Information',
                                      icon: Icons.phone_outlined,
                                      fields: [
                                        ProfileField(
                                          title: 'Phone Number',
                                          value: val.customer.countryCode.isNotEmpty && val.customer.countryCode != '_' ? "${val.customer.countryCode} ${val.customer.phone}" : val.customer.phone,
                                        ),
                                        ProfileField(
                                          title: 'WhatsApp Number',
                                          value:
                                              '${val.customer.countryCode} ${val.customer.whatsApp}',
                                        ),
                                        if (val.customer.phoneNumbers.isEmpty)
                                           ProfileField(
                                             title: _getNumberTitle(0),
                                             value: val.customer.countryCode.isNotEmpty && val.customer.countryCode != '_' ? "${val.customer.countryCode} ${val.customer.phone}" : val.customer.phone,
                                           )
                                         else
                                           ...List.generate(
                                             val.customer.phoneNumbers.length,
                                             (index) {
                                               final phoneVal = val.customer.phoneNumbers[index]?.toString().trim() ?? '';
                                               final displayVal = (index == 0 && (phoneVal.isEmpty || phoneVal == '_'))
                                                   ? (val.customer.countryCode.isNotEmpty && val.customer.countryCode != '_' ? "${val.customer.countryCode} ${val.customer.phone}" : val.customer.phone)
                                                   : phoneVal;
                                               return ProfileField(
                                                 title: _getNumberTitle(index),
                                                 value: displayVal,
                                               );
                                             },
                                           ),
                                        ProfileField(
                                          title: 'Email',
                                          value: val.customer.email,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT15,
                                    ProfileCard(
                                      title: 'Address Information',
                                      icon: Icons.location_on_outlined,
                                      fields: [
                                        ProfileField(
                                            title: 'Emirates',
                                            value: val.customer.region),
                                        ProfileField(
                                            title: 'Route',
                                            value: val.customer.route),
                                        ProfileField(
                                            title: 'Location',
                                            value: val.customer.location),
                                        ProfileField(
                                          title: 'Building Location',
                                          value: val.customer.buildingLocation,
                                        ),
                                        ProfileField(
                                          title: 'Building Name',
                                          value: val.customer.buildingName,
                                        ),
                                        ProfileField(
                                          title: 'Building Number',
                                          value: val.customer.buildingNumber,
                                        ),
                                        ProfileField(
                                            title: 'Floor',
                                            value: val.customer.floor),
                                        ProfileField(
                                          title: 'Room',
                                          value: val.customer.roomNumber,
                                        ),
                                        ProfileField(
                                          title: 'Street Name',
                                          value: val.customer.streetName,
                                        ),
                                        ProfileField(
                                          title: 'Landmark',
                                          value: val.customer.landmark,
                                        ),
                                        ProfileField(
                                          title: 'Main Road',
                                          value: val.customer.mainRoad,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                                top: 0,
                                left: 33,
                                // bottom: ,
                                child:
                                    // Container(
                                    //   height: 142,
                                    //   width: 142,
                                    //   decoration: BoxDecoration(
                                    //     shape: BoxShape.circle,
                                    //     color: whiteFFFF,
                                    //   ),
                                    //   child: Row(
                                    //     mainAxisAlignment: MainAxisAlignment.center,
                                    //     children: [
                                    //       Container(
                                    //         height: 135,
                                    //         width: 135,
                                    //         decoration: BoxDecoration(
                                    //             shape: BoxShape.circle,
                                    //             image: DecorationImage(
                                    //                 image: AssetImage(
                                    //                     "assets/images/profimggg.png"),
                                    //                 fit: BoxFit.contain)),
                                    //       ),
                                    //     ],
                                    //   ),
                                    // )
                                    Consumer<CustomerProvider>(
                                        builder: (context1, custPro, _) {
                                  return InkWell(
                                    onTap: () {
                                      showImageOptions(context,
                                          custPro.customer.customerId, custPro);
                                    },
                                    child: Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              custPro.customer.customerImage
                                                      .isEmpty
                                                  ? Container(
                                                      height: 142,
                                                      width: 142,
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: whiteFFFF,
                                                      ),
                                                      child: Center(
                                                        child: Container(
                                                          height: 135,
                                                          width: 135,
                                                          decoration:
                                                              const BoxDecoration(
                                                                  color: Colors
                                                                      .white,
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  boxShadow: [
                                                                BoxShadow(
                                                                  color:
                                                                      greyEAED,
                                                                  offset:
                                                                      Offset(
                                                                          0, 0),
                                                                  blurRadius:
                                                                      10,
                                                                  spreadRadius:
                                                                      0.2,
                                                                ),
                                                              ]),
                                                          child: Icon(
                                                            Icons.person,
                                                            size: 92,
                                                            color: Colors
                                                                .grey.shade300,
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                  : Container(
                                                      height: 142,
                                                      width: 142,
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: whiteFFFF,
                                                      ),
                                                      child: Center(
                                                        child: Container(
                                                          height: 135,
                                                          width: 135,
                                                          decoration:
                                                              BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                            image:
                                                                DecorationImage(
                                                              image: NetworkImage(custPro
                                                                      .customer
                                                                      .customerImage)
                                                                  as ImageProvider,
                                                              fit: BoxFit.cover,
                                                                  onError: (exception, stackTrace) {},
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                              if (custPro.isUploading)
                                                Container(
                                                  height: 142,
                                                  width: 142,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Colors.black
                                                        .withOpacity(0.3),
                                                  ),
                                                  child: const Center(
                                                    child:
                                                        CircularProgressIndicator(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          Positioned(
                                            bottom: 10,
                                            right: 5,
                                            child: Container(
                                              height: 36,
                                              width: 36,
                                              decoration: BoxDecoration(
                                                color: Colors.grey.shade200,
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: Colors.white,
                                                  width: 2,
                                                ),
                                              ),
                                              child: const Icon(
                                                size: 20,
                                                Icons.edit_outlined,
                                                color: Colors.black,
                                              ),
                                            ),
                                          )
                                        ]),
                                  );
                                })),
                            Positioned(
                              top: 24,
                              right: 0,
                              child: Consumer<CustomerProvider>(
                                builder: (context3, custPro, _) {
                                  return InkWell(
                                    onTap: () async {
                                      showDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        builder: (ctx) => const Center(
                                          child: CircularProgressIndicator(
                                              color: blue2C3F),
                                        ),
                                      );

                                      final accounts = await custPro
                                          .fetchAccountsForSwitching();

                                      if (context.mounted) {
                                        Navigator.pop(context);
                                      }

                                      if (accounts.length <= 1) {
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                              backgroundColor:
                                                  Colors.orange,
                                              content: Text(
                                                  "No other accounts found for this mobile number."),
                                              duration: Duration(
                                                  milliseconds: 2500),
                                            ),
                                          );
                                        }
                                      } else {
                                        if (context.mounted) {
                                          callNext(
                                            SwitchAccountScreen(
                                              accounts: accounts,
                                              currentCustomerId: custPro
                                                  .customer.customerId,
                                            ),
                                            context,
                                          );
                                        }
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 7),
                                      decoration: BoxDecoration(
                      color: blue95D3.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: blue95D3),
                    ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            Icons.switch_account_outlined,
                 
                                            size: 16,
                                          ),
                                          sizedBoxWT5,
                                          const Text_Widget(
                                            text: "Switch Account",
                                            fontSize: 12,
                                            fontweight: FontWeight.w500,
                                 
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),

                        // sizedBoxHT15,
                        // Container(
                        //   width: width,
                        //   padding:
                        //   EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                        //   decoration: BoxDecoration(
                        //     color: blueDBF3FF, // Background color of the container
                        //     borderRadius: BorderRadius.circular(20),
                        //   ),
                        //   child: Column(
                        //     mainAxisSize: MainAxisSize.min,
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Text_Widget(
                        //         text:
                        //         "There are three methods to validate a coupon",
                        //         fontSize: 13,
                        //         fontweight: FontWeight.w500,
                        //         color: black1111,
                        //       ),
                        //       sizedBoxHT15,
                        //       Container(
                        //         padding: EdgeInsets.symmetric(
                        //             horizontal: 15, vertical: 8),
                        //         decoration: BoxDecoration(
                        //           color: whiteFFFF,
                        //           borderRadius: BorderRadius.circular(17),
                        //         ),
                        //         child: Row(
                        //           children: [
                        //             Expanded(
                        //               child: RichText(
                        //                 text: TextSpan(
                        //                   children: [
                        //                     TextSpan(
                        //                       text: "Auto Validation: ",
                        //                       style: GoogleFonts.poppins(
                        //                         fontSize: 12,
                        //                         color: black1111,
                        //                         fontWeight: FontWeight.w600,
                        //                       ),
                        //                     ),
                        //                     TextSpan(
                        //                       text: "The coupon is "
                        //                           "automatically validated through either OTP "
                        //                           "verification or notification confirmation"
                        //                           ", allowing the salesman to validate without "
                        //                           "additional input.",
                        //                       style: GoogleFonts.poppins(
                        //                         fontSize: 12,
                        //                         color: black1111,
                        //                         fontWeight: FontWeight.w400,
                        //                       ),
                        //                     ),
                        //                   ],
                        //                 ),
                        //               ),
                        //             ),
                        //             Transform.scale(
                        //               scale: 0.8,
                        //               child: Switch(
                        //                 value: val.isautoval,
                        //                 onChanged: (value) {
                        //                   val.toggleautoval(value);
                        //                 },
                        //                 activeColor: whiteFFFF,
                        //                 activeTrackColor: blue3F9D,
                        //                 inactiveTrackColor: Colors.grey,
                        //                 inactiveThumbColor: whiteFFFF,
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //       sizedBoxHT15,
                        //       InkWell(
                        //         onTap: () {
                        //           val.togglemethod();
                        //         },
                        //         child: val.isExpandedmethod
                        //             ? SizedBox()
                        //             : Center(
                        //           child: Container(
                        //             width: width / 3.5,
                        //             padding:
                        //             EdgeInsets.symmetric(vertical: 10),
                        //             decoration: BoxDecoration(
                        //                 borderRadius:
                        //                 BorderRadius.circular(21),
                        //                 border: Border.all(color: blue2C3F)),
                        //             child: Row(
                        //               mainAxisAlignment:
                        //               MainAxisAlignment.center,
                        //               children: const [
                        //                 Text_Widget(
                        //                   text: "Show More",
                        //                   fontSize: 12,
                        //                   fontweight: FontWeight.w600,
                        //                   color: blue2C3F,
                        //                 ),
                        //               ],
                        //             ),
                        //           ),
                        //         ),
                        //       ),
                        //       val.isExpandedmethod == true
                        //           ? Column(
                        //         children: [
                        //           Container(
                        //             padding: EdgeInsets.symmetric(
                        //                 horizontal: 15, vertical: 8),
                        //             decoration: BoxDecoration(
                        //               color: whiteFFFF,
                        //               borderRadius: BorderRadius.circular(17),
                        //             ),
                        //             child: Row(
                        //               children: [
                        //                 Expanded(
                        //                   child: RichText(
                        //                     text: TextSpan(
                        //                       children: [
                        //                         TextSpan(
                        //                           text:
                        //                           "Notification Validation: ",
                        //                           style: GoogleFonts.poppins(
                        //                             fontSize: 12,
                        //                             color: black1111,
                        //                             fontWeight:
                        //                             FontWeight.w600,
                        //                           ),
                        //                         ),
                        //                         TextSpan(
                        //                           text:
                        //                           "A notification and confirmation message will appear. Verify it to complete the process.",
                        //                           style: GoogleFonts.poppins(
                        //                             fontSize: 12,
                        //                             color: black1111,
                        //                             fontWeight:
                        //                             FontWeight.w400,
                        //                           ),
                        //                         ),
                        //                       ],
                        //                     ),
                        //                   ),
                        //                 ),
                        //                 Transform.scale(
                        //                   scale: 0.8,
                        //                   child: Switch(
                        //                     value: val.isnotif,
                        //                     onChanged: (value) {
                        //                       val.togglenot(value);
                        //                     },
                        //                     activeColor: whiteFFFF,
                        //                     activeTrackColor: blue3F9D,
                        //                     inactiveTrackColor: Colors.grey,
                        //                     inactiveThumbColor: whiteFFFF,
                        //                   ),
                        //                 ),
                        //               ],
                        //             ),
                        //           ),
                        //           sizedBoxHT15,
                        //           Container(
                        //             padding: EdgeInsets.symmetric(
                        //                 horizontal: 15, vertical: 8),
                        //             decoration: BoxDecoration(
                        //               color: whiteFFFF,
                        //               borderRadius: BorderRadius.circular(17),
                        //             ),
                        //             child: Row(
                        //               children: [
                        //                 Expanded(
                        //                   child: RichText(
                        //                     text: TextSpan(
                        //                       children: [
                        //                         TextSpan(
                        //                           text: "OTP Verification: ",
                        //                           style: GoogleFonts.poppins(
                        //                             fontSize: 12,
                        //                             color: black1111,
                        //                             fontWeight:
                        //                             FontWeight.w600,
                        //                           ),
                        //                         ),
                        //                         TextSpan(
                        //                           text:
                        //                           "Share the received OTP with the salesman for validation.",
                        //                           style: GoogleFonts.poppins(
                        //                             fontSize: 12,
                        //                             color: black1111,
                        //                             fontWeight:
                        //                             FontWeight.w400,
                        //                           ),
                        //                         ),
                        //                       ],
                        //                     ),
                        //                   ),
                        //                 ),
                        //                 Transform.scale(
                        //                   scale: 0.8,
                        //                   child: Switch(
                        //                     value: val.isotp,
                        //                     onChanged: (value) {
                        //                       val.toggleotp(value);
                        //                     },
                        //                     activeColor: whiteFFFF,
                        //                     activeTrackColor: blue3F9D,
                        //                     inactiveTrackColor: Colors.grey,
                        //                     inactiveThumbColor: whiteFFFF,
                        //                   ),
                        //                 ),
                        //               ],
                        //             ),
                        //           ),
                        //           sizedBoxHT15,
                        //           InkWell(
                        //             onTap: () {
                        //               val.togglemethod();
                        //             },
                        //             child: val.isExpandedmethod
                        //                 ? Container(
                        //               width: width / 3.5,
                        //               padding: EdgeInsets.symmetric(
                        //                   vertical: 10),
                        //               decoration: BoxDecoration(
                        //                   borderRadius:
                        //                   BorderRadius.circular(21),
                        //                   border: Border.all(
                        //                       color: blue2C3F)),
                        //               child: Row(
                        //                 mainAxisAlignment:
                        //                 MainAxisAlignment.center,
                        //                 children: const [
                        //                   Text_Widget(
                        //                     text: "Show Less",
                        //                     fontSize: 12,
                        //                     fontweight: FontWeight.w600,
                        //                     color: blue2C3F,
                        //                   ),
                        //                 ],
                        //               ),
                        //             )
                        //                 : SizedBox(),
                        //           ),
                        //         ],
                        //       )
                        //           : SizedBox()
                        //     ],
                        //   ),
                        // ),
                        // sizedBoxHT15,
                        // InkWell(
                        //   onTap: () {
                        //     callNext(ReferandearnCustomer(), context);
                        //   },
                        //   child: Container(
                        //     width: width,
                        //     padding:
                        //     EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                        //     decoration: BoxDecoration(
                        //         color: blueDBF3FF,
                        //         borderRadius: BorderRadius.circular(20)),
                        //     child: Row(
                        //       children: [
                        //         Image.asset(
                        //           "assets/icons/share-02.png",
                        //           scale: 4,
                        //         ),
                        //         sizedBoxWT10,
                        //         Column(
                        //           crossAxisAlignment: CrossAxisAlignment.start,
                        //           children: const [
                        //             Text_Widget(
                        //               text: "Refer & Earn",
                        //               fontSize: 14,
                        //               fontweight: FontWeight.w500,
                        //               color: black1111,
                        //             ),
                        //             Text_Widget(
                        //               text: "Earn Five Gallon Free",
                        //               fontSize: 11,
                        //               fontweight: FontWeight.w300,
                        //               color: black1111,
                        //             ),
                        //           ],
                        //         ),
                        //         Spacer(),
                        //         Container(
                        //           padding: EdgeInsets.symmetric(
                        //               horizontal: 12, vertical: 8),
                        //           decoration: BoxDecoration(
                        //               color: blue2C3F,
                        //               borderRadius: BorderRadius.circular(39)),
                        //           child: Row(
                        //             children: [
                        //               Text_Widget(
                        //                 text: "Share",
                        //                 fontSize: 13,
                        //                 fontweight: FontWeight.w500,
                        //                 color: Colors.white,
                        //               ),
                        //               sizedBoxWT8,
                        //               Icon(
                        //                 Icons.share,
                        //                 color: Colors.white,
                        //                 size: 15,
                        //               ),
                        //             ],
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),

                        sizedBoxHT15,
                        Consumer3<
                            CustomerProvider,
                            ServiceAgreementProviderForSalesMan,
                            Servicerequestcontrollers>(
                          builder: (context1, custPro, servicePro,
                              serviceRequest, _) {
                            return GridView.builder(
                              itemCount: 7,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisExtent: 50,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                              ),
                              itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: custPro.loadingIndex != null
                                      ? null
                                      : () async {
                                          custPro.setLoadingIndex(index);

                                          try {
                                            SharedPreferences prefs =
                                                await SharedPreferences
                                                    .getInstance();
                                            String? custId =
                                                prefs.getString("customerId");

                                            custPro.clearCustomerMessage();
                                            custPro.clearSelectedImage();

                                            if (index == 0) {
                                              if (custPro
                                                      .customer.newRegistered ==
                                                  'TRUE') {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    backgroundColor: Colors.red,
                                                    content: Text(
                                                        "Action not allowed before initial sale."),
                                                  ),
                                                );
                                                return;
                                              }

                                              custPro.isVacationActive =
                                                  await custPro
                                                      .hasVacationActive();
                                              custPro
                                                  .fetchUpcomingCustomerVacation();

                                              if (custPro.isVacationActive) {
                                                callNext(
                                                    YouAreOnVacationScreen(
                                                        customerId: custId!),
                                                    context);
                                              } else {
                                                callNext(MarkVacationScreen(),
                                                    context);
                                              }
                                            } else if (index == 1) {
                                              custPro
                                                  .clearShiftingControllers();
                                              callNext(
                                                  const ShiftlocCustomer(), context);
                                            } else if (index == 2) {
                                              if (custPro
                                                      .customer.newRegistered ==
                                                  'TRUE') {
                                                final bool hasEnquiry =
                                                    await custPro
                                                        .hasCustomerEnquiries(
                                                            custId ??
                                                                custPro.customer
                                                                    .customerId);
                                                if (!hasEnquiry) {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    const SnackBar(
                                                      backgroundColor:
                                                          Colors.red,
                                                      content: Text(
                                                          "Action not allowed. Please make an enquiry before registering a complaint."),
                                                    ),
                                                  );
                                                  return;
                                                }
                                              }

                                              final data = await custPro
                                                  .getCustomerDetails(custId!);
                                              callNext(
                                                RegisterComplaintScreen(
                                                    customerData: data!),
                                                context,
                                              );
                                            } else if (index == 3) {
                                              await servicePro
                                                  .fetchDNDStatus(custId!);
                                              final data = await custPro
                                                  .getCustomerDetails(custId);
                                              callNext(
                                                DoNotDisturbScreen(
                                                    customerData: data!),
                                                context,
                                              );
                                            } else if (index == 4) {
                                              if (custPro
                                                      .customer.newRegistered ==
                                                  'TRUE') {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    backgroundColor: Colors.red,
                                                    content: Text(
                                                        "Action not allowed before initial sale."),
                                                  ),
                                                );
                                                return;
                                              }

                                              serviceRequest
                                                  .setSubmittingRequest(false);
                                              serviceRequest
                                                  .clearRequestControllers();

                                              final data = await custPro
                                                  .getCustomerDetails(custId!);
                                              callNext(
                                                ServiceRequestForCustomer(
                                                    customerData: data!),
                                                context,
                                              );
                                            } else if (index == 5) {
                                              if (custPro
                                                      .customer.newRegistered ==
                                                  'TRUE') {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    backgroundColor: Colors.red,
                                                    content: Text(
                                                        "Action not allowed before initial sale."),
                                                  ),
                                                );
                                                return;
                                              }

                                              custPro.clearReturnControllers();
                                              callNext(
                                                  ReturnProductPage(
                                                      customerId: custId!),
                                                  context);
                                            } else {
                                              // if (val.customer.serviceDay
                                              //     .toLowerCase()
                                              //     .contains(DateFormat('EEEE')
                                              //         .format(DateTime.now())
                                              //         .toLowerCase())) {
                                                val.clearCancellationState();
                                                final result = await val
                                                    .hasCancelledTodaysDelivery();
                                                final bool isDeliveryCancelled =
                                                    result.hasCancelled;
                                                final String
                                                    cancellationReason =
                                                    result.reason;

                                                callNext(
                                                    CancelDeliveryCustomerScreen(
                                                      customerData:
                                                          val.customer,
                                                      hasCancelled:
                                                          isDeliveryCancelled,
                                                      reason:
                                                          cancellationReason ??
                                                              "",
                                                    ),
                                                    context);
                                              // } else {
                                              //   ScaffoldMessenger.of(context)
                                              //       .showSnackBar(
                                              //     const SnackBar(
                                              //       backgroundColor: Colors.red,
                                              //       content: Text(
                                              //           "Today is not a scheduled service day."),
                                              //     ),
                                              //   );
                                              //   return;
                                              // }
                                            }
                                          } catch (e) {
                                            debugPrint("Error: $e");
                                          } finally {
                                            custPro.setLoadingIndex(null);
                                          }
                                        },
                                  child: custPro.loadingIndex == index
                                      ? Center(
                                          child: CircleAvatar(
                                            radius: 14,
                                            backgroundColor:
                                                Colors.grey.shade200,
                                            child: const SizedBox(
                                              height: 15,
                                              width: 15,
                                              child: CircularProgressIndicator(
                                                  strokeWidth: 2),
                                            ),
                                          ),
                                        )
                                      : Container(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width /
                                              2,
                                          padding:
                                              const EdgeInsets.only(left: 10),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            boxShadow: const [
                                              BoxShadow(
                                                color: Color(0x1A000000),
                                                offset: Offset(0, 0),
                                                blurRadius: 10,
                                                spreadRadius: 0.2,
                                              ),
                                            ],
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                gridimg[index],
                                                scale: 4,
                                              ),
                                              const SizedBox(width: 4),
                                              Text_Widget(
                                                text: gridtitle[index],
                                                fontSize: isWeb
                                                    ? 16
                                                    : MediaQuery.of(context)
                                                            .size
                                                            .width /
                                                        32,
                                                fontweight: FontWeight.w400,
                                                color: black1111,
                                              ),
                                            ],
                                          ),
                                        ),
                                );
                              },
                            );
                          },
                        ),
                        sizedBoxHT15,
                        SizedBox(
                          child: Consumer2<CustomerProvider,
                                  ServiceAgreementProviderForSalesMan>(
                              builder: (context, custPro, servicePro, _) {
                            return ListView.builder(
                                itemCount: head.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  return InkWell(
                                    onTap: custPro.loadingIndexList != null
                                        ? null
                                        : () async {
                                            custPro.setLoadingIndexList(index);
                                            try {
                                              SharedPreferences prefs =
                                                  await SharedPreferences
                                                      .getInstance();
                                              String? customerId =
                                                  prefs.getString('customerId');
                                              callFunctionsForList(
                                                  index,
                                                  custPro,
                                                  servicePro,
                                                  customerId!,
                                                  context);
                                              if (index == 1) {
                                                final customerDetailsModel =
                                                    await custPro
                                                        .getCustomerDetails(
                                                            customerId);
                                                if (customerDetailsModel !=
                                                    null) {
                                                  callNext(
                                                      bottleConsumption(
                                                          customerData:
                                                              customerDetailsModel),
                                                      context);
                                                }
                                              } else {
                                                callNext(
                                                    headPages[index], context);
                                              }
                                            } catch (e) {
                                              debugPrint(
                                                  "Navigation error: $e");
                                            } finally {
                                              custPro.setLoadingIndexList(null);
                                            }
                                          },
                                    child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 15),
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        width: width,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          color: whiteFFFF,
                                          boxShadow: const [
                                            BoxShadow(
                                              color: Color(
                                                  0x0F000000), // Equivalent to #0000000F (6% opacity black)
                                              blurRadius:
                                                  10.0, // Matches the 10px blur radius in CSS
                                              spreadRadius:
                                                  0.2, // Matches the 0.2px spread radius in CSS
                                              offset: Offset(0,
                                                  0), // Matches the x (0px) and y (0px) offsets
                                            ),
                                          ],
                                        ),
                                        child: Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                  text: head[index],
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w500,
                                                  color: black1111,
                                                ),
                                                sizedBoxHT5,
                                                Row(
                                                  children: [
                                                    Image.asset(
                                                      demoImage[index],
                                                      scale: 4,
                                                    ),
                                                    sizedBoxWT5,
                                                    Text_Widget(
                                                      text: headitem[index],
                                                      fontSize: 11,
                                                      fontweight:
                                                          FontWeight.w300,
                                                      color: black1111,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            const Spacer(),
                                            custPro.loadingIndexList == index
                                                ? const SizedBox(
                                                    height: 15,
                                                    width: 15,
                                                    child:
                                                        CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                    ),
                                                  )
                                                : const Icon(
                                                    Icons.keyboard_arrow_right)
                                          ],
                                        )),
                                  );
                                });
                          }),
                        ),
                      ],
                    ),
                  if (customerId.isEmpty)
                    Column(
                      children: [
                        Center(
                          child: CircleAvatar(
                            radius: 40,
                            backgroundColor: whiteF5F5,
                            child: Image.asset("assets/icons/person.png",
                                color: black1111),
                          ),
                        ),
                        const Text_Widget(
                          text: "Guest",
                          fontSize: 16,
                          fontweight: FontWeight.w600,
                          color: black1111,
                        ),
                        sizedBoxHT10,
                        FittedBox(
                          child: Container(
                            height: height / 11,
                            width: width,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: whiteF7F7),
                              boxShadow: const [
                                BoxShadow(
                                  color: whiteF3F3,
                                  offset: Offset(0, -1),
                                  blurRadius: 16.6,
                                ),
                              ],
                            ),
                            child: InkWell(
                              onTap: () {
                                callNext(const CustomerSupportSub(), context);
                              },
                              child: ListTile(
                                title: const Text_Widget(
                                    text: "Customer Support",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500),
                                subtitle: Row(
                                  children: [
                                    Image.asset(
                                        "assets/images/customer_support.png",
                                        scale: 4),
                                    const Text_Widget(
                                      text:
                                          "Tap to any kind of customer support",
                                      fontSize: 11,
                                      fontweight: FontWeight.w300,
                                      color: black1111,
                                    ),
                                  ],
                                ),
                                trailing: InkWell(
                                    onTap: () {
                                      callNext(
                                          const CustomerSupportSub(), context);
                                    },
                                    child: const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 18,
                                    )),
                              ),
                            ),
                          ),
                        ),
                        sizedBoxHT15,
                      ],
                    ),

                  // InkWell(
                  //   onTap: () {},
                  //   child: Container(
                  //       padding: const EdgeInsets.symmetric(
                  //           vertical: 10, horizontal: 15),
                  //       margin: const EdgeInsets.symmetric(vertical: 5),
                  //       width: width,
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(20),
                  //         color: whiteFFFF,
                  //       ),
                  //       child: Row(
                  //         children: [
                  //           Image.asset(
                  //             "assets/icons/privacy.png",
                  //             scale: 4,
                  //           ),
                  //           sizedBoxWT8,
                  //           Text_Widget(
                  //             text: "Privacy Policy",
                  //             fontSize: 12,
                  //             fontweight: FontWeight.w400,
                  //             color: black1111,
                  //           ),
                  //           Spacer(),
                  //           Icon(Icons.keyboard_arrow_right),
                  //         ],
                  //       )),
                  // ),
                  // InkWell(
                  //   onTap: () {},
                  //   child: Container(
                  //       padding: const EdgeInsets.symmetric(
                  //           vertical: 10, horizontal: 15),
                  //       margin: const EdgeInsets.symmetric(vertical: 5),
                  //       width: width,
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(20),
                  //         color: whiteFFFF,
                  //       ),
                  //       child: Row(
                  //         children: [
                  //           Image.asset(
                  //             "assets/icons/information-circle.png",
                  //             scale: 4,
                  //           ),
                  //           sizedBoxWT5,
                  //           Text_Widget(
                  //             text: "Term and Conditions",
                  //             fontSize: 12,
                  //             fontweight: FontWeight.w400,
                  //             color: black1111,
                  //           ),
                  //           Spacer(),
                  //           Icon(Icons.keyboard_arrow_right),
                  //         ],
                  //       )),
                  // ),
                  // InkWell(
                  //   onTap: () {},
                  //   child: Container(
                  //       padding: const EdgeInsets.symmetric(
                  //           vertical: 10, horizontal: 15),
                  //       margin: const EdgeInsets.symmetric(vertical: 5),
                  //       width: width,
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(20),
                  //         color: whiteFFFF,
                  //       ),
                  //       child: Row(
                  //         children: [
                  //           Image.asset(
                  //             "assets/icons/contactus.png",
                  //             scale: 4,
                  //           ),
                  //           sizedBoxWT5,
                  //           Text_Widget(
                  //             text: "Contact Us",
                  //             fontSize: 12,
                  //             fontweight: FontWeight.w400,
                  //             color: black1111,
                  //           ),
                  //           Spacer(),
                  //           Icon(Icons.keyboard_arrow_right),
                  //         ],
                  //       )),
                  // ),
                  // InkWell(
                  //   onTap: () {},
                  //   child: Container(
                  //       padding: const EdgeInsets.symmetric(
                  //           vertical: 10, horizontal: 15),
                  //       margin: const EdgeInsets.symmetric(vertical: 5),
                  //       width: width,
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(20),
                  //         color: whiteFFFF,
                  //       ),
                  //       child: Row(
                  //         children: [
                  //           Image.asset(
                  //             "assets/icons/aboutus.png",
                  //             scale: 4,
                  //           ),
                  //           sizedBoxWT5,
                  //           Text_Widget(
                  //             text: "About Us",
                  //             fontSize: 12,
                  //             fontweight: FontWeight.w400,
                  //             color: black1111,
                  //           ),
                  //           Spacer(),
                  //           Icon(Icons.keyboard_arrow_right),
                  //         ],
                  //       )),
                  // ),
                  // InkWell(
                  //   onTap: () {},
                  //   child: Container(
                  //       padding: const EdgeInsets.symmetric(
                  //           vertical: 10, horizontal: 15),
                  //       margin: const EdgeInsets.symmetric(vertical: 5),
                  //       width: width,
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(20),
                  //         color: whiteFFFF,
                  //       ),
                  //       child: Row(
                  //         children: [
                  //           Image.asset(
                  //             "assets/icons/return.png",
                  //             scale: 4,
                  //           ),
                  //           sizedBoxWT5,
                  //           Text_Widget(
                  //             text: "Return and Cancellation Policy",
                  //             fontSize: 12,
                  //             fontweight: FontWeight.w400,
                  //             color: black1111,
                  //           ),
                  //           Spacer(),
                  //           Icon(Icons.keyboard_arrow_right),
                  //         ],
                  //       )),
                  // ),
                  sizedBoxWT25,
                  if (customerId.isNotEmpty)
                    Consumer<LoginProvider>(builder: (context2, loginPro, _) {
                      return InkWell(
                        onTap: () {
                          loginPro.logOutAlert(context);
                        },
                        child: Center(
                          child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              width: width / 2.5,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: whiteFFFF,
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(
                                        0x0F000000), // Equivalent to #0000000F
                                    offset: Offset(0,
                                        0), // No horizontal or vertical offset
                                    blurRadius: 10, // Blur radius
                                    spreadRadius: 0.2, // Spread radius
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text_Widget(
                                    text: "Log Out",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: redF575A,
                                  ),
                                  sizedBoxWT5,
                                  Image.asset(
                                    "assets/icons/log.png",
                                    scale: 4,
                                  ),
                                ],
                              )),
                        ),
                      );
                    }),

                  if (customerId.isEmpty)
                    Column(
                      children: [
                        SizedBox(
                          height: context.height / 16,
                        ),
                        RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: "Don't Waste Your Time\n",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: black1111,
                                ),
                              ),
                              TextSpan(
                                text:
                                    "It will be delivered right to your Door.",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: black1111,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 7,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Consumer<CustomerProvider>(
                              builder: (context, custPro, _) {
                            return RoundedBlueButton(
                              width: width / 2,
                              text: 'Login',
                              onPressed: () {
                                custPro.getAllRegions();
                                callNext(RegistrationscreenForCA(), context);
                              },
                            );
                          }),
                        ),
                      ],
                    ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}

void showImageOptions(
    BuildContext parentContext, String customerId, CustomerProvider custPro) {
  showModalBottomSheet(
    context: parentContext,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
    ),
    builder: (sheetContext) {
      // <- sheetContext is bottom sheet
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Camera"),
              onTap: () async {
                Navigator.pop(sheetContext); // ONLY close sheet

                await custPro.pickImage(
                  ImageSource.camera,
                  customerId,
                  parentContext, // <- Use parent for dialogs
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text("Gallery"),
              onTap: () async {
                Navigator.pop(sheetContext);

                await custPro.pickImage(
                  ImageSource.gallery,
                  customerId,
                  parentContext, // <- Use parent for dialogs
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text("Remove Image",
                  style: TextStyle(color: Colors.red)),
              onTap: () async {
                Navigator.pop(sheetContext);

                custPro.confirmRemoveImage(
                  parentContext, // <- Use parent for dialogs
                  customerId,
                );
              },
            ),
          ],
        ),
      );
    },
  );
}

void callFunctionsForList(
    int index,
    CustomerProvider custPro,
    ServiceAgreementProviderForSalesMan servicePro,
    String? customerId,
    BuildContext context) {
  switch (index) {
    case 0:
      custPro.setSelectedTab('All Orders');
      custPro.setSearchText('');
      custPro.fetchMyOrders();
      break;
    case 1:
      custPro.fetchLast3ConsumptionHistory(customerId!);
      custPro.loadInHandProductData(customerId);
      break;
    case 2:
      servicePro.setSelectedCategory("NEW");
      servicePro.fetchServiceAgreementsForCustomer(customerId!, "NEW");
      break;
    case 3:
      custPro.loadInHandProductData(customerId!);
      break;
    default:
      break;
  }
}

String _getNumberTitle(int index) {
  const titles = [
    'Second Number',
    'Third Number',
    'Fourth Number',
    'Fifth Number',
    'Sixth Number',
    'Seventh Number',
    'Eighth Number',
    'Ninth Number',
    'Tenth Number',
  ];

  return index < titles.length ? titles[index] : '${index + 2}th Number';
}
