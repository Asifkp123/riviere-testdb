import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/customersScreen/customerDetailScreenForAdmin.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../controllers/pagination_provider.dart';
import '../../models/phoneOrderModel.dart';

class Pendingfocrequestscreen extends StatelessWidget {
  String addedbyid;
  String addedByName;
  String addedByphone;
  Pendingfocrequestscreen({super.key,required this.addedbyid,required this.addedByName,required this.addedByphone});

  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminProvider>(context);
    final provider2 = Provider.of<DashboardScreenProviderForAdmin>(context);

    final dateProvider = Provider.of<AdminProviderTwo>(context);
    final adminController = Provider.of<AdminWebProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    final paginatedEnquiries = paginationProvider.getPaginatedPendingFOC(provider.filteradminPendingFocDetailsList);

    return
        Column(
      children: [
        provider.isLoadingfoc
            ? const Center(
          child: CircularProgressIndicator(),
        ):
       paginatedEnquiries.isNotEmpty?
       ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: paginatedEnquiries.length,
            itemBuilder: (context, index) {
              var item=paginatedEnquiries[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: whiteEBEB)),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Image.asset(
                                        'assets/web/icons/personWithCircle.png',
                                        width: 25),
                                    sizedBoxWT10,
                                    Text(item.customerName??"",
                                        style: GoogleFonts.poppins(
                                            textStyle: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                color: black0000))),
                                  ],
                                ),
                                sizedBoxHT10,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                            'assets/icons/buildingblackicon.png',
                                            width: 25),
                                        sizedBoxWT10,
                                        Text(item.buildingName??"",
                                            style: GoogleFonts.poppins(
                                                textStyle: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: wt600,
                                                    color: black1111))),
                                      ],
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: _buildDetailsRow(item),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(15)),
                                padding: EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 10),
                                child: Row(
                                  children: [
                                    Icon(
                                      size: 14,
                                      Icons.person_outline,
                                      color: blue3F9D,
                                    ),
                                    Text(item.customerCategory??"",
                                        style: GoogleFonts.poppins(
                                            textStyle: TextStyle(
                                                fontSize: 11, color: blue3F9D))),
                                  ],
                                ),
                              ),
                              sizedBoxHT25,
                              Row(
                                children: [
                                  Image.asset(
                                    'assets/mapButton.png',
                                    scale: 2.5,
                                  ),
                                  sizedBoxWT8,
                                  Image.asset(
                                    'assets/whatsAppButton.png',
                                    scale: 2.5,
                                  ),

                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      sizedBoxHT20,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Text_Widget(
                                                text: 'Complaint',
                                                fontSize: 16,
                                                fontweight: wt400,
                                                color: grey5454),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Text_Widget(
                                              text: item.customerId??"",
                                              fontSize: 16,
                                              fontweight: wt500,
                                            ),
                                          )
                                        ],
                                      ),
                                      sizedBoxHT25,
                                      Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Text_Widget(
                                                text: 'Complaint Brief',
                                                fontSize: 16,
                                                fontweight: wt400,
                                                color: grey5454),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Text_Widget(
                                              text: 'The Bottle Bottom Leaking',
                                              fontSize: 16,
                                              fontweight: wt500,
                                            ),
                                          )
                                        ],
                                      ),
                                      sizedBoxHT25,
                                      Row(
                                        children: [
                                          Expanded(
                                            flex: 1,
                                            child: Text_Widget(
                                                text: 'Requested By',
                                                fontSize: 16,
                                                fontweight: wt400,
                                                color: grey5454),
                                          ),
                                          Expanded(
                                            flex: 4,
                                            child: Row(
                                              children: [
                                                Text_Widget(
                                                  text: item.addedByName??"",
                                                  fontSize: 14,
                                                  fontweight: wt500,
                                                ),
                                                sizedBoxWT10,
                                                Text_Widget(
                                                  text: item.addedByName??"",
                                                  fontSize: 14,
                                                  fontweight: wt400,
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxWT15,
                                Text_Widget(
                                  text: item.formattedRequestDate??"",
                                  fontSize: 14,
                                  fontweight: wt500,
                                )
                              ],
                            ),
                          ),
                          sizedBoxWT20,
                          Expanded(
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: 'Five Gallon Bottle',
                                      fontSize: 16,
                                      fontweight: wt600,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        // Decrement Button
                                        ElevatedButton(
                                          onPressed: () =>
                                              provider2.decrement(index),
                                          style: ElevatedButton.styleFrom(
                                            shape: const CircleBorder(),
                                            backgroundColor: blueF3FF,
                                            foregroundColor: blue3F9D,
                                          ),
                                          child: const Icon(Icons.remove),
                                        ),
                                        const SizedBox(width: 5),
                                        // Counter Display
                                        Text(
                                          '${provider2.getCounter(index)}', // Display the counter at the index
                                          style: const TextStyle(fontSize: 24),
                                        ),
                                        const SizedBox(width: 5),
                                        // Increment Button
                                        ElevatedButton(
                                          onPressed: () =>
                                              provider2.increment(index),
                                          style: ElevatedButton.styleFrom(
                                            shape: const CircleBorder(),
                                            backgroundColor: blueF3FF,
                                            foregroundColor: blue3F9D,
                                          ),
                                          child: const Icon(Icons.add),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                sizedBoxHT20,
                                PrimaryButton_Widget(
                                  backgroundColor: blue8ED0,
                                  width: double.maxFinite,
                                  text: 'Approve',
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext dialogContext) {
                                        return AlertDialog(
                                          title: Text(
                                            'Confirm Approval',
                                            style: GoogleFonts.poppins(
                                              textStyle: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600,
                                                color: black1111,
                                              ),
                                            ),
                                          ),
                                          content: Text(
                                            'Do you want to approve this FOC request?',
                                            style: GoogleFonts.poppins(
                                              textStyle: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                                color: black1111,
                                              ),
                                            ),
                                          ),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.of(dialogContext).pop(), // Cancel
                                              child: Text(
                                                'Cancel',
                                                style: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                    color: grey5454,
                                                  ),
                                                ),
                                              ),
                                            ),

                                              TextButton(
                                                onPressed: () async {
                                                  Navigator.of(dialogContext).pop(); // Close dialog
                                                  await provider.changeApproveOfFocRequestAdmin(
                                                    item.id ?? "",
                                                    addedbyid,
                                                    addedByName,
                                                    addedByphone,
                                                    context,
                                                    bottleCount: provider2.getCounter(index), // Added missing comma
                                                  );
                                                  await provider.fetchAllPendingFOCForAdmin();
                                                  await provider.fetchAllApprovedFOCForAdmin();

                                                },

                                              child: Text(
                                                'Approve',
                                                style: GoogleFonts.poppins(
                                                  textStyle: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                    color: Colors.green,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                )
                              ],
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              );
            }):Center(child: Text("No data found"),),
        sizedBoxHT3,
        Padding(
            padding: const EdgeInsets.only(top: 10),
            child:  paginatedEnquiries.isNotEmpty?  _buildPagination(context):SizedBox()
        ),
      ],
    );

  }
  Widget _buildPagination(BuildContext context) {
    return Consumer<PaginationProvider>(
      builder: (context, paginationProvider, child) {
        final adminController = Provider.of<AdminProvider>(context);
        final int totalItems = adminController.filteradminPendingFocDetailsList.length;
        final int itemsPerPage = 10;
        final int totalPages = (totalItems / itemsPerPage).ceil();
        final int currentPage = paginationProvider.currentPage;

        print('Pagination: Total Items: $totalItems, Total Pages: $totalPages, Current Page: $currentPage');

        return Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width - 32,
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildPageButton(
                  icon: Icons.chevron_left,
                  onPressed: currentPage > 1
                      ? () {
                    print('Previous button pressed, currentPage: $currentPage');
                    paginationProvider.previousPage(totalItems: totalItems);
                  }
                      : null,
                ),
                ...List.generate(
                  totalPages > 5 ? 5 : totalPages,
                      (index) {
                    int startPage = currentPage > 3 ? currentPage - 2 : 1;
                    if (startPage + 4 > totalPages) startPage = (totalPages - 4).clamp(1, totalPages);
                    final pageNumber = startPage + index;
                    return _buildPageButton(
                      text: pageNumber.toString(),
                      isSelected: pageNumber == currentPage,
                      onPressed: () {
                        print('Selecting page: $pageNumber');
                        paginationProvider.setPage(pageNumber, totalItems: totalItems);
                      },
                    );
                  },
                ),
                _buildPageButton(
                  icon: Icons.chevron_right,
                  onPressed: currentPage < totalPages
                      ? () {
                    print('Next button pressed, currentPage: $currentPage, totalPages: $totalPages');
                    paginationProvider.nextPage(totalItems);
                  }
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPageButton({
    String? text,
    IconData? icon,
    bool isSelected = false,
    VoidCallback? onPressed,
  }) {
    print('Building page button: text=$text, isSelected=$isSelected');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? blue3F9D : whiteFFFF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: grey9B9B),
          ),
          child: Center(
            child: text != null
                ? Text_Widget(
              text: text,
              fontSize: 16,
              fontweight: FontWeight.w500,
              color: isSelected ? whiteFFFF : black1111,
            )
                : Icon(
              icon,
              color: isSelected ? whiteFFFF : black1111,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
  List<Widget> _buildDetailsRow(FOCCModelAdmin item) {
    final List<Map<String, dynamic>> details =[{
      'icon': 'assets/icons/call.png',
      'text': item.customerPhone ?? 'N/A',
      'isBlue': false,
    },
  {
    'icon': 'assets/web/icons/emptyGallonBottleNew.png',
    'text': item.numberOfBottles?.toString() ?? '0',
    'isBlue': false,
    },
    {
    'icon': 'assets/icons/floor.png',
    'text': item.floorNumber ?? 'N/A',
    'isBlue': false,
    },
    {
    'icon': 'assets/images/bed.png',
    'text': item.roomNumber ?? 'N/A',
    'isBlue': false,
    },
    {
    'icon': 'assets/images/location.png',
    'text': item.region ?? 'N/A',
    'isBlue': true,
    },
    {
    'icon': 'assets/icons/routeIcon.png',
    'text': item.routeNumber ?? 'N/A',
    'isBlue': false,
    },
    {
    'icon': 'assets/web/icons/customer id.png',
    'text': item.customerId ?? 'N/A',
    'isBlue': false,
    },
    {
    'icon': 'assets/web/icons/price.png',
    'text': item.price != null ? '${item.price} AED' : 'N/A',
    'isBlue': false,
    },
    ];

    return details
        .expand((detail) => [
              Image.asset(
                detail['icon'],
                width: 25,
                color: detail['isBlue'] ? blue8ED0 : null,
              ),
              sizedBoxWT5,
              Text(detail['text'],
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: detail['isBlue'] ? blue8ED0 : black1111,
                    ),
                  )),
              sizedBoxWT10,
            ])
        .toList();
  }
}
