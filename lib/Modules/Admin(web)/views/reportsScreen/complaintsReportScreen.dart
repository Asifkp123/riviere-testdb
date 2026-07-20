import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Models/ComplaintTypeModel.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../controllers/admin_controllers.dart';
import 'allCustomersScreen.dart';

class ComplaintsReportScreen extends StatelessWidget {
  ComplaintsReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        child: Consumer<AdminWebProvider>(
          builder: (context, filterProvider, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
                                      'assets/web/arrow-right-double.png',
                                      scale: 4,
                                    )),
                              ),
                            )
                          : const SizedBox(),
                      const SizedBox(width: 16),
                      Text_Widget(
                        text: "Complaints Report",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                ),
                // Filter Chips
                sizedBoxHT10,

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Consumer<AdminProvider>(builder: (context, adPro, _) {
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
                          child: TextField(
                            controller: adPro.complaintReportSearchQuery,
                            decoration: const InputDecoration(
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
                      }),
                      sizedBoxWT10,
                      Expanded(
                        flex: 18,
                        child: Row(
                          children: [
                            Consumer<AdminProvider>(
                                builder: (context, adPro, _) {
                              return GestureDetector(
                                onTap: () async {
                                  adPro.selectCustomerReportDateFilter(context);
                                },
                                child: Container(
                                  width: 220,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: Colors.grey),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.5),
                                        spreadRadius: 1,
                                        blurRadius: 2,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                    color: Colors.white,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          adPro.fromCustomerReportDate !=
                                                      null &&
                                                  adPro.toCustomerReportDate !=
                                                      null
                                              ? (DateFormat('dd/MM/yyyy')
                                                          .format(adPro
                                                              .fromCustomerReportDate!) ==
                                                      DateFormat('dd/MM/yyyy')
                                                          .format(adPro
                                                              .toCustomerReportDate!)
                                                  ? DateFormat('dd/MM/yyyy')
                                                      .format(adPro
                                                          .fromCustomerReportDate!)
                                                  : '${DateFormat('dd/MM/yyyy').format(adPro.fromCustomerReportDate!)} - ${DateFormat('dd/MM/yyyy').format(adPro.toCustomerReportDate!)}')
                                              : 'Select Date Range',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: grey5454,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      const Icon(
                                        Icons.calendar_month,
                                        color: grey5454,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 10),
                                    ],
                                  ),
                                ),
                              );
                            }),
                            const SizedBox(width: 16.0),
                            Expanded(
                                flex: 1,
                                child: Consumer<AdminProvider>(
                                    builder: (context, adminPro, _) {
                                  return Container(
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
                                      options: adminPro.regionListForRepost,
                                      initialValue: adminPro
                                          .selectedRegionForCustomerReport,
                                      onChanged: (region) => adminPro
                                          .onRegionChangedServiceAgreement(
                                              region),
                                    ),
                                  );
                                })),
                            const SizedBox(width: 16.0),
                            Expanded(
                                flex: 1,
                                child: Consumer<AdminProvider>(
                                    builder: (context, adminPro, _) {
                                  return Container(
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
                                      key: ValueKey(adminPro
                                          .selectedRegionForCustomerReport),
                                      showTitle: false,
                                      onChanged: (v) {
                                        if (v != null || v.isNotEmpty) {
                                          adminPro
                                              .setSelectedRouteForCustomerReport(
                                                  v);
                                        } else {
                                          adminPro
                                              .setSelectedRouteForCustomerReport(
                                                  'Route');
                                        }
                                      },
                                      title: "",
                                      hintText: "Routes",
                                      hintTextSize: 14,
                                      hintTextColor: black1111,
                                      options: adminPro.getRoutesByRegion(
                                          context,
                                          adminPro
                                              .selectedRegionForCustomerReport),
                                      onSelected: (String? selection) {
                                        if (selection != null) {
                                          adminPro
                                              .setSelectedRouteForCustomerReport(
                                                  selection);
                                          print('Selected Route: $selection');
                                        }
                                      },
                                      borderRadius: 30,
                                      borderColor: grey9B9B,
                                      showShadow: true,
                                      titleStyle: const TextStyle(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14),
                                    ),
                                  );
                                })),
                          ],
                        ),
                      ),
                      sizedBoxWT10,
                      Consumer2<AdminProvider,CustomerCareWebMainProvider>(builder: (context, adPro,custWebPro, _) {
                        return InkWell(
                          onTap: () {
                            adPro.downloadFilteredComplaintReportAsExcelApi(
                              fromCustomerReportDate: adPro.fromCustomerReportDate,
                              toCustomerReportDate: adPro.toCustomerReportDate,
                              regionQuery:
                              adPro.selectedRegionForCustomerReport,
                              routeQuery: adPro.selectedRouteNoForReport,
                              customerTypeQuery:
                              adPro.selectedCustomerTypeForReport,
                              complaintType:
                              custWebPro.selectedComplaintType.value?.name,
                              staffType: adPro.selectedStaffTypeReport,
                              customerName: adPro.selectedCustomerNameForReport,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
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
                      }),
                    ],
                  ),
                ),
                sizedBoxHT10,
                Padding(
                  padding: const EdgeInsets.only(
                      left: 16.0, bottom: 16.0, right: 16.0),
                  child: Row(
                    children: [
                      Consumer<AdminProvider>(builder: (context, adminPro, _) {
                        return Container(
                          width: 200,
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
                          child: DropdownServiceAgreement(
                              options: [
                                'Customer Type',
                                'Residence Customer',
                                'Corporate customer',
                                'Watchman',
                                'Shop',
                              ],
                              value: adminPro.selectedCustomerTypeForReport,
                              onChanged: (String? selection) {
                                if (selection != null) {
                                  adminPro
                                      .setSelecteedCustomerTypeForCustomerReport(
                                          selection);
                                }
                              }),
                        );
                      }),
                      sizedBoxWT10,
                      Container(
                        width: 200,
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
                        child: Consumer<CustomerCareWebMainProvider>(
                            builder: (context, carePro, child) {
                          return buildComplaintTypeDropdownField(
                              'Complaint',
                              carePro.complaintTypes,
                              carePro.selectedComplaintType, (value) {
                            carePro.selectedComplaintType.value = value;
                          },
                              120, // Width
                              47, // Height
                              14, //baseFontSize, // Font size
                              20 //baseIconSize, // Icon size
                              );
                        }),
                      ),
                      sizedBoxWT10,
                      Consumer<AdminProvider>(
                        builder: (context, adminPro, child) {
                          return SizedBox(
                            width: 180,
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
                              child: DropdownServiceAgreement(
                                options: const [
                                  'Staff Type',
                                  'Sales Man',
                                  'Sales Executive',
                                  'Driver',
                                  'Customer Care',
                                ],
                                value: adminPro.selectedStaffTypeReport,
                                onChanged: (String? selection) {
                                  if (selection != null) {
                                    adminPro.setSelectedStaffTypeReport(selection);
                                    adminPro.updateSelectedValue('');
                                  }
                                },
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxWT10,
                      SizedBox(
                        width: 220,
                        child: Consumer<AdminProvider>(
                          builder: (context, adminPro, child) {
                            return CustomAutocompleteCustomerReport(
                              initialValue: adminPro.selectedCustomerNameForReport,
                              options: adminPro.filterComplaintReportList
                                  .map((e) => e.customerName)
                                  .where((name) => name.isNotEmpty)
                                  .toSet()
                                  .toList()
                                ..sort(),
                              onChanged: (String value) {
                                adminPro.setSelectedCustomerNameForReport(value);
                              },
                            );
                          },
                        ),
                      ),
                      sizedBoxWT10,
                      Row(
                        children: [
                          Consumer2<AdminProvider, CustomerCareWebMainProvider>(
                              builder: (context, adPro, carePro, _) {
                            return InkWell(
                              onTap: () {
                                print(
                                  carePro.selectedComplaintType.value?.name,
                                );
                                print("fgnjfdnnkknf");
                                adPro.fetchInitialComplaintReport(
                                  queryText: adPro
                                      .complaintReportSearchQuery.text
                                      .trim(),
                                  fromDate: adPro.fromCustomerReportDate,
                                  toDate: adPro.toCustomerReportDate,
                                  regionQuery:
                                      adPro.selectedRegionForCustomerReport,
                                  routeQuery: adPro.selectedRouteNoForReport,
                                  customerTypeQuery:
                                      adPro.selectedCustomerTypeForReport,
                                  complaintType:
                                      carePro.selectedComplaintType.value?.name,
                                  staffType: adPro.selectedStaffTypeReport,
                                  customerName: adPro.selectedCustomerNameForReport,
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 15),
                                decoration: BoxDecoration(
                                    color: blue3F9D,
                                    borderRadius: BorderRadius.circular(27)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.search,
                                      color: whiteFFFF,
                                    ),
                                    sizedBoxWT5,
                                    const Text_Widget(
                                      text: 'Search',
                                      fontSize: 15,
                                      fontweight: FontWeight.w500,
                                      color: whiteF4F4,
                                    )
                                  ],
                                ),
                              ),
                            );
                          }),
                          const SizedBox(width: 10.0),
                          Consumer<AdminProvider>(builder: (context, adPro, _) {
                            return InkWell(
                              onTap: () {
                                adPro.clearComplaintsReports();
                                context
                                    .read<CustomerCareWebMainProvider>()
                                    .selectedComplaintType
                                    .value = null;
                              },
                              child: Container(
                                  height: 50,
                                  width: 50,
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: grey),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.replay,
                                      size: 30,
                                      color: black0000,
                                    ),
                                  )),
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),

                // Data Table
                Expanded(
                  child: Consumer<AdminProvider>(builder: (context, adPro, _) {
                    return const ComplaintsReportTable();
                  }),
                ),
                Consumer<AdminProvider>(builder: (context, adPro, _) {
                  return adPro.filterComplaintReportList.isNotEmpty
                      ? Container(
                          width: width,
                          color: clFFFFFF,
                          child: const Padding(
                            padding: EdgeInsets.only(top: 10.0),
                            child: Center(child: paginationWidget()),
                          ),
                        )
                      : const SizedBox();
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ComplaintsReportTable extends StatelessWidget {
  const ComplaintsReportTable({super.key});

  @override
  Widget build(BuildContext context) {
    final serviceProvider = Provider.of<AdminProvider>(context);
    final DateFormat fmt = DateFormat('dd/MM/yyyy');

    if (serviceProvider.isLoadingComplaintReport) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
        ),
      );
    }

    if (serviceProvider.filterComplaintReportList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    final List<String> columns = [
      'SL',
      'Region',
      'Route',
      'Customer Type',
      'Customer Name',
      'Customer ID',
      'Mobile Number',
      'Ticket Raised Date',
      'Complained Category',
      'Assigned Staff',
      'Staff Name',
      'Complaint Brief',
      'Status'
    ];

    final List<double> colWidths = [];
    for (var col in columns) {
      if (col == 'SL')
        colWidths.add(60);
      else if (col == 'Customer Name' || col == 'Complaint Brief')
        colWidths.add(200);
      else if (col == 'Complained Category' || col == 'Staff Name')
        colWidths.add(180);
      else if (col == 'Customer Type' ||
          col == 'Mobile Number' ||
          col == 'Assigned Staff')
        colWidths.add(150);
      else
        colWidths.add(120);
    }

    double totalWidth =
        colWidths.fold(0.0, (a, b) => a + b) + (columns.length * 20);

    return Container(
      width: double.infinity,
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: totalWidth,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: blueF3FF,
                  border: Border(
                    top: BorderSide(color: Colors.white, width: 1.5),
                    bottom: BorderSide(color: Colors.white, width: 1.5),
                  ),
                ),
                child: Row(
                  children: List.generate(columns.length, (index) {
                    return Container(
                      width: colWidths[index] + 20,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          right:
                              const BorderSide(color: Colors.white, width: 1.5),
                          left: index == 0
                              ? const BorderSide(
                                  color: Colors.white, width: 1.5)
                              : BorderSide.none,
                        ),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(
                        columns[index],
                        style: _headerStyle,
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: Consumer<AdminProvider>(builder: (context, adPro, _) {
                  return ListView.builder(
                    itemCount: adPro.filterComplaintReportList.length,
                    itemExtent: 52,
                    itemBuilder: (context, index) {
                      final req = adPro.filterComplaintReportList[index];
                      final rowColor =
                          index.isEven ? Colors.white : const Color(0xFFF5F5F5);

                      final List<String> cellValues = [
                        '${(adPro.complaintReportCurrentPageIndex * adPro.complaintReportPageSize) + index + 1}',
                        req.region,
                        req.routeNumber,
                        req.customerType,
                        req.customerName,
                        req.customerId,
                        req.customerPhone,
                        _formatDate(req.ticketRaisedDate, fmt),
                        req.complaintCategory,
                        req.assignedStaff,
                        req.assignedToStaffName.join(','),
                        req.complaintBrief,
                        req.status,
                      ];

                      return Container(
                        decoration: BoxDecoration(
                          color: rowColor,
                          border: const Border(
                            bottom: BorderSide(color: Colors.white, width: 1.5),
                          ),
                        ),
                        child: Row(
                          children:
                              List.generate(cellValues.length, (colIndex) {
                            return Container(
                              width: colWidths[colIndex] + 20,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                border: Border(
                                  right: const BorderSide(
                                      color: Colors.white, width: 1.5),
                                  left: colIndex == 0
                                      ? const BorderSide(
                                          color: Colors.white, width: 1.5)
                                      : BorderSide.none,
                                ),
                              ),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                cellValues[colIndex],
                                style: _cellStyle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          }),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static const TextStyle _headerStyle = TextStyle(
    color: black1111,
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle _cellStyle = TextStyle(
    color: Color(0xFF545454),
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );

  static String _formatDate(DateTime? date, DateFormat fmt) {
    return date != null ? fmt.format(date) : '';
  }
}

class paginationWidget extends StatelessWidget {
  const paginationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer2<AdminProvider, CustomerCareWebMainProvider>(
      builder: (context, provider, carePro, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.complaintReportDocCount,
          pageSize: provider.complaintReportPageSize,
          currentPageIndex: provider.complaintReportCurrentPageIndex,
          isLoading: provider.isLoadingComplaintReport,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchComplaintReportAtPage(
              pageIndex,
              queryText: provider.complaintReportSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: provider.selectedRouteNoForReport,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              complaintType: carePro.selectedComplaintType.value?.name,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedCustomerNameForReport,
            );
          },
          onPreviousPage: () {
            provider.fetchComplaintReportAtPage(
              provider.complaintReportCurrentPageIndex - 1,
              queryText: provider.complaintReportSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: provider.selectedRouteNoForReport,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              complaintType: carePro.selectedComplaintType.value?.name,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedCustomerNameForReport,
            );
          },
          onNextPage: (callType) {
            provider.fetchComplaintReportAtPage(
              provider.complaintReportCurrentPageIndex + 1,
              queryText: provider.complaintReportSearchQuery.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeQuery: provider.selectedRouteNoForReport,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              complaintType: carePro.selectedComplaintType.value?.name,
              staffType: provider.selectedStaffTypeReport,
              customerName: provider.selectedCustomerNameForReport,
            );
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

Widget buildComplaintTypeDropdownField(
  String label,
  List<ComplaintType> items,
  ValueNotifier<ComplaintType?> selectedValueNotifier,
  Function(ComplaintType?) onChanged,
  double width,
  double height,
  double fontSize,
  double iconSize,
) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      color: Colors.white,
      border: Border.all(color: const Color(0xfff9B9B9B)),
      // boxShadow: [
      //   BoxShadow(
      //     color: Colors.black.withOpacity(0.1),
      //     blurRadius: 4,
      //     offset: const Offset(0, 2),
      //   ),
      //   BoxShadow(
      //     color: Colors.black.withOpacity(0.2),
      //     blurRadius: 6,
      //     spreadRadius: -0.25,
      //     offset: const Offset(0, 4),
      //   ),
      // ],
    ),
    alignment: Alignment.center,
    child: Row(
      children: [
        Expanded(
          child: ValueListenableBuilder<ComplaintType?>(
            valueListenable: selectedValueNotifier,
            builder: (context, selectedValue, child) {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: DropdownButton<ComplaintType>(
                  hint: Text(
                    label,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                      fontSize: fontSize,
                    ),
                  ),
                  value: selectedValue,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                    fontSize: fontSize,
                  ),
                  isExpanded: true,
                  underline: Container(),
                  icon: Icon(Icons.keyboard_arrow_down, size: iconSize),
                  onChanged: (ComplaintType? value) {
                    selectedValueNotifier.value = value;
                    onChanged(value);
                  },
                  items: items.map((ComplaintType item) {
                    return DropdownMenuItem<ComplaintType>(
                      value: item,
                      child: Text(
                        item.name,
                        style: TextStyle(
                            fontSize: fontSize,
                            color: Colors.black,
                            fontWeight: FontWeight.w400),
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
