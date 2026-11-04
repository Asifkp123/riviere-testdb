import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/pagination_provider.dart';
import 'new_enquires_for_admin.dart';

Widget allContent(BuildContext context, String selectedCity) {

  final adminPro = Provider.of<AdminWebProvider>(context, listen: true);



  // final paginatedData = paginationProvider.getPaginatedEnquiries(enquiries); // Use provided enquiries
  // print('Rendering allContent for city: $selectedCity, paginated enquiries: ${paginatedData.length}');

  if (adminPro.isLoadingEnquiries) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
  return Column(
    children: [
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: whiteEBEB),
        ),
        child: Consumer<AdminProvider>(builder: (context, value, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _buildHeaderItems(MediaQuery.of(context).size.width),
          );
        }),
      ),
      sizedBoxHT10,
      adminPro.filteradminEnquiriesList.isEmpty
          ? const Center(child: Text("No enquiries found "))
          : Expanded(
              child:
                  Consumer<AdminWebProvider>(builder: (context, adWebPro, _) {
                return ListView.builder(
                  itemCount: adWebPro.filteradminEnquiriesList.length +
                      (adWebPro.isFetchingNextPage
                          ? 1
                          : 0), // Use paginated data length
                  itemBuilder: (context, index) {
                    if (index == adWebPro.filteradminEnquiriesList.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    var enquiry = adWebPro
                        .filteradminEnquiriesList[index]; // Use paginated data
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Consumer2<AdminWebProvider,
                              DashboardScreenProviderForAdmin>(
                          builder: (context, adWebPro, dashBoPro, _) {
                        return InkWell(
                          onTap: () async {
                            print("ENQID ${enquiry.enquiryId}");
                            await adWebPro.fetchAndAssignEnquiryData(enquiry.enquiryId);

                            dashBoPro.setSelectedEnquiry(enquiry);
                            dashBoPro.showEnquiryDetailScreen();
                            adWebPro.fetchDeliveryDays();

                            print("dfhdkfjdfkgdkf" +
                                adWebPro.emailController.text +
                                "delivery days" +
                                adWebPro.deliveryDayList.length.toString());
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: whiteEBEB),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      customerCategoryBadge(
                                          enquiry.customerCategory),
                                      SizedBox(
                                        height: 8,
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                              'assets/web/icons/personWithCircle.png',
                                              width: MediaQuery.of(context)
                                                      .size
                                                      .width /
                                                  67.36),
                                          sizedBoxWT10,
                                          Text(enquiry.customerName,
                                              style: GoogleFonts.poppins(
                                                  textStyle: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: black0000))),
                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                  'assets/icons/buildingblackicon.png',
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width /
                                                      67.36),
                                              sizedBoxWT10,
                                              Text(enquiry.buildingName,
                                                  style: GoogleFonts.poppins(
                                                      textStyle: TextStyle(
                                                          fontSize: 16,
                                                          fontWeight: wt600,
                                                          color: black1111))),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              sizedBoxWT5,
                                              Image.asset(
                                                  'assets/web/icons/mage_building-b.png',
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width /
                                                      67.36),
                                              sizedBoxWT3,
                                              Text(enquiry.buildingNumber,
                                                  style: GoogleFonts.poppins(
                                                      textStyle: TextStyle(
                                                          fontSize: 16,
                                                          color: black1111))),
                                              sizedBoxWT10,
                                            ],
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT10,
                                      Row(
                                        children: _buildDetailsRow(
                                            MediaQuery.of(context).size.width,
                                            enquiry),
                                      ),
                                      sizedBoxHT10,
                                      Row(
                                        children: [
                                          Text('Enquiry  -',
                                              style: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(
                                                      fontSize: 16,
                                                      color: grey5454,
                                                      fontWeight:
                                                          FontWeight.w400))),
                                          sizedBoxWT3,
                                          Text(enquiry.addedBy,
                                              style: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w500))),
                                          sizedBoxWT10,
                                          Text('Enquiry Status -',
                                              style: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(
                                                      fontSize: 16,
                                                      color: grey5454,
                                                      fontWeight:
                                                          FontWeight.w400))),
                                          sizedBoxWT5,
                                          statusBadge(enquiry.enquiryStatus),
                                          sizedBoxWT10,
                                          Builder(
                                            builder: (context) {
                                              final hasCustomerCode =
                                                  enquiry.customerCode.trim().isNotEmpty &&
                                                      enquiry.customerCode.trim() != 'null' &&
                                                      enquiry.customerCode.trim() != '-';
                                              final customerIdText =
                                                  enquiry.customerId.trim().isNotEmpty &&
                                                          enquiry.customerId.trim() != 'null' &&
                                                          enquiry.customerId.trim() != '-'
                                                      ? enquiry.customerId.trim()
                                                      : (enquiry.enquiryId.trim().isNotEmpty &&
                                                              enquiry.enquiryId.trim() != 'null'
                                                          ? enquiry.enquiryId.trim()
                                                          : '-');
                                              return Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    hasCustomerCode
                                                        ? 'Customer Code -'
                                                        : 'Customer ID -',
                                                    style: GoogleFonts.poppins(
                                                      textStyle: const TextStyle(
                                                        fontSize: 16,
                                                        color: grey5454,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxWT3,
                                                  Text(
                                                    hasCustomerCode
                                                        ? enquiry.customerCode
                                                        : customerIdText,
                                                    style: GoogleFonts.poppins(
                                                      textStyle: const TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                        enquiry.enquiryDate != null
                                            ? DateFormat('dd/MM/yyyy HH:mm:a')
                                                .format(enquiry.enquiryDate!)
                                            : "-",
                                        style: GoogleFonts.poppins(
                                            textStyle: const TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey))),
                                    sizedBoxHT5,
                                    // Row(
                                    //   children: [
                                    //     InkWell(
                                    //         onTap:(){
                                    //           launchMaps(enquiry.customerLat,enquiry.customerLong);
                                    //         },
                                    //         child: Image.asset('assets/mapButton.png', scale: 3)),
                                    //     sizedBoxWT8,
                                    //     InkWell(
                                    //         onTap:(){
                                    //           whatsappLaunch(number: enquiry.whatsappNumber, message: '');
                                    //         },child: Image.asset('assets/whatsAppButton.png', scale: 3)),
                                    //     sizedBoxWT8,
                                    //     InkWell(
                                    //         onTap:(){
                                    //           // Convert List<String> to String for phone call
                                    //           String phoneNumber = enquiry.customerPhone.isNotEmpty ? enquiry.customerPhone[0] : '';
                                    //           launchUrl(Uri.parse("tel://$phoneNumber"));
                                    //         },child: Image.asset('assets/callButton.png', scale: 3)),
                                    //   ],
                                    // ),
                                    sizedBoxHT20,
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text_Widget(
                                          text: enquiry.addedType,
                                          fontSize: 14,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                        sizedBoxHT5,
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    );
                  },
                );
              }),
            ),
    ],
  );
}

