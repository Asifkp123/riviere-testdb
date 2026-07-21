import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/updateAgreement/update_agreements_listing_screen.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/fontWeights.dart';
import '../../models/adminModels.dart';
import '../../widgets/custom_dropdown_widget.dart';

class UpdateAgreementScreen extends StatelessWidget {
  final String adminName;
  final String adminPhone;

  const UpdateAgreementScreen(
      {super.key, required this.adminName, required this.adminPhone});

  @override
  Widget build(BuildContext context) {
    return Container(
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
        builder: (context, adminPro, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHeader(context, adminPro),
              const SizedBox(height: 16),
              buildFiltersRow(context),
              const SizedBox(height: 16),
              buildTableHeader(),
              const SizedBox(height: 16),
              Expanded(
                child: buildList(context, adminPro),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.bottomCenter,
                child: Consumer<AdminProvider>(builder: (context, va, child) {
                  return Padding(
                      padding: const EdgeInsets.all(16),
                      child: va.isLoadingUpdatedCustomers
                          ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: blue0DED,
                        ),
                      )
                          : const PaginationUpdatedCustomerWidget());
                }),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget buildList(BuildContext context, AdminProvider dbProvider) {
    if (dbProvider.isLoadingUpdatedCustomers) {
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

    if (dbProvider.updatedCustomersReportList.isEmpty) {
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
      itemCount: dbProvider.updatedCustomersReportList.length,
      itemBuilder: (context, index) {
        final customer = dbProvider.updatedCustomersReportList[index];
        return Padding(
          padding: const EdgeInsets.all(16),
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
                          Image.asset(
                            'assets/web/icons/personWithCircle.png',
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
                                'assets/web/icons/mage_building-b.png',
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
                          Expanded(
                            child: Text(
                              "${customer.customerPhone} | ${customer.location} | ${customer.customerPrice.toStringAsFixed(2)} AED",
                              style: GoogleFonts.poppins(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            "Updated By: ${customer.salesman} | ${DateFormat('dd-MM-yyyy hh:mm a').format(customer.addedDate ?? DateTime.now())}",
                            style: GoogleFonts.poppins(fontSize: 12, color: blue3F9D, fontWeight: FontWeight.w500),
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
                Column(
                  children: [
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

  Widget buildHeader(BuildContext context, AdminProvider adminPro) {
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
          const Text_Widget(
            text: "Update Agreement",
            fontweight: FontWeight.w500,
            fontSize: 22,
          ),
          const Spacer(),
          CustomSearchField(
              controller: adminPro.searchUpdatedCustomerController,
              hintText: 'Search here'),
          const SizedBox(width: 15),
          SearchButton(onTap: () {
            adminPro.fetchInitialUpdatedCustomersReport(
              queryText: adminPro.searchUpdatedCustomerController.text,
              regionQuery:
              adminPro.selectedCityForUpdate != "All" ? adminPro
                  .selectedCityForUpdate : null,
              routeNumber: adminPro.selectedRouteNoForUpdate != "Route"
                  ? adminPro.selectedRouteNoForUpdate
                  : null,
              customerTypeQuery:
              adminPro.selectedCustomerTypeForUpdate != "Customer Type"
                  ? adminPro.selectedCustomerTypeForUpdate
                  : null,
            );
          }),
          SizedBox(width: 20,),
          InkWell(
            onTap: () {
              adminPro.getAllProducts();
              callNext(UpdateAgreementsListingScreen(), context);
            },

            child: Container(
              // height: 40,
              // width: 100,
              padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
              decoration: BoxDecoration(
                color: blue3F9D,
                borderRadius: BorderRadius.circular(10),
              ),
              child:
                Center(child: Text('Update Agreement',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(fontSize: 14,fontWeight: FontWeight.w500,color: clFFFFFF

                ),))
            ),
          ),

          ],
      ),
    );
  }
}

Widget buildFiltersRow(BuildContext context) {
  return Consumer<AdminProvider>(
    builder: (context, dbProvider, child) {
      List<RegionModel> regions = [
        ...dbProvider.regionModelList.map((r) =>
            RegionModel(r.regionId,
                r.regionName,
                dbProvider.selectedCityForUpdate == r.regionName)),
      ];

      return Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: cl000000.withOpacity(0.10),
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
            // ...regions.map((region) {
            //   final isSelected = dbProvider.selectedCityForUpdate ==
            //       region.regionName;
            //   return ChoiceChip(
            //     showCheckmark: false,
            //     padding: const EdgeInsets.all(11),
            //     label: Row(
            //       mainAxisSize: MainAxisSize.min,
            //       children: [
            //         Text(
            //           region.regionName,
            //           style: GoogleFonts.poppins(
            //             fontSize: 14,
            //             color: isSelected
            //                 ? clFFFFFF
            //                 : (region.regionName == "All"
            //                 ? black1111
            //                 : grey5454),
            //           ),
            //         ),
            //       ],
            //     ),
            //     selected: isSelected,
            //     onSelected: (_) async {
            //       dbProvider.setSelectedCityForUpdate(region.regionName);
            //       await dbProvider.fetchInitialUpdatedCustomersReport(
            //         regionQuery:
            //         region.regionName == "All" ? null : region.regionName,
            //         routeNumber:
            //         dbProvider.selectedRouteNoForUpdate != "Route"
            //             ? dbProvider.selectedRouteNoForUpdate
            //             : null,
            //         queryText: dbProvider.searchUpdatedCustomerController.text,
            //         customerTypeQuery:
            //         dbProvider.selectedCustomerTypeForUpdate != "Customer Type"
            //             ? dbProvider.selectedCustomerTypeForUpdate
            //             : null,
            //       );
            //     },
            //     selectedColor: const Color(0xff2C3F9D),
            //     backgroundColor: clFFFFFF,
            //     elevation: 4,
            //     shadowColor: const Color(0xff0C0C0D).withOpacity(0.15),
            //     shape: RoundedRectangleBorder(
            //       borderRadius: BorderRadius.circular(30),
            //       side: BorderSide(
            //         width: 1,
            //         color: isSelected ? const Color(0xff2C3F9D) : grey9B9B,
            //       ),
            //     ),
            //   );
            // }).toList(),
            SizedBox(
              width: 250,
              height: 45,
              child: CustomDropdownWidget(
                title: '',
                height: 45,
                showTitle: false,
                borderColor: grey9B9B,
                borderRadius: 30,
                width: 250,
                label: 'Select Region',
                textColor: grey5454,
                fontSize: 12,
                fontWeight: wt400,
                selectedValue:
                dbProvider.selectedCityForUpdate,
                onChanged: (val) async {
                  dbProvider.setSelectedCityForUpdate(val!);
                        await dbProvider.fetchInitialUpdatedCustomersReport(
                          regionQuery:
                         val == "All" ? null : val,
                          routeNumber:
                          dbProvider.selectedRouteNoForUpdate != "Route"
                              ? dbProvider.selectedRouteNoForUpdate
                              : null,
                          queryText: dbProvider.searchUpdatedCustomerController.text,
                          customerTypeQuery:
                          dbProvider.selectedCustomerTypeForUpdate != "Customer Type"
                              ? dbProvider.selectedCustomerTypeForUpdate
                              : null,
                        );
                },
                items:regions
                    .map((e) => e.regionName ?? '')
                    .toList(),
                showShadow: true,
              ),
            ),
            CustomDropdownButton(
              height: 45,
              width: 185,
              key: ValueKey(dbProvider.selectedCityForUpdate),
              onChanged: (v) =>
                  dbProvider.setSelectedRouteForUpdate(v ?? 'Route'),
              hintText: "Route",
              options: dbProvider.getRoutesByRegion(
                context,
                dbProvider.selectedCityForUpdate,
              ),
              onSelected: (String? selection) async {
                if (selection != null) {
                  dbProvider.setSelectedRouteForUpdate(selection);
                  await dbProvider.fetchInitialUpdatedCustomersReport(
                    queryText: dbProvider.searchUpdatedCustomerController.text,
                    regionQuery: dbProvider.selectedCityForUpdate != "All"
                        ? dbProvider.selectedCityForUpdate
                        : null,
                    routeNumber: selection != "Route" ? selection : null,
                    customerTypeQuery:
                    dbProvider.selectedCustomerTypeForUpdate != "Customer Type"
                        ? dbProvider.selectedCustomerTypeForUpdate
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
              initialValue: dbProvider.selectedCustomerTypeForUpdate,
              hintText: "Customer Type",
              width: 185,
              height: 45,
              onSelected: (String? selection) async {
                if (selection != null) {
                  dbProvider
                      .setSelectedCustomerTypeForUpdate(selection);
                  await dbProvider.fetchInitialUpdatedCustomersReport(
                    queryText: dbProvider.searchUpdatedCustomerController.text,
                    regionQuery: dbProvider.selectedCityForUpdate != "All"
                        ? dbProvider.selectedCityForUpdate
                        : null,
                    routeNumber:
                    dbProvider.selectedRouteNoForUpdate != "Route"
                        ? dbProvider.selectedRouteNoForUpdate
                        : null,
                    customerTypeQuery:
                    selection != "Customer Type" ? selection : null,
                  );
                }
              },
            ),
            RefreshButton(onTap: dbProvider.refreshUpdatedCustomerReport),
            Consumer<AdminProvider>(
                builder: (context,adminPro,child) {
                  if(adminPro.isDownloadingUpdateAgreementExcel){
                    return const SizedBox(
                      width: 50,
                      height: 50,
                      child:Padding(
                        padding: EdgeInsets.all(10.0),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }
                  return SizedBox(
                    width: 50,
                    height: 50,
                    child:ExcelDownloadButton(
                        onTap:()=> adminPro
                            .downloadUpdateAgreementAsExcelApi(
                          queryText: dbProvider.searchUpdatedCustomerController.text,
                          regionQuery: dbProvider.selectedCityForUpdate != "All"
                              ? dbProvider.selectedCityForUpdate
                              : null,
                          routeNumber:
                          dbProvider.selectedRouteNoForUpdate != "Route"
                              ? dbProvider.selectedRouteNoForUpdate
                              : null,
                          customerTypeQuery:dbProvider.selectedCustomerTypeForUpdate,
                        )),
                  );
                }
            ),
          ],
        ),
      );
    },
  );
}

Widget buildTableHeader() {
  final headers = [
    {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Customer'},
    {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
    {'icon': 'assets/icons/call.png', 'text': 'Phone'},
    {'icon': 'assets/web/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
    {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
    {'icon': 'assets/images/bed.png', 'text': 'Room'},
    {'icon': 'assets/images/location.png', 'text': 'Region'},
    {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
    {'icon': 'assets/web/icons/mage_building-b.png', 'text': 'Building No'},
    {'icon': 'assets/web/icons/customer id.png', 'text': 'Customer ID'},
    {'icon': 'assets/web/icons/price.png', 'text': 'Price'},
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

class PaginationUpdatedCustomerWidget extends StatelessWidget {
  const PaginationUpdatedCustomerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        return FirestorePaginationWidget(
          totalDocCount: provider.updatedCustomersDocCount,
          pageSize: provider.updatedCustomersPageSize,
          currentPageIndex: provider.updatedCustomersCurrentPageIndex,
          isLoading: provider.isLoadingUpdatedCustomers,
          callType: '',
          onPageSelected: (pageIndex, callType) {
            provider.fetchUpdatedCustomersDetailsAtPage(
              pageIndex,
              routeNumber: provider.selectedRouteNoForUpdate,
              regionQuery: provider.selectedCityForUpdate,
              customerTypeQuery: provider.selectedCustomerTypeForUpdate,
            );
          },
          onPreviousPage: () {
            provider.fetchUpdatedCustomersDetailsAtPage(
              provider.updatedCustomersCurrentPageIndex - 1,
              routeNumber: provider.selectedRouteNoForUpdate,
              regionQuery: provider.selectedCityForUpdate,
              customerTypeQuery: provider.selectedCustomerTypeForUpdate,
            );
          },
          onNextPage: (callType) {
            provider.fetchUpdatedCustomersDetailsAtPage(
              provider.updatedCustomersCurrentPageIndex + 1,
              routeNumber: provider.selectedRouteNoForUpdate,
              regionQuery: provider.selectedCityForUpdate,
              customerTypeQuery: provider.selectedCustomerTypeForUpdate,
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
