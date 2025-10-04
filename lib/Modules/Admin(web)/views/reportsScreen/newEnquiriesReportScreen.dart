import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart' hide DropdownButtonReportExample;
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';

import '../../controllers/admin_controllers.dart';
import '../../models/new_enquiry_report_model.dart';
import 'allCustomersScreen.dart';

class NewEnquiriesReportScreen extends StatelessWidget {
  NewEnquiriesReportScreen({super.key});


  List<String> headingsForCustomerConsumption = [
    "SL",
    'Region',
    'Route',
    'Date&Time',
    'Staff Type',
    'Staff Name',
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
  ];
  List<List<String>> convertEnquiryReportToRows(List<NewEnquiryReportModel> reports,) {

    return reports.map((report) {
      return [
        report.serialNo?.toString() ?? '-',
        report.region,
        report.route,
        report.dateTime != null ? DateFormat('dd-MM-yyyy hh:mm a').format(report.dateTime!) : '-',
        report.staff,
        report.salesExecutive,
        report.customerType,
        report.customerName,
        report.customerId,
        report.phoneNumber,
        report.serviceDay,
        report.dsrBottles.toString(),
        report.address,
        report.buildingName,
        report.buildingNumber,
        report.floor,
        report.roomNumber,

      ];
    }).toList();
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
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


  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final homeProvider = Provider.of<AdminProviderTwo>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SingleChildScrollView(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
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
                          text: "New Enquiries Report",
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
                        Container(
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
                            controller: adminPro.enquirySearchController,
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
                                    adminPro.selectFromDateEnquiryReport(context);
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
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                      children: [
                                        Text(
                                          adminPro.fromEnquiryReportDate != null
                                              ? DateFormat('dd-MM-yyyy').format(adminPro.fromEnquiryReportDate!)
                                              : 'From Date',
                                          style: const TextStyle(
                                            fontSize: 15,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        SizedBox(width: 5),
                                        const Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: 24,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16.0),
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    adminPro.selectToDateEnquiryReport(context);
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
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                      children: [
                                        Text(
                                          adminPro.toEnquiryReportDate != null
                                              ? DateFormat('dd-MM-yyyy').format(adminPro.toEnquiryReportDate!)
                                              : 'To Date',
                                          style: const TextStyle(
                                            fontSize: 15,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(width: 5),
                                        const Icon(
                                          Icons.calendar_month,
                                          color: grey5454,
                                          size: 24,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16.0),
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
                                      options: adminPro.regionListForRepost,
                                      initialValue: adminPro.selectedRegionForCustomerReport,
                                      onChanged: (region) => adminPro.onRegionNewEnquiryChanged(region),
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
                                        key: ValueKey(
                                            adminPro.selectedRegionForCustomerReport),
                                        showTitle: false,
                                        onChanged: (v){
                                          if(v!=null||v.isNotEmpty){
                                            adminPro. setSelectedRouteForCustomerReport(v);
                                          }else{

                                            adminPro. setSelectedRouteForCustomerReport('Route');
                                          }
                                        },
                                        title: "",
                                        hintText: "Routes",
                                        hintTextSize: 16,
                                        options: adminPro.getRoutesByRegion(
                                            context,
                                            adminPro.selectedRegionForCustomerReport),
                                        onSelected: (String? selection) {
                                          if (selection != null) {
                                            adminPro.setSelectedRouteForCustomerReport(
                                                selection);
                                            print('Selected Route: $selection');
                                          }
                                        },
                                        borderRadius: 30,
                                        borderColor: grey9B9B,
                                        showShadow: true,
                                      )
                                  )),
                            ],
                          ),
                        ),

                        SizedBox(width: 10.0),
                        // Expanded(flex: 2, child: SizedBox()),
                        Consumer<AdminProvider>(
                          builder: (context,v,child) {
                            return Row(
                              children: [
                                InkWell(
                                  onTap: (){
                                    v.fetchInitialNewEnquiryReport(
                                      salesExecutiveQuery: v.selectedValueforreport,
                                      fromDate: v.fromEnquiryReportDate,
                                      toDate: v.toEnquiryReportDate,
                                      queryText: adminPro.enquirySearchController.text,
                                      regionQuery:v.selectedRegionForCustomerReport,
                                      routeNumber: v.selectedRouteNoForReport,
                                      customerTypeQuery:v.selectedCustomerTypeForReport,

                                    );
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
                            );
                          }
                        ),
                        sizedBoxWT10,
                        Container(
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
                      ],
                    ),
                  ),
                  sizedBoxHT10,

                  Padding(
                    padding: const EdgeInsets.only(
                        left: 16.0, bottom: 16.0, right: 16.0),
                    child: Row(
                      children: [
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
                          child: DropdownNewButtonExample(
                            options: const [
                              'Customer Type',
                              'Residence Customer',
                              'Corporate customer',
                              'Watch Man',
                              'Shop',
                            ],
                            initialValue: 'Customer Type',

                              onChanged: (String? selection) {
                                if (selection != null) {
                                  adminPro.setSelecteedCustomerTypeForCustomerReport(
                                      selection);
                                  print('Selected type: $selection');
                                }}
                          ),
                        ),
                        sizedBoxWT10,
                        Consumer<AdminProvider>(
                            builder: (context, adminPro, _) {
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
                                child: DropdownButtonReportExample(

                                  initialValue: 'Staff Name',
                                ),
                              );
                            }
                        ),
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
                        ),
                      ],
                    ),
                  ),

