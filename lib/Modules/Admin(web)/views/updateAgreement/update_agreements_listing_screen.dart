import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Customer Care (Web)/Widgets/ProductStatus_ViewMore.dart';
import 'view/admin_service_agreement_subscreen.dart';
import '../../models/adminModels.dart';
import '../reportsScreen/serviceAgreementReportScreen.dart';
import 'package:riviere/Modules/Sales Executive/models/customerDetailsModel.dart';

class UpdateAgreementsListingScreen extends StatelessWidget {

  const UpdateAgreementsListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery
        .of(context)
        .size
        .height;
    var width = MediaQuery
        .of(context)
        .size
        .width;

    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Consumer<AdminProvider>(
          builder: (context46, adminPro, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildCustomerHeader(context, adminPro),
                const SizedBox(height: 16),
                buildCustomerFiltersRow(context),
                const SizedBox(height: 16),
                buildTableHeader(),
                const SizedBox(height: 16),
                Expanded(
                  child: buildCustomersList(context, adminPro),
                ),
                const SizedBox(height: 16),
                Align(
                  // alignment: Alignment.bottomCenter,
                  alignment: Alignment.bottomCenter,
                  child: Consumer<AdminProvider>(builder: (context, va, child) {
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
                            : const PaginationCustomerDetailsWidget());
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget buildCustomersList(BuildContext context, AdminProvider dbProvider) {
    var height = MediaQuery
        .of(context)
        .size
        .height;
    var width = MediaQuery
        .of(context)
        .size
        .width;
    if (dbProvider.isLoadingCustomers) {
      return const Center(
        child: SizedBox(
          height: 30,
          width: 30,
          child: CircularProgressIndicator(
            color: blue3F9D,
          ),
        ),
      );
    }

    if (dbProvider.filterCustomersReportList.isEmpty) {
      return SizedBox(
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              'No Data Found!',
              style: GoogleFonts.poppins(
                color: black1111,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemCount: dbProvider.filterCustomersReportList.length,
      itemBuilder: (context, index) {
        final customer = dbProvider.filterCustomersReportList[index];
        return Padding(
          padding: const EdgeInsets.all(12),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: whiteEBEB),
            ),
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
                                'assets/icons/personWithCircle.png',
                                width: 25,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                customer.customerName,
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: black0000,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    'assets/icons/buildingblackicon.png',
                                    width: 25,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    customer.buildingName,
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: black1111,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Image.asset(
                                    'assets/icons/mage_building-b.png',
                                    width: 25,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    customer.buildingNumber,
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      color: black1111,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                "${customer.customerPhone} | ${customer
                                    .location} | ${customer.customerPrice
                                    .toStringAsFixed(2)} AED",
                                style: GoogleFonts.poppins(fontSize: 16),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Consumer<AdminProvider>(
                            builder: (context, value10, child) {
                              return Row(
                                children: [
                                  InkWell(
                                      onTap: () {
                                        value10.fetchInHandProducts(
                                            customer.customerId);
                                        showDialog(
                                          context: context,
                                          builder: (context) =>
                                              AlertDialog(
                                                backgroundColor: Colors.white,
                                                title: Text(
                                                  'In-Hand Products - ${customer
                                                      .customerName}',
                                                  style: GoogleFonts.poppins(
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 18,
                                                  ),
                                                ),
                                                content: SizedBox(
                                                  width: width / 2,
                                                  child: Consumer<AdminProvider>(
                                                    builder: (context, provider,
                                                        child) {
                                                      if (provider
                                                          .isLoadingInHandProducts) {
                                                        return const Center(
                                                          child: CircularProgressIndicator(
                                                              color: blue3F9D),
                                                        );
                                                      }
                                                      return SingleChildScrollView(
                                                        child: ProductGridViewForAdmin(
                                                          inHandProductData: provider
                                                              .inHandProductData,
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () =>
                                                        Navigator.pop(context),
                                                    child: Text(
                                                      'Close',
                                                      style: GoogleFonts.poppins(
                                                          color: blue3F9D),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: blue8ED0,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Image.asset('assets/icons/editbutton.png',
                                                width: 16, height: 16, color: clFFFFFF),
                                            // Icon(Icons.edit, size: 14, color: textColor),
                                            const SizedBox(width: 4),
                                            Text(
                                              'Products',
                                              style: GoogleFonts.poppins(
                                                color: clFFFFFF,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )),
                                  sizedBoxHT10,

                                  InkWell(
                                    onTap: () async {
                                      showDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        builder: (context) => const Center(
                                          child: CircularProgressIndicator(color: blue3F9D),
                                        ),
                                      );
                                      try {
                                        final doc = await FirebaseFirestore.instance
                                            .collection('CUSTOMERS')
                                            .doc(customer.customerId)
                                            .get();
                                        Navigator.pop(context); // hide loading

                                        if (doc.exists && doc.data() != null) {
                                          CustomerDetailsModel customerDetails =
                                              CustomerDetailsModel.fromMap(doc.data()!, customer.customerId);
                                          print(customerDetails.couponDetails as List<CouponDetailModel>);
                                          print(customerDetails.customerId);
                                          print("customerDetails");
                                          callNext(AdminServiceAgreementSubscreen(
                                            customerData: customerDetails,
                                            fromWhere: "Admin",
                                            phoneOrderId: "",
                                            fromShiftLocation: "",
                                          ), context);
                                        } else {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(content: Text('Customer not found in Firestore')),
                                          );
                                        }
                                      } catch (e) {
                                        if (context.mounted) Navigator.pop(context);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('Error fetching customer: $e')),
                                        );
                                      }
                                    },
                                    child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: blue8ED0,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child:  Row(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Image.asset('assets/icons/editbutton.png',
                                                width: 16, height: 16, color: clFFFFFF),
                                            // Icon(Icons.edit, size: 14, color: textColor),
                                            const SizedBox(width: 4),
                                            Text(
                                              'Update Agreement',
                                              style: GoogleFonts.poppins(
                                                color: clFFFFFF,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        )),
                                  ),

                                ],
                              );
                            }),
                        const SizedBox(height: 10),
                        Container(
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 10),
                          child: Row(
                            children: [
                              const Icon(
                                size: 14,
                                Icons.person_outline,
                                color: blue3F9D,
                              ),
                              Text(
                                customer.customerCategory,
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 25),
                        Row(
                          children: [
                            Image.asset(
                              'assets/mapButton.png',
                              scale: 2.5,
                            ),
                            const SizedBox(width: 8),
                            Image.asset(
                              'assets/whatsAppButton.png',
                              scale: 2.5,
                            ),
                            const SizedBox(width: 8),
                            Image.asset(
                              'assets/callButton.png',
                              scale: 2.5,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (customer.products != null) ...[
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                      child: _buildProductsRow(customer.products!)),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProductsRow(Map<String, dynamic>? productsMap) {
    if (productsMap == null || productsMap.isEmpty) {
      return const SizedBox.shrink();
    }

    final Map<String, Map<String, dynamic>> merged = {};

    for (final entry in productsMap.entries) {
      final product = Map<String, dynamic>.from(entry.value as Map);
      final productId = product['PRODUCT_ID']?.toString() ?? entry.key;
      final name = product['NAME']?.toString() ?? productId;
      final plan = product['PLAN']?.toString() ?? '';
      final quantity = _parseInt(product['QUANTITY']);

      if (!merged.containsKey(productId)) {
        merged[productId] = {
          'name': name,
          'saleQuantity': 0,
          'facilityQuantity': 0,
        };
      }

      if (plan == 'Sale') {
        merged[productId]!['saleQuantity'] =
            (merged[productId]!['saleQuantity'] as int) + quantity;
      } else {
        merged[productId]!['facilityQuantity'] =
            (merged[productId]!['facilityQuantity'] as int) + quantity;
      }
    }

    final nonEmpty = merged.entries.where((e) {
      final sale = e.value['saleQuantity'] as int;
      final facility = e.value['facilityQuantity'] as int;
      return sale > 0 || facility > 0;
    }).toList();

    if (nonEmpty.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: nonEmpty.map((entry) {
        final name = entry.value['name'] as String;
        final saleQty = entry.value['saleQuantity'] as int;
        final facilityQty = entry.value['facilityQuantity'] as int;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: blueF3FF,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: blue3F9D.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: blue3F9D,
                ),
              ),
              if (saleQty > 0)
                Text(
                  'Sale: $saleQty',
                  style: GoogleFonts.poppins(fontSize: 10, color: Colors.black87),
                ),
              if (facilityQty > 0)
                Text(
                  'Facility: $facilityQty',
                  style: GoogleFonts.poppins(fontSize: 10, color: Colors.black87),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }
  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  Widget buildCustomerHeader(BuildContext context, AdminProvider adminPro) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          InkWell(
              onTap: () {
                back(context);
              },
              child: const Icon(
                Icons.arrow_back_ios_new, color: blue3F9D, size: 20,)),
          const SizedBox(width: 10,),
          const Text_Widget(
            text: "Customers",
            fontweight: FontWeight.w500,
            fontSize: 22,
          ),
          const Spacer(),
          CustomSearchField(
              controller: adminPro.searchCustomerController,
              hintText: 'Search here'),
          const SizedBox(width: 15),
          SearchButton(onTap: () {
            print(adminPro.searchCustomerController.text);
            print("adminPro.searchCustomerController.text");
            adminPro.fetchInitialCustomersDetailsReport(
              queryText: adminPro.searchCustomerController.text,
              regionQuery:
              adminPro.selectedCity != "All" ? adminPro.selectedCity : null,
              routeNumber: adminPro.selectedRouteNoForReport != "Route"
                  ? adminPro.selectedRouteNoForReport
                  : null,
              customerTypeQuery:
              adminPro.selectedCustomerTypeForReport != "Customer Type"
                  ? adminPro.selectedCustomerTypeForReport
                  : null,
            );
          }),
          const SizedBox(width: 15),
        ],
      ),
    );
  }

}

Widget buildCustomerFiltersRow(BuildContext context) {
  return Consumer<AdminProvider>(
    builder: (context, dbProvider, child) {
      // Prepend "All" as a RegionModel instance
      List<RegionModel> regions = [
        // RegionModel('all', 'All', dbProvider.selectedCity == 'All'),
        ...dbProvider.regionModelList.map((r) =>
            RegionModel(r.regionId,
                r.regionName, dbProvider.selectedCity == r.regionName)),
      ];

      return Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: cl000000.withValues(alpha: 0.10),
              spreadRadius: 0,
              blurRadius: 15,
              offset: const Offset(1, 4),
            ),
          ],
        ),
        child: Wrap(
          spacing: 14,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ...regions.map((region) {
              final isSelected = dbProvider.selectedCity == region.regionName;
              return ChoiceChip(
                showCheckmark: false,
                padding: const EdgeInsets.all(11),
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      region.regionName,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: isSelected
                            ? clFFFFFF
                            : (region.regionName == "All"
                            ? black1111
                            : grey5454),
                      ),
                    ),
                    if (isSelected) const SizedBox(width: 5),
                    // if (isSelected)
                    //   Container(
                    //     decoration: BoxDecoration(
                    //       color: clFFFFFF.withValues(alpha: 0.15),
                    //       borderRadius: BorderRadius.circular(18),
                    //     ),
                    //     padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 1),
                    //     child: Text(
                    //       dbProvider.customersCount.toString() ?? '0',
                    //       style: GoogleFonts.poppins(
                    //         fontSize: 14,
                    //         fontWeight: FontWeight.w400,
                    //         color: clFFFFFF,
                    //       ),
                    //     ),
                    //   ),
                  ],
                ),
                selected: isSelected,
                onSelected: (_) async {
                  dbProvider.setSelectedCity(region.regionName);
                  await dbProvider.fetchInitialCustomersDetailsReport(
                    regionQuery:
                    region.regionName == "All" ? null : region.regionName,
                    routeNumber:
                    dbProvider.selectedRouteNoForReport != "Route"
                        ? dbProvider.selectedRouteNoForReport
                        : null,
                    queryText: dbProvider.searchCustomerController.text,
                    customerTypeQuery:
                    dbProvider.selectedCustomerTypeForReport !=
                        "Customer Type"
                        ? dbProvider.selectedCustomerTypeForReport
                        : null,
                  );
                },
                selectedColor: const Color(0xff2C3F9D),
                backgroundColor: clFFFFFF,
                elevation: 4,
                shadowColor: const Color(0xff0C0C0D).withValues(alpha: 0.15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                  side: BorderSide(
                    width: 1,
                    color: isSelected ? const Color(0xff2C3F9D) : grey9B9B,
                  ),
                ),
              );
            }).toList(),
            CustomDropdownButton(
              height: 45,
              width: 185,
              key: ValueKey(dbProvider.selectedCity),
              onChanged: (v) =>
                  dbProvider.setSelectedRouteForCustomerReport(v ?? 'Route'),
              hintText: "Route",
              options: dbProvider.getRoutesByRegion(
                context,
                dbProvider.selectedCity,
              ),
              onSelected: (String? selection) async {
                if (selection != null) {
                  dbProvider.setSelectedRouteForCustomerReport(selection);
                  await dbProvider.fetchInitialCustomersDetailsReport(
                    queryText: dbProvider.searchCustomerController.text,
                    regionQuery: dbProvider.selectedCity != "All"
                        ? dbProvider.selectedCity
                        : null,
                    routeNumber: selection != "Route" ? selection : null,
                    customerTypeQuery:
                    dbProvider.selectedCustomerTypeForReport !=
                        "Customer Type"
                        ? dbProvider.selectedCustomerTypeForReport
                        : null,
                  );
                }
              },
            ),
            CustomDropdownButton(
              options: const [
                'Residence Customer',
                'Corporate customer',
                'Watch Man',
                'Shop',
              ],
              initialValue: dbProvider.selectedCustomerTypeForReport,
              hintText: "Customer Type",
              width: 185,
              height: 45,
              onSelected: (String? selection) async {
                if (selection != null) {
                  dbProvider
                      .setSelecteedCustomerTypeForCustomerReport(selection);
                  await dbProvider.fetchInitialCustomersDetailsReport(
                    queryText: dbProvider.searchCustomerController.text,
                    regionQuery: dbProvider.selectedCity != "All"
                        ? dbProvider.selectedCity
                        : null,
                    routeNumber:
                    dbProvider.selectedRouteNoForReport != "Route"
                        ? dbProvider.selectedRouteNoForReport
                        : null,
                    customerTypeQuery:
                    selection != "Customer Type" ? selection : null,
                  );
                }
              },
            ),
            RefreshButton(onTap: dbProvider.refreshCustomerReport),
          ],
        ),
      );
    },
  );
}

Widget buildTableHeader() {
  final headers = [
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

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
    decoration: BoxDecoration(
      color: clFFFFFF,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: whiteEBEB),
    ),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: headers
            .map((header) =>
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Row(
                children: [
                  Image.asset(header['icon']!, width: 24),
                  const SizedBox(width: 5),
                  Text(
                    header['text']!,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: cl000000,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            ))
            .toList(),
      ),
    ),
  );
}


class PaginationCustomerDetailsWidget extends StatelessWidget {
  const PaginationCustomerDetailsWidget({super.key});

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
            provider.fetchCustomersDetailsAtPage(
              pageIndex,
              routeNumber: provider.selectedRouteNoForReport,
              regionQuery: provider.selectedCity,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
            );
          },
          onPreviousPage: () {
            provider.fetchCustomersDetailsAtPage(
              provider.customersCurrentPageIndex - 1,
              routeNumber: provider.selectedRouteNoForReport,
              regionQuery: provider.selectedCity,
              customerTypeQuery: provider.selectedCustomerTypeForReport,

              // queryText: provider.searchControllerforCustomerReport.text,
            );
          },
          onNextPage: (callType) {
            provider.fetchCustomersDetailsAtPage(
              provider.customersCurrentPageIndex + 1,
              routeNumber: provider.selectedRouteNoForReport,
              regionQuery: provider.selectedCity,
              customerTypeQuery: provider.selectedCustomerTypeForReport,
            );
          },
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
