import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'dart:math';
import 'package:riviere/Modules/Admin(web)/controllers/pagination_provider.dart';
import 'package:riviere/utils/extention.dart';

import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../Customer Care (Web)/modalClass/modals.dart';
import '../../../Customer Care Manager(web)/widgets/widget_for_customer_care_manager.dart';
import '../../controllers/admin_controllers.dart';
import 'allCustomersScreen.dart';

class ServiceAgreementReportScreen extends StatefulWidget {
  const ServiceAgreementReportScreen({super.key});

  @override
  State<ServiceAgreementReportScreen> createState() =>
      _ServiceAgreementReportScreenState();
}

class _ServiceAgreementReportScreenState
    extends State<ServiceAgreementReportScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adminPro = Provider.of<AdminProvider>(context, listen: false);
      adminPro.fetchStaffForPhoneOrderFilter();
    });
  }

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    final homeProvider = Provider.of<AdminProviderTwo>(context);
    return Scaffold(
      backgroundColor:
       const Color(0xFFF4F4F4),
      body: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer<AdminProvider>(
              builder: (context1, filterProvider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
                            text: "Service Agreement Report",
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
                          Consumer<AdminProvider>(
                              builder: (context,adPro,_) {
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
                                  child:  TextField(
                                    controller: adPro.agreementSearchController,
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
                              }
                          ),
                          sizedBoxWT10,
                          Consumer<AdminProvider>(
                            builder: (context,adminPro,_) {
                              return Expanded(
                                flex: 12,
                                child: Row(
                                  children: [
                                    Consumer<AdminProvider>(
                                        builder: (context,adPro,_) {
                                          return GestureDetector(
                                            onTap: () async {

                                              adPro.selectCustomerReportDateFilter(context);
                                            },
                                            child: Container(
                                              width: 220,
                                              padding: const EdgeInsets.symmetric(
                                                  vertical: 12),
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
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Text(
                                                      adPro.fromCustomerReportDate != null && adPro.toCustomerReportDate != null
                                                          ? (DateFormat('dd/MM/yyyy').format(adPro.fromCustomerReportDate!) == DateFormat('dd/MM/yyyy').format(adPro.toCustomerReportDate!)
                                                          ? DateFormat('dd/MM/yyyy').format(adPro.fromCustomerReportDate!)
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
                                        }
                                    ),

                                    const SizedBox(width: 16.0),
                                    Consumer<AdminProvider>(
                                      builder: (context,adminPro,_) {
                                        return Expanded(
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
                                              child:DropdownButtonExample(
                                                options: adminPro.regionListForRepost,
                                                initialValue: adminPro.selectedRegionForCustomerReport,
                                                onChanged: (region) => adminPro.onRegionChangedServiceAgreement(region),
                                              ),
                                            ));
                                      }
                                    ),
                                    const SizedBox(width: 16.0),
                                    Consumer<AdminProvider>(
                                      builder: (context,adminPro,_) {
                                        return Expanded(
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
                                                  hintTextSize: 14,
                                                  hintTextColor: black1111,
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
                                                  titleStyle: TextStyle(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 14
                                                  ),
                                                )
                                            ));
                                      }
                                    ),
                                    const SizedBox(width: 16.0),
                                    Consumer<AdminProvider>(
                                      builder: (context,adPro,_) {
                                        return Consumer<CustomerCareWebMainProvider>(
                                          builder: (context,custCare,_) {
                                            return Expanded(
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
                                                  child: buildProductDropdownField(
                                                    'Products',
                                                    custCare.allProductNames,
                                                    custCare.selectedProductName,
                                                        (value) {
                                                          custCare.selectedProductName.value = value;
                                                    },
                                                    110, // Width
                                                    40, // Height
                                                    14, // Font size
                                                    16, // Icon size
                                                  ),
                                                ));
                                          }
                                        );
                                      }
                                    ),
                                  ],
                                ),
                              );
                            }
                          ),

                          // const SizedBox(width: 10.0),
                          // Expanded(flex: 2, child: SizedBox()),

                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        sizedBoxWT10,
                        Expanded(
                            flex: 1,
                            child: Consumer<AdminProvider>(
                                builder: (context,adminPro,_) {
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
                                            adminPro.setSelecteedCustomerTypeForCustomerReport(
                                                selection);
                                            print('Selected type: $selection');
                                          }}
                                    ),
                                  );
                                }
                            )),
                        sizedBoxWT10,
                        Expanded(
                            flex: 1,
                            child: Consumer<AdminProvider>(
                                builder: (context,adminPro,_) {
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
                                    child:   DropdownServiceAgreement(
                                        options: [
                                          'Service Day',
                                          'Monday',
                                          'Tuesday',
                                          'Wednesday',
                                          'Thursday',
                                          'Saturday',
                                          'Sunday',
                                        ],
                                        value: adminPro.selectedServiceDayForReport,
                                        onChanged: (String? selection) {
                                          if (selection != null) {
                                            adminPro.setSelectedServiceDayForCustomerReport(
                                                selection);
                                            print('Selected Route: $selection');
                                          }
                                        }
                                    ),
                                  );
                                }
                            )),
                        sizedBoxWT10,
                        Consumer<AdminProvider>(
                            builder: (context,adPro,_) {
                              return Expanded(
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
                                    child:  DropdownServiceAgreement(
                                      options: [
                                        'Staff Type',
                                        'SALESMAN',
                                        'SALES EXECUTIVE',
                                        'DRIVER',
                                      ],
                                      value: adPro.selectedStaffTypeReport,
                                      onChanged: (String? selection) {
                                        if (selection != null) {
                                          adPro.setSelectedStaffTypeReport(
                                              selection);
                                          print('Selected Route: $selection');
                                        }
                                      },
                                    ),
                                  ));
                            }
                        ),
                        sizedBoxWT10,

                        Consumer<AdminProvider>(
                            builder: (context,adPro,_) {
                              return SizedBox(
                              width: 220,
                              child: CustomAutocompleteCustomerReport(
                                initialValue: adPro
                                    .selectedSalesMan,
                                options: adPro
                                    .filterServiceAgreementReportList
                                    .map((e) => e.addedByName)
                                    .where((name) => name.isNotEmpty)
                                    .toSet()
                                    .toList()
                                  ..sort(),
                                onChanged: (String value) {
                                  adPro
                                      .updateSelectedSalesManValue(
                                      value);
                                },
                              ),
                            );
                          }
                        ),

                        Spacer(),
                        Row(
                          children: [
                            Consumer2<AdminProvider,CustomerCareWebMainProvider>(
                                builder: (context1,adPro,cust,_) {
                                  return InkWell(
                                    onTap: (){
                                      // adPro.applyInitialPendingFilter(adPro.selectedServiceAgreementFilter,context);
                                      adPro.fetchServiceAgreementsFromBigQuery(
                                        customerTypeQuery:adPro.selectedCustomerTypeForReport,
                                        searchText: adPro.agreementSearchController.text,
                                        regionQuery: adPro.selectedRegionForCustomerReport,
                                        routeNumber: adPro.selectedRouteNoForReport,
                                        serviceDayQuery: adPro.selectedServiceDayForReport,
                                        staffType: adPro.selectedStaffTypeReport,
                                        productName: cust.selectedProductName.value?.productId,
                                        fromDate: adPro.fromCustomerReportDate,
                                        toDate: adPro.toCustomerReportDate,
                                        serviceAgreementType:adPro.selectedServiceAgreementFilter,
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
                                }
                            ),
                            const SizedBox(width: 10.0),
                            Consumer<AdminProvider>(
                                builder: (context,adminPro,_) {
                                  return InkWell(
                                    onTap: (){
                                      adminPro.clearServiceAgreementReports();
                                      context.read<CustomerCareWebMainProvider>().selectedProductName.value = null;
                                      adminPro.fetchServiceAgreementsFromBigQuery(
                                        serviceAgreementType:adminPro.selectedServiceAgreementFilter,
                                      );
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
                                }
                            ),
                            sizedBoxWT10,
                            Consumer<AdminProvider>(
                                builder: (context1,adminPro,_) {
                                  if(adminPro.isDownlodeServiceAgreementExcel){
                                    return const Center(child: Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: CircularProgressIndicator(),
                                    ));
                                  }
                                  return InkWell(
                                    onTap: (){
                                      adminPro.getDownLoadExcelForFilter(adminPro.selectedServiceAgreementFilter,context);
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
                                }
                            ),
                          ],
                        ),
                        sizedBoxWT10,
                      ],
                    ),
                    sizedBoxHT10,
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 16.0, bottom: 16.0, right: 16.0),
                      child: Row(
                        children: [
                          Row(
                            children: ['New', 'Extra', 'Return', 'Lost', 'Cancel']
                                .map((filter) {
                              return Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 4),
                                child: Consumer<CustomerCareWebMainProvider>(
                                  builder: (context,cust,_) {
                                    return InkWell(
                                      onTap: () {
                                        filterProvider
                                            .setSelectedServiceAgreementFilter(
                                            filter == 'New'?'NEW':filter == 'Extra'?'EXTRA':filter == 'Return'?'RETURN'
                                                :filter == 'Lost'?'LOST':filter == 'Cancel'?'CANCEL':'NEW', context);
                                        filterProvider.fetchServiceAgreementsFromBigQuery(
                                          customerTypeQuery:filterProvider.selectedCustomerTypeForReport,
                                          searchText: filterProvider.agreementSearchController.text,
                                          regionQuery: filterProvider.selectedRegionForCustomerReport,
                                          routeNumber: filterProvider.selectedRouteNoForReport,
                                          serviceDayQuery: filterProvider.selectedServiceDayForReport,
                                          staffType: filterProvider.selectedStaffTypeReport,
                                          productName: cust.selectedProductName.value?.productId,
                                          fromDate: filterProvider.fromCustomerReportDate,
                                          toDate: filterProvider.toCustomerReportDate,
                                          serviceAgreementType:filterProvider.selectedServiceAgreementFilter,
                                        );
                                      },
                                      child: Container(
                                        height: 45,
                                        width: 100,
                                        padding: const EdgeInsets.only(
                                            top: 8, bottom: 8, left: 16, right: 16),
                                        decoration: BoxDecoration(
                                          color: filterProvider.selectedServiceAgreementFilter =='NEW'? filter == 'New'? const Color(0xFF3F9DE0) : Colors.white
                                              :filterProvider.selectedServiceAgreementFilter =='EXTRA'? filter == 'Extra'? const Color(0xFF3F9DE0) : Colors.white
                                              :filterProvider.selectedServiceAgreementFilter =='RETURN'? filter == 'Return'? const Color(0xFF3F9DE0) : Colors.white
                                              :filterProvider.selectedServiceAgreementFilter =='LOST'? filter == 'Lost'? const Color(0xFF3F9DE0) : Colors.white
                                              :filterProvider.selectedServiceAgreementFilter =='CANCEL'? filter == 'Cancel' ? const Color(0xFF3F9DE0) : Colors.white
                                              :Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.2),
                                              blurRadius: 6,
                                              spreadRadius: -0.25,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            Text(
                                              filter,
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                color: filterProvider.selectedServiceAgreementFilter =='NEW'? filter == 'New'? Colors.white : Colors.black
                                                    :filterProvider.selectedServiceAgreementFilter =='EXTRA'? filter == 'Extra'? Colors.white : Colors.black
                                                    :filterProvider.selectedServiceAgreementFilter =='RETURN'? filter == 'Return'? Colors.white : Colors.black
                                                    :filterProvider.selectedServiceAgreementFilter =='LOST'? filter == 'Lost'? Colors.white : Colors.black
                                                    :filterProvider.selectedServiceAgreementFilter =='CANCEL'? filter == 'Cancel' ? Colors.white : Colors.black
                                                    :Colors.black,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),

                  ],
                );
              },
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Container(
                child: Consumer<AdminProvider>(
                  builder: (context1, filterProvider, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: _getTableForFilter(
                              filterProvider.selectedServiceAgreementFilter, context),
                        ),

                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          Container(
            width: width,
            color: clFFFFFF,
            child: const Padding(
              padding: EdgeInsets.only(top: 10.0),
              child: Center(child: paginationWidget()),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== NEW AGREEMENT TABLE ====================
class NewAgreementTable extends StatelessWidget {
  const NewAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingServiceAgreements) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: CircularProgressIndicator(color: Color(0xFF3F9DFF),),),
      );
    }

    final displayList = agreementProvider.selectedSalesMan.isEmpty
        ? agreementProvider.filterServiceAgreementReportList
        : agreementProvider.filterServiceAgreementReportList
            .where((e) => e.addedByName == agreementProvider.selectedSalesMan)
            .toList();

    if (displayList.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(32.0),
        child: Center(child: Text('No data available')),
      );
    }

    // List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
    //     agreementProvider.filterServiceAgreementReportList
    // );
    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Date&Time', style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff', style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),

            DataColumn(label: Text('Staff Type', style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Type',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Name',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer ID',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Phone Number',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Email',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Service Day',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('DSR Bottles',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Address',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Name',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Number',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Floor',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Room Number',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Products & Quantity',  style: TextStyle(
                color: black1111,
                fontSize: 14,
                fontWeight: FontWeight.w600),)),

          ],
          rows: List.generate(displayList.length, (index) {
            final model = displayList[index];
            print("hbvhrbvjhrtbv "+model.addedByType);
            print("jhfbdevjwrhbhjrt "+model.addedByName);
            print("jhfbdevjwrhbhjrt "+model.agreementId);

            return DataRow(
              color: MaterialStateProperty.all(
                  index.isEven ? Colors.white : const Color(0xFFF5F5F5)
              ),
              cells: [
                DataCell(Text(model.serialNumber.toString())),
                DataCell(Text(model.region,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.route,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByDateString,
                  style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerId,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerPhone,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerEmail,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.serviceDay.toShortDays(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.streetName??'',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingNumber,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(_buildProductAndQuantityCell(model)),

              ],
            );
          }),
        ),
      ),
    );
  }

}

int getTotalBottleCount(ServiceAgreementModel model) {
  int totalCount = 0; // 👈 non-nullable int

  /// Five Gallon (Deposit / Facility)
  totalCount += (model.fiveGallonBottle?['DEPOSIT'] as int?) ?? 0;
  totalCount += (model.fiveGallonBottle?['FACILITY'] as int?) ?? 0;

  /// Products
  if (model.products != null) {
    model.products!.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        totalCount += (value['QUANTITY'] as int?) ?? 0;
      }
    });
  }

  /// Five Gallon Sales
  totalCount += model.filledFiveGallonBottle ?? 0;

  return totalCount;
}

Widget _buildProductAndQuantityCell(ServiceAgreementModel model) {
  final List<String> productNames = [];

  /// Five Gallon (Deposit / Facility / Sales)
  if ((model.fiveGallonBottle?['DEPOSIT'] ?? 0) > 0) {
    productNames.add("Five Gallon - Deposit (${model.fiveGallonBottle?['DEPOSIT']})");
  }
  if ((model.fiveGallonBottle?['FACILITY'] ?? 0) > 0) {
    productNames.add("Five Gallon - Facility (${model.fiveGallonBottle?['FACILITY']})");
  }


  /// Products
  if (model.products != null) {
    model.products!.forEach((key, value) {
      if (value is Map<String, dynamic>) {
        final String name = value['NAME']?.toString() ?? key;
        final int quantity = value['QUANTITY'] ?? 0;
        if (quantity > 0) {
          productNames.add("$name ($quantity)");
        }
      }
    });
  }
  if ((model.filledFiveGallonBottle) > 0) {
    productNames.add("Five Gallon - Sales (${model.filledFiveGallonBottle})");
  }
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: productNames.isEmpty
          ? [const Text("")]
          : productNames.map((e) => Text(
        e,
        style: const TextStyle(
          color: Color(0xFF545454),
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      )).toList(),
    ),
  );
}


// ==================== EXTRA AGREEMENT TABLE ====================
class ExtraAgreementTable extends StatelessWidget {
  const ExtraAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingServiceAgreements) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator(color: Color(0xFF3F9DFF),)));
    }

    final displayList = agreementProvider.selectedSalesMan.isEmpty
        ? agreementProvider.filterServiceAgreementReportList
        : agreementProvider.filterServiceAgreementReportList
            .where((e) => e.addedByName == agreementProvider.selectedSalesMan)
            .toList();

    if (displayList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),          columns: const [
            DataColumn(label: Text('SL', style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Date&Time',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Extra Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff', style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff Type', style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Email',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
          ],
          rows: List.generate(displayList.length, (index) {
            final model = displayList[index];

            return DataRow(
              color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(model.region,style: const TextStyle(
            color: Color(0xFF545454),
            fontSize: 14,
            fontWeight: FontWeight.w600),),),
                DataCell(Text(model.route,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByDateString,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text((model.extraDeposit + model.extraFacility).toString())),
                DataCell(Text(model.addedByName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),

                DataCell(Text(model.addedByType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerId,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerPhone,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerEmail,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.serviceDay.toShortDays(),
                  style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.dsrBottle.toString(),
                  style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.streetName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingNumber,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(_buildProductAndQuantityCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }

}

// ==================== RETURN AGREEMENT TABLE ====================
class ReturnAgreementTable extends StatelessWidget {
  const ReturnAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingServiceAgreements) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator(color: Color(0xFF3F9DFF),)));
    }

    final displayList = agreementProvider.selectedSalesMan.isEmpty
        ? agreementProvider.filterServiceAgreementReportList
        : agreementProvider.filterServiceAgreementReportList
            .where((e) => e.addedByName == agreementProvider.selectedSalesMan)
            .toList();

    if (displayList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Date&Time',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Returned Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Remarks',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Email',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
          ],
          rows: List.generate(displayList.length, (index) {
            final model = displayList[index];

            return DataRow(
              color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(model.region,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.route,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByDateString,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.requiredBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.remark,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerId,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerPhone,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerEmail,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.serviceDay.toShortDays(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.streetName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingNumber,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(_buildProductAndQuantityCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }

}

// ==================== LOST AGREEMENT TABLE ====================
class LostAgreementTable extends StatelessWidget {
  const LostAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingServiceAgreements) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator(color: Color(0xFF3F9DFF),)));
    }

    final displayList = agreementProvider.selectedSalesMan.isEmpty
        ? agreementProvider.filterServiceAgreementReportList
        : agreementProvider.filterServiceAgreementReportList
            .where((e) => e.addedByName == agreementProvider.selectedSalesMan)
            .toList();

    if (displayList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    // List<ServiceAgreementModel> paginatedModels = paginationProvider.getPaginatedData(
    //     agreementProvider.filterServiceAgreementReportList
    // );
    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Date&Time',   style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Lost Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Remarks',   style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Email',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
          ],
          rows: List.generate(displayList.length, (index) {
            final model = displayList[index];

            return DataRow(
              color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(model.region,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.route,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByDateString,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(
                  Text(
                    getTotalBottleCount(model).toString(),
                    style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                DataCell(Text(model.remark,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerId,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerPhone,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerEmail,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.serviceDay.toShortDays(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.streetName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingNumber,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(_buildProductAndQuantityCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ==================== CANCEL AGREEMENT TABLE ====================
class CancelAgreementTable extends StatelessWidget {
  const CancelAgreementTable({super.key});

  @override
  Widget build(BuildContext context) {
    final agreementProvider = Provider.of<AdminProvider>(context);
    final paginationProvider = Provider.of<PaginationProvider>(context);

    if (agreementProvider.isLoadingServiceAgreements) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: CircularProgressIndicator(color: Color(0xFF3F9DFF),)));
    }

    final displayList = agreementProvider.selectedSalesMan.isEmpty
        ? agreementProvider.filterServiceAgreementReportList
        : agreementProvider.filterServiceAgreementReportList
            .where((e) => e.addedByName == agreementProvider.selectedSalesMan)
            .toList();

    if (displayList.isEmpty) {
      return const Padding(padding: EdgeInsets.all(32.0), child: Center(child: Text('No data available')));
    }

    final startIndex = (paginationProvider.currentPage - 1) * paginationProvider.itemsPerPage;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 40,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: Text('SL',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Region',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Route',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Date&Time',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Cancelled Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Remarks',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Staff Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Type',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Customer ID',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Phone Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Email',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            // DataColumn(label: Text('Service Day',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('DSR Bottles',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Address',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Name',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Building Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Floor',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Room Number',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
            DataColumn(label: Text('Products & Quantity',  style: TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600),)),
          ],
          rows: List.generate(displayList.length, (index) {
            final model = displayList[index];

            return DataRow(
              color: MaterialStateProperty.all(index.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(Text('${startIndex + index + 1}')),
                DataCell(Text(model.region,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.route,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByDateString,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(
                  Text(
                    getTotalBottleCount(model).toString(),
                    style: const TextStyle(
                      color: Color(0xFF545454),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                DataCell(Text(model.remark,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.addedByType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerType,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerId,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerPhone,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.customerEmail,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                // DataCell(Text(model.serviceDay,style: const TextStyle(
                //     color: Color(0xFF545454),
                //     fontSize: 14,
                //     fontWeight: FontWeight.w600),)),
                DataCell(Text(model.dsrBottle.toString(),style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.streetName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingName,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.buildingNumber,style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.floorNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(Text(model.roomNumber ?? '',style: const TextStyle(
                    color: Color(0xFF545454),
                    fontSize: 14,
                    fontWeight: FontWeight.w600),)),
                DataCell(_buildProductAndQuantityCell(model)),
              ],
            );
          }),
        ),
      ),
    );
  }

}

Widget _getTableForFilter(String filter, BuildContext context) {
  switch (filter) {
    case 'NEW':
      return const NewAgreementTable();
    case 'EXTRA':
      return const ExtraAgreementTable();
    case 'RETURN':
      return const ReturnAgreementTable();
    case 'LOST':
      return const LostAgreementTable();
    case 'CANCEL':
      return const CancelAgreementTable();
    default:
      return const NewAgreementTable();
  }
}



class FirestorePaginationWidget extends StatelessWidget {
  final int totalDocCount;
  final int pageSize;
  final int currentPageIndex;
  final bool isLoading;
  final String callType;
  final Function(int pageIndex, String callType) onPageSelected;
  final Function() onPreviousPage;
  final Function(String callType) onNextPage;
  final Color selectedColor;
  final Color unselectedColor;
  final Color borderColor;
  final Color textColor;
  final Color selectedTextColor;

  const FirestorePaginationWidget({
    Key? key,
    required this.totalDocCount,
    required this.pageSize,
    required this.currentPageIndex,
    required this.isLoading,
    required this.callType,
    required this.onPageSelected,
    required this.onPreviousPage,
    required this.onNextPage,
    this.selectedColor = const Color(0xFF3F9DFF),
    this.unselectedColor = Colors.white,
    this.borderColor = const Color(0xFF9B9B9B),
    this.textColor = const Color(0xFF111111),
    this.selectedTextColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final int totalPages = (totalDocCount / pageSize).ceil();
    final int displayPage = currentPageIndex + 1; // Convert 0-based to 1-based for display

    print('Pagination Widget: totalDocs=$totalDocCount, pageSize=$pageSize, '
        'totalPages=$totalPages, currentIndex=$currentPageIndex, displayPage=$displayPage');

    if (totalPages <= 0) {
      return const SizedBox.shrink();
    }

    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Previous Button
            _buildPageButton(
              icon: Icons.chevron_left,
              onPressed: currentPageIndex > 0 && !isLoading
                  ? () {
                print('Previous button pressed, currentIndex: $currentPageIndex');
                onPreviousPage();
              }
                  : null,
            ),

            // Page Number Buttons
            ...List.generate(
              totalPages > 5 ? 5 : totalPages,
                  (index) {
                // Calculate which page numbers to show
                int startPage = displayPage > 3 ? displayPage - 2 : 1;
                if (startPage + 4 > totalPages) {
                  startPage = (totalPages - 4).clamp(1, totalPages);
                }
                final pageNumber = startPage + index;
                final pageIndex = pageNumber - 1; // Convert back to 0-based index

                return _buildPageButton(
                  text: pageNumber.toString(),
                  isSelected: pageIndex == currentPageIndex,
                  onPressed: !isLoading
                      ? () {
                    print('Selecting page: $pageNumber (index: $pageIndex)');
                    onPageSelected(pageIndex, callType);
                  }
                      : null,
                );
              },
            ),

            // Next Button
            _buildPageButton(
              icon: Icons.chevron_right,
              onPressed: currentPageIndex < totalPages - 1 && !isLoading
                  ? () {
                print('Next button pressed, currentIndex: $currentPageIndex, totalPages: $totalPages');
                onNextPage(callType);
              }
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageButton({
    String? text,
    IconData? icon,
    bool isSelected = false,
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: isSelected ? selectedColor : unselectedColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: onPressed == null ? borderColor.withOpacity(0.3) : borderColor,
            ),
          ),
          child: Center(
            child: text != null
                ? Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: isSelected ? selectedTextColor : textColor,
              ),
            )
                : Icon(
              icon,
              color: onPressed == null
                  ? (isSelected ? selectedTextColor : textColor).withOpacity(0.3)
                  : (isSelected ? selectedTextColor : textColor),
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

class paginationWidget extends StatelessWidget {
  const paginationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Replace YourProvider with your actual provider name
    return Consumer2<AdminProvider,CustomerCareWebMainProvider>(
      builder: (context, provider,cust, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.serviceAgreementDocCount,
          pageSize: provider.serviceAgreementPageSize,
          currentPageIndex: provider.serviceAgreementCurrentPageIndex,
          isLoading: provider.isLoadingServiceAgreements,
          callType: provider.selectedServiceAgreementFilter,
          onPageSelected: (pageIndex, callType) {
            provider.fetchServiceAgreementsFromBigQuery(
              page: pageIndex,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              searchText: provider.agreementSearchController.text,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayForReport,
              staffType: provider.selectedStaffTypeReport,
              productName: cust.selectedProductName.value?.productId,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              serviceAgreementType: provider.selectedServiceAgreementFilter,
            );
          },
          onPreviousPage: () {
            provider.fetchServiceAgreementsFromBigQuery(
              page: provider.serviceAgreementCurrentPageIndex - 1,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              searchText: provider.agreementSearchController.text,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayForReport,
              staffType: provider.selectedStaffTypeReport,
              productName: cust.selectedProductName.value?.productId,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              serviceAgreementType: provider.selectedServiceAgreementFilter,
            );
          },
          onNextPage: (callType) {
            provider.fetchServiceAgreementsFromBigQuery(
              page: provider.serviceAgreementCurrentPageIndex + 1,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
              searchText: provider.agreementSearchController.text,
              regionQuery: provider.selectedRegionForCustomerReport,
              routeNumber: provider.selectedRouteNoForReport,
              serviceDayQuery: provider.selectedServiceDayForReport,
              staffType: provider.selectedStaffTypeReport,
              productName: cust.selectedProductName.value?.productId,
              fromDate: provider.fromCustomerReportDate,
              toDate: provider.toCustomerReportDate,
              serviceAgreementType: provider.selectedServiceAgreementFilter,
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

class DropdownButtonReportSalesMan extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;

  const DropdownButtonReportSalesMan({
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
              dropdownProvider.salesManNames,
              dropdownProvider.selectedSalesMan.isEmpty
                  ? initialValue
                  : dropdownProvider.selectedSalesMan,
              initialValue,
            ),
            onChanged: (String? value) {
              if (value != null) {
                dropdownProvider.updateSelectedSalesManValue(value);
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
              return dropdownProvider.salesManNames.map((String value) {
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    dropdownProvider.selectedSalesMan.isEmpty
                        ? initialValue
                        : dropdownProvider.selectedSalesMan,
                  ),
                );
              }).toList();
            },
            items: dropdownProvider.salesManNames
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
String getValidDropdownValue(List<String> list, String value, String fallback) {
  return list.contains(value) ? value : fallback;
}

class DropdownServiceAgreement extends StatelessWidget {
  final List<String> options;
  final String value;
  final ValueChanged<String?> onChanged;
  const DropdownServiceAgreement({
    Key? key,
    required this.options,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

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
        value: getValidDropdownValue(options, value, options.isNotEmpty ? options.first : ''),
        isExpanded: true,
        underline: const SizedBox(),
        style: const TextStyle(color: Colors.black),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
        items: options.map((String option) {
          return DropdownMenuItem<String>(
            value: option,
            child: Text(option),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
