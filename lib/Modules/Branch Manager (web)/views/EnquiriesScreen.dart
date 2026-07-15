import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/newEnqueryCustomerDetailScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Sales Executive/models/EnquiryModel.dart';
import '../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../Branch Controller/dashboardScreenProviderforBM.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Modules/SalesManager/modalClass/MissingAndExcessModel.dart';


class NewEnqueryScrennBM extends StatelessWidget {
  String addedRegion;
  NewEnqueryScrennBM({super.key,required this.addedRegion});
  final List<String> customerType = [
    'Corparate Customer',
    'Residence Customer',
    'Watchman',
    'Shop',
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    final value = Provider.of<DashboardScreenProviderForBM>(context);
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_WidgetBM(
        title: 'New Enquiries',
        fontWeight: wt600,
        fontSize: 16,
        onBackPressed: () {
          // value.backEnqu();
          back(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            // FILTERS ROW
            Consumer<SalesManagerMainProvider>(
              builder: (context, salesPro, child) {
                // Ensure routes are loaded if they are empty
                if (salesPro.combinedRouteAndStaffList.where((e) => e.type == "route").isEmpty) {
                  salesPro.getSalesManagerRoutesAndExecutives(addedRegion);
                }

                List<RouteOrExecutiveModel> routeList = salesPro
                    .combinedRouteAndStaffList
                    .where((e) => e.type == "route")
                    .toList();

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Row(
                    children: [
                      // Date Range Picker Button
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            _showDateRangePickerDialog(context, salesPro, addedRegion);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white,
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.calendar_month,
                                  color: black5454,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    salesPro.enquirySelectedFromDate != null &&
                                            salesPro.enquirySelectedToDate != null
                                        ? "${salesPro.formattedEnquirySelectedFromDate} - ${salesPro.formattedEnquirySelectedToDate}"
                                        : "Select Date Range",
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: black5454),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Route Autocomplete Filter
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Autocomplete<RouteOrExecutiveModel>(
                            optionsBuilder: (TextEditingValue textEditingValue) {
                              if (textEditingValue.text.isEmpty) {
                                return routeList;
                              }
                              return routeList.where((item) =>
                                  item.displayName.toLowerCase().contains(
                                      textEditingValue.text.toLowerCase()));
                            },
                            displayStringForOption: (option) => option.displayName,
                            fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                              if (salesPro.selectedNewEnquiryRoute.isEmpty && controller.text.isNotEmpty) {
                                controller.text = '';
                              } else if (salesPro.selectedNewEnquiryRoute.isNotEmpty &&
                                  controller.text != salesPro.selectedNewEnquiryRoute) {
                                controller.text = salesPro.selectedNewEnquiryRoute;
                              }
                              return TextField(
                                controller: controller,
                                focusNode: focusNode,
                                onChanged: (text) {
                                  if (text.isEmpty) {
                                    salesPro.filterEnquiriesByRoutePaginated(null, addedRegion);
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: "Route",
                                  border: InputBorder.none,
                                  hintStyle: const TextStyle(fontSize: 14, color: black5454),
                                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                                  suffixIcon: salesPro.selectedNewEnquiryRoute.isNotEmpty
                                      ? InkWell(
                                          onTap: () {
                                            controller.clear();
                                            salesPro.filterEnquiriesByRoutePaginated(null, addedRegion);
                                            FocusScope.of(context).unfocus();
                                          },
                                          child: const Icon(Icons.clear, size: 18),
                                        )
                                      : const Icon(Icons.keyboard_arrow_down, size: 18),
                                ),
                              );
                            },
                            onSelected: (RouteOrExecutiveModel suggestion) {
                              salesPro.filterEnquiriesByRoutePaginated(suggestion, addedRegion);
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Clear Filter Button
                      InkWell(
                        onTap: () {
                          salesPro.clearEnquiryFilters(addedRegion);
                        },
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: blue3F9D,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.refresh,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Export Excel Button
                      InkWell(
                        onTap: salesPro.isExportingEnquiriesExcel
                            ? null
                            : () {
                                salesPro.exportEnquiriesToExcel(addedRegion);
                              },
                        child:Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          alignment: Alignment.center,
                          child: salesPro.isExportingEnquiriesExcel
                              ? const SizedBox(
                                  width: 25,
                                  height: 25,
                                  child: CircularProgressIndicator(
                                    color:  Colors.grey,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Image.asset(
                            "assets/icons/excel.png",
                            height: 20,
                            width: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            // PAGINATED LIST VIEW
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        Consumer<SalesManagerMainProvider>(
                          builder: (context58, val, child) {
                            if (val.isEnquiryLoading) {
                              return const Center(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(vertical: 40.0),
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }

                            List<EnquiryModel> enquiryList = val.filteredEnquirySM;
                            if (enquiryList.isEmpty) {
                              return SizedBox(
                                  height: height / 2.5,
                                  child: const Center(
                                      child: Text_Widget(
                                    text: "No enquiries found",
                                    fontSize: 15,
                                  )));
                            }
                            return ListView.separated(
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (context, index) => InkWell(
                                  onTap: () {
                                    callNext(
                                        NewEnqueryCustomerDetailScreen(
                                          enquiry: enquiryList[index],
                                          addedRegion: addedRegion,
                                        ),
                                        context);
                                  },
                                  child: EnqueryDetailCard(
                                      showRedGreenIcon: false,
                                      customerType: enquiryList[index]),
                                ),
                                separatorBuilder: (context, index) => sizedBoxHT10,
                                itemCount: enquiryList.length);
                          },
                        )
                      ],
                    ),
                  ),
                  Consumer<SalesManagerMainProvider>(
                    builder: (context, salesPro, child) {
                      return _buildPagination(context, salesPro, addedRegion);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EnqueryDetailCard extends StatelessWidget {
  const EnqueryDetailCard(
      {super.key, required this.customerType, required this.showRedGreenIcon});
  final EnquiryModel customerType;
  final bool showRedGreenIcon;

  @override
  Widget build(BuildContext context) {
    final focProvider = Provider.of<SalesManagerHomeScreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: customerType.customerCategory == "Residence Customer"
                            ? const Icon(
                          CupertinoIcons.person,
                          color: Colors
                              .blue, // Replace with your blue3F9D color
                          size: 13,
                        )
                            : customerType.customerCategory == "Corporate Customer"
                            ? Image.asset(
                          "assets/icons/corporate.png",
                          scale: 2.5,
                          color: blue3F9D,
                        )
                            : customerType.customerCategory == "Residence Customer"
                            ? Image.asset(
                          "assets/images/person.png",
                          scale: 2.5,
                          color: blue3F9D,
                        )
                            : customerType.customerCategory == "Shop"
                            ? Image.asset(
                          "assets/icons/shop.png",
                          scale: 2.5,
                          color: blue3F9D,
                        )
                            : Image.asset(
                          "assets/icons/watchman.png",
                          scale: 2.5,
                          color: blue3F9D,
                        )),
                    Padding(
                      padding:
                      const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: customerType.customerCategory.toString(),
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                child: Text_Widget(
                  text: customerType.addedBy.toString(),
                  fontSize: font11,
                  color: blue3F9D,
                ),
              ),
            ],
          ),
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text_Widget(
                      text: customerType.buildingName,
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  )
                ],
              ),
              Container()
            ],
          ),
          CustomerCardWidget(
            showCustomerId: false,items: customerType,
            // roomType: customerType == "Residence Customer" ? 'Room' : "Floor",
            showContactButtons: false,
          ),
        ],
      ),
    );
  }
}

Future<void> _showDateRangePickerDialog(
    BuildContext context, SalesManagerMainProvider salesPro, String regionId) async {
  PickerDateRange? pickedRange;
  await showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: const Text("Select Date Range"),
            content: SizedBox(
              width: 300,
              height: 350,
              child: SfDateRangePicker(
                headerStyle: DateRangePickerHeaderStyle(
                  textStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                monthCellStyle: DateRangePickerMonthCellStyle(
                  blackoutDateTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  disabledDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  leadingDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  textStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  weekendTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  todayTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  trailingDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                  specialDatesTextStyle: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                rangeSelectionColor: blue3F9D.withOpacity(0.1),
                todayHighlightColor: blue3F9D,
                selectionColor: blue3F9D,
                startRangeSelectionColor: blue3F9D,
                endRangeSelectionColor: blue3F9D,
                rangeTextStyle: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                ),
                selectionMode: DateRangePickerSelectionMode.range,
                initialSelectedRange: salesPro.enquirySelectedFromDate != null &&
                        salesPro.enquirySelectedToDate != null
                    ? PickerDateRange(
                        salesPro.enquirySelectedFromDate!,
                        salesPro.enquirySelectedToDate!,
                      )
                    : null,
                minDate: DateTime(2020),
                maxDate: DateTime.now(),
                onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
                  setState(() {
                    pickedRange = args.value;
                  });
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(color: blue3F9D),
                ),
              ),
              ElevatedButton(
                onPressed: (pickedRange != null &&
                        pickedRange!.startDate != null &&
                        pickedRange!.endDate != null)
                    ? () {
                        salesPro.setEnquiryFilterDateRange(
                          pickedRange!.startDate,
                          pickedRange!.endDate,
                          regionId,
                        );
                        Navigator.pop(context);
                      }
                    : null,
                child: Text(
                  "OK",
                  style: GoogleFonts.poppins(color: blue3F9D),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

Widget _buildPagination(BuildContext context, SalesManagerMainProvider salesPro, String regionId) {
  int currentPage = salesPro.enquiryCurrentPage;
  int totalPages = salesPro.enquiryTotalPages;
  if (totalPages <= 1) {
    return const SizedBox();
  }
  int startPage = (currentPage - 2).clamp(1, totalPages);
  int endPage = (currentPage + 2).clamp(1, totalPages);

  if (currentPage <= 2) {
    endPage = (5).clamp(1, totalPages);
  } else if (currentPage >= totalPages - 1) {
    startPage = (totalPages - 4).clamp(1, totalPages);
  }

  List<Widget> pageButtons = [];

  // Add first page + ellipsis if needed
  if (startPage > 1) {
    pageButtons.add(_pageButton(salesPro, 1, currentPage, regionId));
    if (startPage > 2) {
      pageButtons.add(const Padding(
        padding: EdgeInsets.symmetric(horizontal: 4),
        child: Text('...', style: TextStyle(color: Colors.grey)),
      ));
    }
  }

  // Add main page numbers
  for (int i = startPage; i <= endPage; i++) {
    pageButtons.add(_pageButton(salesPro, i, currentPage, regionId));
  }

  // Add ellipsis + last page if needed
  if (endPage < totalPages) {
    if (endPage < totalPages - 1) {
      pageButtons.add(const Padding(
        padding: EdgeInsets.symmetric(horizontal: 4),
        child: Text('...', style: TextStyle(color: Colors.grey)),
      ));
    }
    pageButtons.add(_pageButton(salesPro, totalPages, currentPage, regionId));
  }

  return Container(
    decoration: const BoxDecoration(
      color: whiteFFFF,
      boxShadow: [
        BoxShadow(
          color: Color(0x1F000000),
          offset: Offset(0, -1),
          blurRadius: 16.6,
        ),
      ],
    ),
    padding: const EdgeInsets.symmetric(vertical: 12),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () {
            if (currentPage > 1) {
              salesPro.fetchEnquiryPage(currentPage - 1, regionId);
            }
          },
          color: currentPage > 1 ? Colors.black : Colors.grey,
        ),
        ...pageButtons,
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: () {
            if (currentPage < totalPages) {
              salesPro.fetchEnquiryPage(currentPage + 1, regionId);
            }
          },
          color: currentPage < totalPages ? Colors.black : Colors.grey,
        ),
      ],
    ),
  );
}

Widget _pageButton(SalesManagerMainProvider salesPro, int pageNum, int currentPage, String regionId) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: InkWell(
      onTap: () {
        if (pageNum != currentPage) {
          salesPro.fetchEnquiryPage(pageNum, regionId);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: pageNum == currentPage ? blue3F9D.withOpacity(0.1) : Colors.transparent,
        ),
        child: Text(
          '$pageNum',
          style: TextStyle(
            color: pageNum == currentPage ? blue3F9D : Colors.black,
            fontSize: 14,
            fontWeight: pageNum == currentPage ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    ),
  );
}
