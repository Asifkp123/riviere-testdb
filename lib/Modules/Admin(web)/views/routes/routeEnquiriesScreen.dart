import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
import 'package:riviere/Modules/Sales Executive/models/EnquiryModel.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';

class AllEnquiriesPage extends StatelessWidget {
  final List<AdminEnquiryModel> enquiries;
  final String? routeNumber;
  final String? regionId;

  const AllEnquiriesPage({
    super.key,
    required this.enquiries,
    this.routeNumber,
    this.regionId,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adminPro = Provider.of<AdminWebProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);
    final paginatedData = paginationProvider.getPaginatedEnquiries(enquiries);
    print(paginatedData);
    print("paginatedData");

    return WillPopScope(
      onWillPop: () async {
        // Refresh enquiry count when popping back to RouteDetailScreenForAdmin
        if (routeNumber != null && regionId != null) {
          final adminProvider = Provider.of<DashboardScreenProviderForAdmin>(
              context,
              listen: false);
          await adminProvider.getDashBoardCountAdmin(routeNumber!, regionId!);
        }
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          title: Text(
            "Enquiries -",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          ),
          backgroundColor: blue8ED0,
          centerTitle: true,
        ),
        body: adminPro.isenquiryListLoading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(12.0),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Header Row
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: whiteEBEB),
                        ),
                        child: Consumer<AdminProvider>(
                          builder: (context, value, child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: _buildHeaderItems(
                                  MediaQuery.of(context).size.width),
                            );
                          },
                        ),
                      ),
                      sizedBoxHT10,

                      // List
                      // paginatedData.isEmpty
                      //     ? const Center(child: Text("No enquiries found for this region"))
                      //     :
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: enquiries.length,
                        itemBuilder: (context, index) {
                          final enquiry = enquiries[index];
                          return _buildEnquiryCard(
                              context, enquiry, provider, adminPro);
                        },
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

Widget _buildEnquiryCard(BuildContext context, AdminEnquiryModel enquiry,
    DashboardScreenProviderForAdmin provider, AdminWebProvider adminPro) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: InkWell(
      onTap: () async {
        provider.setSelectedEnquiry(enquiry);
        provider.showEnquiryDetailScreen();
        await adminPro.fetchAndAssignEnquiryData(enquiry.enquiryId);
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset('assets/icons/personWithCircle.png',
                          width: MediaQuery.of(context).size.width / 67.36),
                      sizedBoxWT10,
                      Text(
                        enquiry.customerName,
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: black0000),
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset('assets/icons/buildingblackicon.png',
                              width: MediaQuery.of(context).size.width / 67.36),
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
                          Image.asset('assets/icons/mage_building-b.png',
                              width: MediaQuery.of(context).size.width / 67.36),
                          sizedBoxWT3,
                          Text(enquiry.buildingNumber,
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      fontSize: 16, color: black1111))),
                          sizedBoxWT10,
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: _buildDetailsRow(
                        MediaQuery.of(context).size.width, enquiry),
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Text('Enquiry -',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: 16,
                                  color: grey5454,
                                  fontWeight: FontWeight.w400))),
                      sizedBoxWT3,
                      Text(enquiry.salesman,
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500))),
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
                      ? DateFormat('dd/MM/yyyy HH:mm:a').format(enquiry.enquiryDate!)
                      : "-",
                  style: GoogleFonts.poppins(
                      textStyle: const TextStyle(fontSize: 13, color: Colors.grey)),
                ),
                sizedBoxHT20,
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
      ),
    ),
  );
}

List<Widget> _buildHeaderItems(double width) {
  final List<Map<String, String>> items = [
    {'icon': 'assets/icons/personWithCircle.png', 'text': 'Customer'},
    {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
    {'icon': 'assets/icons/call.png', 'text': 'Phone'},
    {'icon': 'assets/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
    {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
    {'icon': 'assets/images/bed.png', 'text': 'Room'},
    {'icon': 'assets/images/location.png', 'text': 'Region'},
    {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
    {'icon': 'assets/icons/mage_building-b.png', 'text': 'Building No'},
    {'icon': 'assets/icons/customer id.png', 'text': 'Customer ID'},
    {'icon': 'assets/icons/price.png', 'text': 'Price'},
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
      'icon': 'assets/icons/emptyGallonBottleNew.png',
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
