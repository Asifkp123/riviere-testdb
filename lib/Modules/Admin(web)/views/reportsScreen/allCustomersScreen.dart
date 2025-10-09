import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../controllers/admin_controllers.dart';
import '../../models/adminModels.dart';

class AllCustomersScreen extends StatelessWidget {
  AllCustomersScreen({super.key});

  List<String> headingsForCustomerConsumption = [
    'SL',
    'Region',
    'Route',
    'Customer Type',
    'Customer Name',
    'Customer ID',
    'Phone Number',
    'Service Day',
    'DSR Bottles',
    'Address',
    'Building Name',
    'Building Number',
    'Floor',
    'Room Number',
    'Sales Executive',
    'Active Date',
    'Deposit Gallon Bottle',
    'Facility Gallon Bottle',
    'Facility Hot & Cool Dispenser',
  ];
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            color: clFFFFFF,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Consumer<AdminProvider>(
            builder: (context, adminPro, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    padding:
                        const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: cl000000.withValues(alpha: 0.12),
                          spreadRadius: 0,
                          blurRadius: 15,
                          offset: const Offset(1, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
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
                            : const SizedBox(),
                        sizedBoxWT16,
                        Text_Widget(
                          text: "All Customers Report",
                          fontSize: 22,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final width = constraints.maxWidth;
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                           Expanded(
                              child: Wrap(
                                spacing: 12,
                                runSpacing: 12,
                                children: [
                                  CustomSearchField(
                                    controller: adminPro
                                        .searchControllerforCustomerReport,
                                    hintText: 'Search Name, ID, Building Name',
                                  ),
                                  CustomFilterButton(
                                    text:
                                        "${adminPro.fromCustomerReportDate != null ? DateFormat('dd/MM/yyyy').format(adminPro.fromCustomerReportDate!) : "From Date"}",
                                    onTap: () => adminPro
                                        .selectFromDateCustomerReport(context),
                                    trailingIcon: Icons.calendar_month,
                                    iconColor: const Color(0xff545454),
                                    width:125,
                                  ),
                                  CustomFilterButton(
                                    text:
                                        "${adminPro.toCustomerReportDate != null ? DateFormat('dd/MM/yyyy').format(adminPro.toCustomerReportDate!) : "To Date"}",
                                    onTap: () => adminPro
                                        .selectToDateCustomerReport(context),
                                    trailingIcon: Icons.calendar_month,
                                    iconColor: const Color(0xff545454),
                                    width:114,
                                  ),
                                  CustomDropdownButton(
                                    options: adminPro.regionListForRepost,
                                    initialValue: adminPro
                                        .selectedRegionForCustomerReport,
                                    hintText: "Region",
                                    width: 120,
                                    onSelected: (String value) =>
                                        adminPro.onRegionChanged(value),
                                  ),
                                  CustomDropdownButton(
                                    width:110,
                                    key: ValueKey(adminPro
                                        .selectedRegionForCustomerReport),
                                    onChanged: (v) => adminPro
                                        .setSelectedRouteForCustomerReport(
                                            v ?? 'Route'),
                                    hintText: "Route",
                                    options: adminPro.getRoutesByRegion(
                                        context,
                                        adminPro
                                            .selectedRegionForCustomerReport),
                                    onSelected: (String? selection) {
                                      if (selection != null) {
                                        adminPro
                                            .setSelectedRouteForCustomerReport(
                                                selection);
                                      }
                                    },
                                  ),
                                  CustomDropdownButton(
                                    options:const [
                                      'Residence Customer',
                                      'Corporate customer',
                                      'Watch Man',
                                      'Shop',
                                    ],
                                    initialValue: adminPro.selectedCustomerTypeForReport,
                                    hintText: "Customer Type",
                                    width: 141,
                                      onSelected: (String? selection) {
                                        if (selection != null) {
                                          adminPro.setSelecteedCustomerTypeForCustomerReport(
                                              selection);
                                          print('Selected type: $selection');
                                        }},

                                  ),
                                  CustomDropdownButton(
                                    width: 120,

                                    options: const [
                                      'Monday',
                                      'Tuesday',
                                      'Wednesday',
                                      'Thursday',
                                      'Saturday',
                                      'Sunday',
                                    ],
                                    onSelected: (String? selection) {
                                      if (selection != null) {
                                        adminPro.setSelectedServiceDayForCustomerReport(
                                            selection);
                                      }
                                    },
                                    initialValue: adminPro.selectedServiceDayForReport,
                                    hintText:'Service Day',


                                  ),
                                  CustomDropdownButton(
                                    width: 90,
                                    options: const [
                                      'Active',
                                      'InActive',
                                      'onVacation',
                                    ],
                                    onSelected: (String? selection) {
                                      if (selection != null) {
                                        adminPro.setSelectedCustomerStatus(
                                            selection);
                                      }
                                    },
                                    initialValue: adminPro.selectedCustomerStatus,
                                    hintText:'Status',


                                  ),
                                ],
                              ),
                            ),
                           sizedBoxWT12,
                            Row(
                              children: [
                                SearchButton(
                                  onTap: () =>
                                      adminPro.fetchInitialCustomersReport(
                                        statusQuery: adminPro.selectedCustomerStatus,
                                    salesExecutiveQuery:
                                        adminPro.selectedValueforreport,
                                    routeNumber:
                                        adminPro.selectedRouteNoForReport,
                                    customerTypeQuery: adminPro
                                        .selectedCustomerTypeForReport,
                                    serviceDayQuery: adminPro
                                        .selectedServiceDayForReport,
                                    regionQuery: adminPro
                                        .selectedRegionForCustomerReport,
                                    queryText: adminPro
                                        .searchControllerforCustomerReport
                                        .text,
                                    fromDate:
                                        adminPro.fromCustomerReportDate,
                                    toDate: adminPro.toCustomerReportDate,
                                    dsrBottlesQuery:
                                        adminPro.dsrbottlecontroller.text,
                                  ),
                                ),
                              sizedBoxWT12,
                                RefreshButton(onTap: adminPro.refreshCustomerReport),
                                sizedBoxWT12,
                                ExcelDownloadButton(onTap: adminPro.downloadFilteredCustomerReportAsExcel),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  sizedBoxHT16,
                  Column(
                    children: [
                      _buildDataTable(
                          headingsForCustomerConsumption,
                          convertCustomerReportToRows(
                              adminPro.filterCustomersReportList),
                          context),
                      Consumer<AdminProvider>(builder: (context, va, child) {
                        return Padding(
                            padding: const EdgeInsets.all(16),
                            child: va.isLoadingCustomers
                                ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: blue0DED,
                                // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                              ),
                            )
                                : PaginationCustomerWidget());
                      }),
                    ],
                  ),

                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    if (rows.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Data Found',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints:
              BoxConstraints(minWidth: MediaQuery.of(context).size.width - 32),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
                dataTextStyle: const TextStyle(fontSize: 14),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              columns: [
                ...columns.map((column) => DataColumn(
                      label: Text(
                        column,
                        style: const TextStyle(
                            color: black1111,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    )),
              ],
              rows: List.generate(
                rows.length,
                (index) => DataRow(
                  color: MaterialStateProperty.all(
                    index.isEven ? Colors.white : whiteF5F5,
                  ),
                  cells: [
                    ...rows[index].map((cell) => DataCell(Text(
                          cell,
                          style: const TextStyle(
                              color: Color(0xFF545454),
                              fontSize: 14,
                              fontWeight: FontWeight.w600),
                        ))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

List<List<String>> convertCustomerReportToRows(
  List<CustomerReportModel> reports,
) {
  return reports.map((report) {
    return [
      report.serialNo?.toString() ?? '-',
      report.region,
      report.route,
      report.customerCategory,
      report.customerName,
      report.customerId,
      report.customerPhone,
      report.serviceDay,
      report.dsrBottles.toString(),
      report.location,
      report.buildingName,
      report.buildingNumber,
      report.floor,
      report.roomNumber,
      report.salesexecutive,
      report.followUpDate != null
          ? DateFormat('dd-MM-yyyy').format(report.followUpDate!)
          : '-',
      report.depositCount.toString(),
      report.facilityCount.toString(),
      report.hotAndCoolDispenserCount.toString()
    ];
  }).toList();
}

class DropdownNewButtonExample extends StatefulWidget {
  final List<String> options;
  final String initialValue;
  final ValueChanged<String?> onChanged;

  const DropdownNewButtonExample({
    Key? key,
    required this.options,
    required this.initialValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<DropdownNewButtonExample> createState() =>
      _DropdownNewButtonExampleState();
}

class _DropdownNewButtonExampleState extends State<DropdownNewButtonExample> {
  late String selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: grey9B9B),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: DropdownButton<String>(
        dropdownColor: whiteFFFF,
        value: selectedValue,
        underline: const SizedBox(),
        isExpanded: true,
        style: const TextStyle(color: Colors.black),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),

        // 🔹 Selected item builder (for consistent style)
        selectedItemBuilder: (BuildContext context) {
          return widget.options.map((String value) {
            return Align(
              alignment: Alignment.centerLeft,
              child: Text(
                selectedValue,
                style: const TextStyle(color: Colors.black),
              ),
            );
          }).toList();
        },

        items: widget.options.map((String option) {
          return DropdownMenuItem<String>(
            value: option,
            child: Text(option),
          );
        }).toList(),

        onChanged: (String? newValue) {
          if (newValue != null) {
            setState(() {
              selectedValue = newValue;
            });
            widget.onChanged(newValue); // notify parent
          }
        },
      ),
    );
  }
}

class PaginationCustomerWidget extends StatelessWidget {
  const PaginationCustomerWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.customersDocCount,
          pageSize: provider.customersPageSize,
          currentPageIndex: provider.customersCurrentPageIndex,
          isLoading: provider.isLoadingCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchCustomersReportAtPage(
              pageIndex,
              routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              dsrBottlesQuery: provider.dsrbottlecontroller.text,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              statusQuery: provider.selectedCustomerStatus,

            );
          },
          onPreviousPage: () {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex - 1,
              routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              dsrBottlesQuery: provider.dsrbottlecontroller.text,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              statusQuery: provider.selectedCustomerStatus,

            );
          },
          onNextPage: (callType) {
            provider.fetchCustomersReportAtPage(
              provider.customersCurrentPageIndex + 1,
              routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              dsrBottlesQuery: provider.dsrbottlecontroller.text,
              queryText: provider.searchControllerforCustomerReport.text,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              statusQuery: provider.selectedCustomerStatus,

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

class DropdownButtonReportExample extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const DropdownButtonReportExample({
    Key? key,
    required this.initialValue,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        return Container(
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: grey9B9B),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: DropdownButton<String>(
            dropdownColor: whiteFFFF,
            value: getValidDropdownValue(
              dropdownProvider.salesExecutiveNames,
              dropdownProvider.selectedValueforreport.isEmpty
                  ? initialValue
                  : dropdownProvider.selectedValueforreport,
              initialValue,
            ),
            onChanged: (String? value) {
              if (value != null) {
                dropdownProvider.updateSelectedValue(value);
                if (onChanged != null) {
                  onChanged!(value);
                }
              }
            },
            underline: const SizedBox(),
            isExpanded: true,
            style: const TextStyle(color: Colors.black),
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
            selectedItemBuilder: (BuildContext context) {
              return dropdownProvider.salesExecutiveNames.map((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    dropdownProvider.selectedValueforreport.isEmpty
                        ? initialValue
                        : dropdownProvider.selectedValueforreport,
                  ),
                );
              }).toList();
            },
            items: dropdownProvider.salesExecutiveNames
                .toSet() // removes duplicates
                .map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

String getValidDropdownValue(
    List<String> items, String selectedValue, String fallback) {
  if (items.contains(selectedValue)) {
    return selectedValue;
  }
  // If fallback not in list, return first item or empty string
  if (items.contains(fallback)) {
    return fallback;
  }
  return items.isNotEmpty ? items.first : '';
}

// Replace these with your actual imports
// import 'package:your_app/providers/admin_provider.dart';
// import 'package:your_app/widgets/custom_widgets.dart';

class CustomerReportHeader extends StatelessWidget {
  const CustomerReportHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final adminPro = Provider.of<AdminProvider>(context);
    final width = MediaQuery.of(context).size.width;

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 All filters inside Expanded Wrap
                  Expanded(
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.start,
                      crossAxisAlignment: WrapCrossAlignment.start,
                      children: [
                        CustomSearchField(
                          controller:
                              adminPro.searchControllerforCustomerReport,
                          hintText: 'Search Name, ID, Building Name',
                        ),
                        CustomFilterButton(
                          text:
                              " ${adminPro.fromCustomerReportDate != null ? DateFormat('dd/MM/yyyy').format(adminPro.fromCustomerReportDate!) : "From Date"}",
                          onTap: () =>
                              adminPro.selectFromDateCustomerReport(context),
                          trailingIcon: Icons.calendar_month,
                          iconColor: const Color(0xff545454),
                          width: width * 0.110,
                        ),
                        CustomFilterButton(
                          text:
                              " ${adminPro.toCustomerReportDate != null ? DateFormat('dd/MM/yyyy').format(adminPro.toCustomerReportDate!) : "To Date"}",
                          onTap: () =>
                              adminPro.selectToDateCustomerReport(context),
                          trailingIcon: Icons.calendar_month,
                          iconColor: const Color(0xff545454),
                          width: width * 0.114,
                        ),
                        CustomDropdownButton(
                          options: adminPro.regionListForRepost,
                          initialValue:
                              adminPro.selectedRegionForCustomerReport,
                          hintText: "Region",
                          width: width * 0.131,
                          onSelected: (String value) {
                            adminPro.onRegionChanged(value);
                          },
                        ),
                        CustomDropdownButton(
                          width: width * 0.120,
                          key: ValueKey(
                              adminPro.selectedRegionForCustomerReport),
                          onChanged: (v) {
                            if (v != null || v.isNotEmpty) {
                              adminPro.setSelectedRouteForCustomerReport(v);
                            } else {
                              adminPro
                                  .setSelectedRouteForCustomerReport('Route');
                            }
                          },
                          hintText: "Route",
                          options: adminPro.getRoutesByRegion(context,
                              adminPro.selectedRegionForCustomerReport),
                          onSelected: (String? selection) {
                            if (selection != null) {
                              adminPro
                                  .setSelectedRouteForCustomerReport(selection);
                            }
                          },
                        ),
                        _buildShadowDropdown(
                          DropdownNewButtonExample(
                            options: const [
                              'Customer Type',
                              'Residence Customer',
                              'Corporate Customer',
                              'Watch Man',
                              'Shop',
                            ],
                            initialValue: 'Customer Type',
                            onChanged: (String? selection) {
                              if (selection != null) {
                                adminPro
                                    .setSelecteedCustomerTypeForCustomerReport(
                                        selection);
                              }
                            },
                          ),
                        ),
                        _buildShadowDropdown(
                          DropdownNewButtonExample(
                            options: const [
                              'Service Day',
                              'Monday',
                              'Tuesday',
                              'Wednesday',
                              'Thursday',
                              'Saturday',
                              'Sunday',
                            ],
                            initialValue: 'Service Day',
                            onChanged: (String? selection) {
                              if (selection != null) {
                                adminPro.setSelectedServiceDayForCustomerReport(
                                    selection);
                              }
                            },
                          ),
                        ),
                        _buildShadowDropdown(
                          DropdownButtonExample(
                            options: const ['Active', 'Inactive', 'Re Active'],
                            initialValue: 'Active',
                            onChanged: (String? selection) {
                              if (selection != null) {
                                adminPro.setSelectedCustomerStatusForReport(
                                    selection);
                              }
                            },
                          ),
                        ),
                        _buildShadowDropdown(
                          Consumer<AdminProvider>(
                            builder: (context, adminPro, _) {
                              return DropdownButtonReportExample(
                                initialValue: 'Sales Executive',
                              );
                            },
                          ),
                        ),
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
                          child: TextField(
                            controller: adminPro.dsrbottlecontroller,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            maxLength: 6,
                            decoration: InputDecoration(
                              fillColor: Colors.white,
                              filled: true,
                              hintText: 'DSR Bottles',
                              counterText: '',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30.0),
                                borderSide:
                                    const BorderSide(color: Colors.grey),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30.0),
                                borderSide:
                                    const BorderSide(color: Colors.grey),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30.0),
                                borderSide:
                                    const BorderSide(color: Colors.grey),
                              ),
                            ),
                            keyboardType: TextInputType.phone,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 🔹 Buttons at the end of first row
                  const SizedBox(width: 16),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SearchButton(
                            onTap: () {
                              adminPro.fetchInitialCustomersReport(
                                salesExecutiveQuery:
                                    adminPro.selectedValueforreport,
                                routeNumber: adminPro.selectedRouteNoForReport,
                                customerTypeQuery:
                                    adminPro.selectedCustomerTypeForReport,
                                serviceDayQuery:
                                    adminPro.selectedServiceDayForReport,
                                regionQuery:
                                    adminPro.selectedRegionForCustomerReport,
                                queryText: adminPro
                                    .searchControllerforCustomerReport.text,
                                fromDate: adminPro.fromCustomerReportDate,
                                toDate: adminPro.toCustomerReportDate,
                                dsrBottlesQuery:
                                    adminPro.dsrbottlecontroller.text,
                              );
                            },
                          ),
                          const SizedBox(width: 12),
                          RefreshButton(onTap: adminPro.refreshCustomerReport),
                          const SizedBox(width: 12),
                          ExcelDownloadButton(
                            onTap:
                                adminPro.downloadFilteredCustomerReportAsExcel,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // 🔹 Reusable dropdown shadow container
  Widget _buildShadowDropdown(Widget child) {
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
      child: child,
    );
  }
}