List<Widget> _buildHeaderItems(double width) {
  final List<Map<String, String>> items = [
    {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Customer'},
    {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
    {'icon': 'assets/icons/call.png', 'text': 'Phone'},
    {'icon': 'assets/web/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
    {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
    {'icon': 'assets/images/bed.png', 'text': 'Room'},
    {'icon': 'assets/images/location.png', 'text': 'Region'},
    {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
    {'icon': 'assets/web/icons/mage_building-b.png', 'text': 'Building No'},
    {'icon': 'assets/web/icons/price.png', 'text': 'Price'},
  ];

  return items
      .expand((item) => [
            Row(
              children: [
                Image.asset(item['icon']!, width: width / 67.36),
                sizedBoxWT5,
                Text(item['text']!,
                    style: GoogleFonts.poppins(
                        textStyle: GoogleFonts.poppins(
                            textStyle: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w400)))),
                sizedBoxWT5,
              ],
            ),
          ])
      .toList();
}

List<Widget> _buildDetailsRow(double width, AdminEnquiryModel enquiry) {
  final List<Map<String, dynamic>> details = [
    {
      'icon': 'assets/icons/call.png',
      'text': enquiry.customerPhone.isNotEmpty
          ? enquiry.customerPhone.join(', ')
          : 'N/A', // Join list into string
      'isBlue': false,
    },
    {
      'icon': 'assets/web/icons/emptyGallonBottleNew.png',
      'text': enquiry.requiredBottles.toString(),
      'isBlue': false,
    },
    {
      'icon': 'assets/icons/floor.png',
      'text': enquiry.floor ?? 'N/A',
      'isBlue': false,
    },
    {
      'icon': 'assets/images/bed.png',
      'text': enquiry.roomNumber ?? 'N/A',
      'isBlue': false,
    },
    {
      'icon': 'assets/images/location.png',
      'text': enquiry.region ?? 'N/A',
      'isBlue': true,
    },
    {
      'icon': 'assets/icons/routeIcon.png',
      'text': enquiry.route ?? 'N/A',
      'isBlue': false,
    },
  ];

  return details
      .expand((detail) => [
            Image.asset(
              detail['icon'],
              width: width / 67.36,
              color: detail['isBlue'] ? blue8ED0 : null,
            ),
            sizedBoxWT5,
            Text(
              detail['text'],
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: detail['isBlue'] ? blue8ED0 : black1111,
                ),
              ),
            ),
            sizedBoxWT5,
          ])
      .toList();
}

Widget statusBadge(String status) {
  Color bgColor;
  Color textColor;
  String displayName;

  switch (status.toUpperCase()) {
    case 'SALE':
      bgColor = const Color(0xFFE8F5E9);
      textColor = const Color(0xFF2E7D32);
      displayName = 'Saled';
      break;
    case 'SAVED':
      bgColor = const Color(0xFFE3F2FD);
      textColor = const Color(0xFF1565C0);
      displayName = 'Saved';
      break;
    case 'FOLLOW_UP':
      bgColor = const Color(0xFFFFF3E0);
      textColor = const Color(0xFFE65100);
      displayName = 'Follow Up';
      break;
    case 'CANCELLED':
      bgColor = const Color(0xFFFFEBEE);
      textColor = const Color(0xFFC62828);
      displayName = 'Cancelled';
      break;
    case 'NOT_REQUIRED':
      bgColor = const Color(0xFFECEFF1);
      textColor = const Color(0xFF37474F);
      displayName = 'Not Required';
      break;
    case 'COMPLETED':
      bgColor = const Color(0xFFE8F5E9);
      textColor = const Color(0xFF2E7D32);
      displayName = 'Completed';
      break;
    default:
      bgColor = const Color(0xFFF5F5F5);
      textColor = const Color(0xFF616161);
      displayName = status;
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: textColor.withOpacity(0.3)),
    ),
    child: Text(
      displayName,
      style: GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
    ),
  );
}