                  // Data Table
                  Consumer<AdminProvider>(
                    builder: (context,adminPro,child) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: _buildDataTable(headingsForCustomerConsumption,
                            convertEnquiryReportToRows(adminPro.filterNewEnquiryReportList), context),
                      );
                    }
                  ),
                  Consumer<AdminProvider>(
                      builder: (context,va,child) {
                        return Padding(
                            padding: const EdgeInsets.all(16),
                            child:  va.isLoadingEnquiry?const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(color: blue0DED,
                                // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                              ),
                            )
                                :PaginationEnquiryWidget()
                        );
                      }
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }


}
class PaginationEnquiryWidget extends StatelessWidget {
  const PaginationEnquiryWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.newEnquiryDocCount,
          pageSize: provider.newEnquiryPageSize,
          currentPageIndex: provider.newEnquiryCurrentPageIndex,
          isLoading: provider.isLoadingEnquiry,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchNewEnquiryReportAtPage(
              pageIndex,
              salesExecutiveQuery: provider.selectedValueforreport,
              routeNumber: provider.selectedRouteNoForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: provider.enquirySearchController.text,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
            );
          },
          onPreviousPage: () {
            provider.fetchNewEnquiryReportAtPage(
              provider.newEnquiryCurrentPageIndex - 1,
              routeNumber: provider.selectedRouteNoForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: provider.enquirySearchController.text,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
            );
          },
          onNextPage: (callType) {
            provider.fetchNewEnquiryReportAtPage(
              provider.newEnquiryCurrentPageIndex + 1,
              routeNumber: provider.selectedRouteNoForReport,
              regionQuery: provider.selectedRegionForCustomerReport,
              queryText: provider.enquirySearchController.text,
              fromDate: provider.fromEnquiryReportDate,
              toDate: provider.toEnquiryReportDate,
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
class AutocompleteReportExample extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const AutocompleteReportExample({
    Key? key,
    required this.initialValue,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, dropdownProvider, child) {
        final List<String> items = dropdownProvider.salesExecutiveNames.toSet().toList();

        return Container(
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: grey9B9B),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Autocomplete<String>(
            initialValue: TextEditingValue(
              text: dropdownProvider.selectedValueforreport.isEmpty
                  ? initialValue
                  : dropdownProvider.selectedValueforreport,
            ),
            optionsBuilder: (TextEditingValue textEditingValue) {
              if (textEditingValue.text.isEmpty) {
                return items;
              }
              return items.where((String option) {
                return option.toLowerCase().contains(textEditingValue.text.toLowerCase());
              });
            },
            onSelected: (String value) {
              dropdownProvider.updateSelectedValue(value);
              if (onChanged != null) {
                onChanged!(value);
              }
            },
            fieldViewBuilder: (BuildContext context,
                TextEditingController textEditingController,
                FocusNode focusNode,
                VoidCallback onFieldSubmitted) {
              return TextField(
                controller: textEditingController,
                focusNode: focusNode,
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  suffixIcon: Icon(Icons.keyboard_arrow_down, color: Colors.black),
                ),
              );
            },
            optionsViewBuilder: (BuildContext context,
                AutocompleteOnSelected<String> onSelected,
                Iterable<String> options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(10),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: options.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      final String option = options.elementAt(index);
                      return ListTile(
                        title: Text(option),
                        onTap: () {
                          onSelected(option);
                        },
                      );
                    },
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
