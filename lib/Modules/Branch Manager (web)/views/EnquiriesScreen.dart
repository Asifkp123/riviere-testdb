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
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';


class NewEnqueryScrennBM extends StatefulWidget {
  final String addedRegion;
  const NewEnqueryScrennBM({super.key, required this.addedRegion});

  @override
  State<NewEnqueryScrennBM> createState() => _NewEnqueryScrennBMState();
}

class _NewEnqueryScrennBMState extends State<NewEnqueryScrennBM> { 
  int currentPage = 1;
  int rowsPerPage = 50;

  final List<String> customerType = [
    'Corparate Customer',
    'Residence Customer',
    'Watchman',
    'Shop',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final salesPro =
          Provider.of<SalesManagerMainProvider>(context, listen: false);
      if (salesPro.enquiryLimit != rowsPerPage) {
        salesPro.enquiryLimit = rowsPerPage;
        salesPro.fetchEnquiriesPaginated(widget.addedRegion, isRefresh: true);
      }
    });
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [25, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((int? newValue) {
      if (!mounted) return;
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        final salesPro =
            Provider.of<SalesManagerMainProvider>(context, listen: false);
        salesPro.enquiryLimit = newValue;
        salesPro.fetchEnquiriesPaginated(widget.addedRegion, isRefresh: true);
      }
    });
  }

  Widget _buildPaginationRow(
      SalesManagerMainProvider salesPro, int currentPg, int totalPages) {
    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: rowsPerPage,
      onPageChanged: (page) {
        if (salesPro.isEnquiryLoading) return;
        setState(() {
          currentPage = page;
        });
        salesPro.fetchEnquiryPage(page, widget.addedRegion);
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
  }

  Future<void> _showDateRangePickerDialog(
      BuildContext context, SalesManagerMainProvider salesPro, String regionId) async {
    PickerDateRange? pickedRange;
    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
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
                    setDialogState(() {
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
                          setState(() {
                            currentPage = 1;
                          });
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
                  salesPro.getSalesManagerRoutesAndExecutives(widget.addedRegion);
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
                            _showDateRangePickerDialog(context, salesPro, widget.addedRegion);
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
                                    setState(() {
                                      currentPage = 1;
                                    });
                                    salesPro.filterEnquiriesByRoutePaginated(null, widget.addedRegion);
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
                                            setState(() {
                                              currentPage = 1;
                                            });
                                            salesPro.filterEnquiriesByRoutePaginated(null, widget.addedRegion);
                                            FocusScope.of(context).unfocus();
                                          },
                                          child: const Icon(Icons.clear, size: 18),
                                        )
                                      : const Icon(Icons.keyboard_arrow_down, size: 18),
                                ),
                              );
                            },
                            onSelected: (RouteOrExecutiveModel suggestion) {
                              setState(() {
                                currentPage = 1;
                              });
                              salesPro.filterEnquiriesByRoutePaginated(suggestion, widget.addedRegion);
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Clear Filter Button
                      InkWell(
                        onTap: () {
                          setState(() {
                            currentPage = 1;
                          });
                          salesPro.clearEnquiryFilters(widget.addedRegion);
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
                                salesPro.exportEnquiriesToExcel(widget.addedRegion);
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
                                          addedRegion: widget.addedRegion,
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
                  const SizedBox(height: 10),
                  Consumer<SalesManagerMainProvider>(
                    builder: (context, salesPro, child) {
                      final int totalPages = salesPro.enquiryTotalDocs > 0
                          ? (salesPro.enquiryTotalDocs / rowsPerPage).ceil().clamp(1, 1 << 30)
                          : (salesPro.enquiryTotalPages > 0
                              ? salesPro.enquiryTotalPages
                              : 1);
                      final int currentPg =
                          currentPage.clamp(1, totalPages > 0 ? totalPages : 1);
                      return _buildPaginationRow(salesPro, currentPg, totalPages);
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
