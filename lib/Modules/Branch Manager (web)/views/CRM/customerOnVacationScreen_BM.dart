import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/views/reportsScreen/serviceAgreementReportScreen.dart';
import '../../Providers/branch_manager_provider.dart';
import 'Model/vacationCustomer_model.dart';

class CustomerOnVacationScreenBm extends StatelessWidget {
  CustomerOnVacationScreenBm({super.key});
  List<String> allColumns = [
    'Sl.No',
    'Customer Name ',
    'Mobile Number',
    'Whatsapp Number',
    'Customer ID',
    'Building Name',
    'Region',
    'Route',
    'Customer Type',
    'Vacation Start Date',
    'Vacation End Date',
    'Service day',
    'Edit',
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      provider.backToPreviousScreen();
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          border: Border.all(color: greyF4F5),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: whiteEBEB.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(
                                  1, 1), // Changes position of shadow
                            ),
                          ]),
                      child: Icon(
                        CupertinoIcons.back,
                        size: 25,
                        color: black0000,
                      ),
                    ),
                  ),
                  sizedBoxWT25,
                  Text_Widget(
                    text: 'Customers On vacation',
                    fontSize: font18,
                    fontweight: wt500,
                    color: black0000,
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Column(
                children: [
                  Row(
                    children: [
                      Consumer<MainProvider>(builder: (context5, value, child) {
                        return Expanded(
                          child: InkWell(
                            onTap: (){
                              value.fromDateOnVacation(context);
                            },
                            child: Container(
                              height: 37.8,
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(color: grey9B9B),
                                  boxShadow: [
                                    BoxShadow(
                                      color: grey9B9B.withOpacity(0.3),
                                      spreadRadius: 0,
                                      blurRadius: 1,
                                      offset: const Offset(
                                          1, 3), // Changes position of shadow
                                    ),
                                  ]),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                      onPressed: () {
                                        value.fromDateOnVacation(context);
                                      },
                                      icon: const Icon(Icons.calendar_month,
                                          color: grey5454, size: 20.6)),
                                  const SizedBox(width: 8),
                                  Text_Widget(
                                    text: value.selectedFromDate1 != null
                                        ? DateFormat('dd-MM-yyyy').format(value.selectedFromDate1!)
                                        // ? "${value.selectedFromDate1!.day} - ${value.selectedFromDate1!.month} - ${value.selectedFromDate1!.year}"
                                        : "From date",
                                    color: grey5454,
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: InkWell(
                            onTap: (){
                              value.toDateOnVacation(context);
                            },
                            child: Container(
                              height: 37.8,
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(color: grey9B9B),
                                  boxShadow: [
                                    BoxShadow(
                                      color: grey9B9B.withOpacity(0.3),
                                      spreadRadius: 0,
                                      blurRadius: 1,
                                      offset: const Offset(
                                          1, 3), // Changes position of shadow
                                    ),
                                  ]),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                      onPressed: () {

                                      },
                                      icon: const Icon(Icons.calendar_month,
                                          color: grey5454, size: 20.6)),
                                  const SizedBox(width: 8),
                                  Text_Widget(
                                    text: value.selectedToDate1 != null
                                        // ? "${value.selectedToDate1!.day} - ${value.selectedToDate1!.month} - ${value.selectedToDate1!.year}"
                                        ? DateFormat('dd-MM-yyyy').format(value.selectedToDate1!)
                                        : "To date",
                                    color: grey5454,
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Expanded(
                          child: Consumer<BranchManagerProvider>(
                              builder: (context32,bmPro,child) {
                              return Container(
                                height: 37.8,
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(25),
                                    border: Border.all(color: grey9B9B),
                                    boxShadow: [
                                      BoxShadow(
                                        color: grey9B9B.withOpacity(0.3),
                                        spreadRadius: 0,
                                        blurRadius: 1,
                                        offset: const Offset(
                                            1, 3), // Changes position of shadow
                                      ),
                                    ]),
                                child:  DropDownButton_Widget(
                                  height: 35,
                                  initialValue:bmPro.vacationCustomerRegion ,
                                  items: bmPro.regionListForRepost,
                                  label: 'Select Region',
                                  textColor: black0000,
                                  onChanged:(r){
                                    if(r!=null){
                                     bmPro.selectedRegionForVacationCustomer(r);
                                      bmPro.fetchRoutes(r);
                                    }
                                  },
                                ),
                              );
                            }
                          )),
                      sizedBoxWT12,
                      Expanded(
                          child: Consumer<BranchManagerProvider>(
                              builder: (context32,bmPro,child) {
                              return Container(
                                  height: 37.8,
                                decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(color: grey9B9B),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey9B9B.withOpacity(0.3),
                                    spreadRadius: 0,
                                    blurRadius: 1,
                                    offset: const Offset(
                                        1, 3), // Changes position of shadow
                                  ),
                                ]),
                                child: DropDownButton_Widget(
                              height: 35,
                              initialValue:bmPro.vacationCustomerRoute ,
                              items: bmPro.routesListForRepost,
                              label: 'Select Route',
                              textColor: black0000,
                                  onChanged: (route){
                                if(route!=null){
                                  bmPro.selectedRouteForVacationCustomer(route);
                                }
                                  },
                                ),
                              );
                            }
                          )),
                      sizedBoxWT12,
                      Expanded(
                        child: Consumer<BranchManagerProvider>(
                          builder: (context32,bmPro,child) {
                            return IconButton(
                              onPressed: (){
                                MainProvider mainPro=Provider.of<MainProvider>(context,listen: false);
                                bmPro.fetchInitialVacationCustomersReport(
                                  queryText:bmPro.vacationCustomerSearchCt.text,
                                  regionQuery: bmPro.vacationCustomerRegion,
                                  routeNumber: bmPro.vacationCustomerRoute,
                                  fromDate:mainPro.selectedFromDate1,
                                  toDate:mainPro.selectedToDate1,
                                );
                              },
                              icon: Container(
                                width: 154,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 9.5,
                                ),
                                margin: const EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  color: blue3F9D, // Background color
                                  borderRadius:
                                      BorderRadius.circular(28), // Rounded corners
                                  boxShadow: const [
                                    BoxShadow(
                                      color: greyDADA,
                                      blurRadius: 1,
                                      offset: Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.search_outlined,
                                        color: whiteFFFF), // Location icon
                                    SizedBox(width: 8),
                                    Text_Widget(
                                      text: 'Search',
                                      fontSize: font14,
                                      color: whiteFFFF,
                                    )
                                  ],
                                ),
                              ),
                            );
                          }
                        ),
                      ),
                      sizedBoxWT12,
                      Consumer<BranchManagerProvider>(
                          builder: (context32,bmPro,child) {
                          return CircleAvatar(
                            backgroundColor: blue3F9D,
                            radius: 22,
                            child: IconButton(
                                onPressed: () {
                                  print("restart ssssssssssssssss ");
                                  final mainProvider = context.read<MainProvider>();
                                  bmPro.refreshVacationCustomerReport(mainProvider);
                                },
                                icon: const Icon(
                                  CupertinoIcons.restart,
                                  color: whiteFFFF,
                                )),
                          );
                        }
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Row(
                      children: [
                        Expanded(
                          child: Consumer<BranchManagerProvider>(
                              builder: (context32,bmPro,child) {
                              return Container(
                                height: 37.8,
                                decoration: BoxDecoration(
                                    color: transparent,
                                    borderRadius: BorderRadius.circular(25),
                                    boxShadow: [
                                      BoxShadow(
                                        color: grey9B9B.withOpacity(0.3),
                                        spreadRadius: 0,
                                        blurRadius: 1,
                                        offset: const Offset(
                                            1, 3), // Changes position of shadow
                                      ),
                                    ]),
                                child:  SearchBar_Widget(
                                  controller: bmPro.vacationCustomerSearchCt,
                                  borderColor: grey9B9B,
                                  borderRadius: 25,
                                  label: 'Search ',
                                  length: 524,
                                ),
                              );
                            }
                          ),
                        ),
                        Expanded(child: sizedBoxWT10)
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 208,
                        padding:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                        decoration: BoxDecoration(
                            color: blueDAEE,
                            borderRadius: BorderRadius.circular(8)),
                        child: Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: 'Customers on Vacation',
                                fontSize: 10,
                                color: grey5454,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                              Text_Widget(
                                text: "20",
                                textOverflow: TextOverflow.ellipsis,
                                fontSize: font16,
                                color: blue3F9D,
                                fontweight: wt700,
                              ),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT16,
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue3F9D,
                          fixedSize: Size(200, 57),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/web/icons/downloadicon.png',
                              width: 24.0,
                              height: 24.0,
                            ),
                            sizedBoxWT8,
                            Text_Widget(
                              text: 'Download',
                              fontSize: font16,
                              fontweight: wt500,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Consumer<BranchManagerProvider>(
                      builder: (context21,bmPro,child) {
                        return bmPro.filterVacationCustomersReportList.isNotEmpty?
                          _buildDataTable(allColumns, convertCustomerReportToRows(bmPro.filterVacationCustomersReportList), context):const SizedBox();
                      }
                    ),
                  ),
                  // Pagination
                  Consumer<BranchManagerProvider>(
                      builder: (context,bmPro,child) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child:  bmPro.isLoadingVacationCustomers?const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(color: blue0DED,
                            // constraints: BoxConstraints(minHeight: 24,minWidth: 24),
                          ),
                        ):
                        const PaginationVacationCustomerWidget(),
                      );
                    }
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width * 2;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: tableWidth),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: black0000,
                  ),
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
                ...columns.map((column) {
                  Widget label;
                  if (column == 'Joined Date' ||
                      column == 'Initial Bottles' ||
                      column == 'DSR Bottles') {
                    label = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(column,
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                  color: black0000,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500),
                            )),
                        Image.asset(
                          'assets/icons/sortIcon.png',
                          height: 16,
                          width: 16,
                        ),
                      ],
                    );
                  } else {
                    label = Text(
                      column,
                      style: const TextStyle(
                          color: black0000,
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    );
                  }
                  return DataColumn(label: label);
                }),
              ],
              rows: List.generate(
                rows.length,
                (index) {
                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      ...rows[index].asMap().entries.map((entry) {
                        int colIndex = entry.key;
                        String cell = entry.value;
                        // Conditional rendering for "Edit" and "Status" columns
                        if (columns[colIndex] == "Edit") {
                          return DataCell(
                            Center(
                              child: InkWell(
                                onTap: () {
                                  // Add your edit logic here
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: blue8ED0,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text_Widget(
                                    text: 'Edit',
                                    fontSize: font12,
                                    fontweight: wt600,
                                    color: whiteFFFF,
                                  ),
                                ),
                              ),
                            ),
                          );
                        } else if (columns[colIndex] == "Status") {
                          return DataCell(
                            Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 2),
                                decoration: BoxDecoration(
                                  color: redCBC8,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text_Widget(
                                  text: 'Pending',
                                  fontSize: font12,
                                  fontweight: wt600,
                                  color: black1111,
                                ),
                              ),
                            ),
                          );
                        } else {
                          return DataCell(Text(cell,
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                    color: Color(0xFF545454),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600),
                              )));
                        }
                      }),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPagination() {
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () {},
            color: Colors.grey,
          ),
          for (int i = 1; i <= 5; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  '$i',
                  style: TextStyle(
                    color: i == 1 ? const Color(0xFF3F9DE0) : Colors.grey,
                  ),
                ),
              ),
            ),
          const Text('...', style: TextStyle(color: Colors.grey)),
          TextButton(
            onPressed: () {},
            child: const Text('35', style: TextStyle(color: Colors.grey)),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () {},
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
class PaginationVacationCustomerWidget extends StatelessWidget {
  const PaginationVacationCustomerWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mainPro = Provider.of<MainProvider>(context,listen: false);
    return Consumer<BranchManagerProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.vacationCustomersDocCount,
          pageSize: provider.vacationCustomersPageSize,
          currentPageIndex: provider.vacationCustomersCurrentPageIndex,
          isLoading: provider.isLoadingVacationCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchVacationCustomersReportAtPage(
              pageIndex,
              routeNumber: provider.vacationCustomerRoute,
              serviceDayQuery: '',
              regionQuery: provider.vacationCustomerRegion,
              dsrBottlesQuery:'',
              queryText: provider.vacationCustomerSearchCt.text,
              fromDate: mainPro.selectedFromDate1,
              toDate: mainPro.selectedToDate1,
            );
          },
          onPreviousPage: () {
            provider.fetchVacationCustomersReportAtPage(
              provider.vacationCustomersCurrentPageIndex - 1,
              routeNumber: provider.vacationCustomerRoute,
              serviceDayQuery: '',
              regionQuery: provider.vacationCustomerRegion,
              dsrBottlesQuery:'',
              queryText: provider.vacationCustomerSearchCt.text,
              fromDate: mainPro.selectedFromDate1,
              toDate: mainPro.selectedToDate1,
            );
          },
          onNextPage: (callType) {
            provider.fetchVacationCustomersReportAtPage(
              provider.vacationCustomersCurrentPageIndex +1,
              routeNumber: provider.vacationCustomerRoute,
              serviceDayQuery: '',
              regionQuery: provider.vacationCustomerRegion,
              dsrBottlesQuery:'',
              queryText: provider.vacationCustomerSearchCt.text,
              fromDate: mainPro.selectedFromDate1,
              toDate: mainPro.selectedToDate1,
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


List<List<String>> convertCustomerReportToRows(List<VacationCustomerReportModel> reports) {
  return reports.map((report) {
    return [
      (report.serialNo ?? '').toString(),
      report.customerName,
      report.customerPhone,
      report.whatsappNumber,
      report.customerId,
      report.buildingName,
      report.region,
      report.route,
      report.customerCategory,
      report.vacationFrom != null
          ? DateFormat('dd-MM-yyyy').format(report.vacationFrom)
          : '-',
      report.vacationTo != null
          ? DateFormat('dd-MM-yyyy').format(report.vacationTo)
          : '-',
      report.serviceDay.join(','),''
    ];
  }).toList();
}
