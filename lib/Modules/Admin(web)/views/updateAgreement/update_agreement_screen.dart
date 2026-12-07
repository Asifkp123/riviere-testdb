import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/updateAgreement/update_agreements_listing_screen.dart';
import 'package:riviere/Widgets/firestore_pagination_widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/fontWeights.dart';

import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';

class UpdateAgreementScreen extends StatefulWidget {
  final String adminName;
  final String adminPhone;

  const UpdateAgreementScreen({
    super.key,
    required this.adminName,
    required this.adminPhone,
  });

  @override
  State<UpdateAgreementScreen> createState() => _UpdateAgreementScreenState();
}

class _UpdateAgreementScreenState extends State<UpdateAgreementScreen> {
  AdminFilterModel? appliedFilters;
  int currentPage = 1;
  int rowsPerPage = 50;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Provider.of<AdminProvider>(context, listen: false)
          .updatedCustomersPageSize = rowsPerPage;
    });
  }

  // ─── Helper: _hasActiveFilters ───
  bool _hasActiveFilters(AdminProvider adminPro) {
    return (appliedFilters != null && appliedFilters!.hasAnyFilter) ||
        (adminPro.selectedCityForUpdate.isNotEmpty &&
            adminPro.selectedCityForUpdate != 'All') ||
        (adminPro.selectedRouteNoForUpdate.isNotEmpty &&
            adminPro.selectedRouteNoForUpdate != 'Route') ||
        (adminPro.selectedCustomerTypeForUpdate.isNotEmpty &&
            adminPro.selectedCustomerTypeForUpdate != 'Customer Type');
  }

  // ─── Helper: _onRefresh ───
  void _onRefresh(AdminProvider adminPro) {
    setState(() {
      appliedFilters = null;
      currentPage = 1;
    });
    adminPro.updatedCustomersPageSize = rowsPerPage;
    adminPro.refreshUpdatedCustomerReport();
  }

  // ─── Helper: _performSearch ───
  void _performSearch(AdminProvider adminPro) {
    if (mounted) {
      setState(() {
        currentPage = 1;
      });
    }
    adminPro.updatedCustomersPageSize = rowsPerPage;
    adminPro.fetchInitialUpdatedCustomersReport(
      queryText: adminPro.searchUpdatedCustomerController.text,
      regionQuery: adminPro.selectedCityForUpdate != "All"
          ? adminPro.selectedCityForUpdate
          : null,
      routeNumber: adminPro.selectedRouteNoForUpdate != "Route"
          ? adminPro.selectedRouteNoForUpdate
          : null,
      customerTypeQuery:
          adminPro.selectedCustomerTypeForUpdate != "Customer Type"
              ? adminPro.selectedCustomerTypeForUpdate
              : null,
    );
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
        details.globalPosition.dx,
        details.globalPosition.dy - 180,
        0,
        0,
      ),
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
    ).then((selected) {
      if (selected != null && selected != rowsPerPage) {
        setState(() {
          rowsPerPage = selected;
          currentPage = 1;
        });
        final adminPro = Provider.of<AdminProvider>(context, listen: false);
        _performSearch(adminPro);
      }
    });
  }

  // ─── Helper: _onExportExcel ───
  void _onExportExcel(AdminProvider adminPro) {
    adminPro.downloadUpdateAgreementAsExcelApi(
      queryText: adminPro.searchUpdatedCustomerController.text,
      regionQuery: adminPro.selectedCityForUpdate != "All"
          ? adminPro.selectedCityForUpdate
          : null,
      routeNumber: adminPro.selectedRouteNoForUpdate != "Route"
          ? adminPro.selectedRouteNoForUpdate
          : null,
      customerTypeQuery: adminPro.selectedCustomerTypeForUpdate,
    );
  }

  // ─── Helper: _openFilterDialog ───
  Future<void> _openFilterDialog(
    BuildContext context,
    AdminProvider adminPro,
  ) async {
    final regionNames = adminPro.regionModelList
        .map((e) => e.regionName ?? '')
        .where((n) => n.trim().isNotEmpty)
        .toList();
    final regions = ['All', ...regionNames];

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          title: 'Filters',
          initialFilter: appliedFilters,
          showDate: false,
          showRegion: true,
          showRoute: true,
          showCustomerType: true,
          customerTypes: const [
            'Residence Customer',
            'Corporate customer',
            'Watch Man',
            'Shop',
          ],
          showLocation: false,
          showBuildingDetails: false,
          showStatus: false,
          showProduct: false,
          showStaffType: false,
          showStaff: false,
          showServiceDay: false,
          showFoc: false,
          showMFoc: false,
          showPetBottle: false,
          showPrice: false,
          showDsrBottles: false,
          regions: regions,
          routes: [
            'All',
            ...adminPro.getRoutesByRegion(
              context,
              adminPro.selectedCityForUpdate.isEmpty
                  ? 'All'
                  : adminPro.selectedCityForUpdate,
            ),
          ],
          onGetRoutesByRegion: (region) {
            return [
              'All',
              ...adminPro.getRoutesByRegion(context, region ?? 'All'),
            ];
          },
          onRegionChanged: (region) async {
            final sel = (region == null || region == 'All') ? 'All' : region;
            adminPro.setSelectedCityForUpdate(sel);
          },
          onRouteChange: (route) async {
            final sel = (route == null || route == 'All') ? 'Route' : route;
            adminPro.setSelectedRouteForUpdate(sel);
          },
        );
      },
    );

    if (result != null) {
      if (!mounted) return;
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
        currentPage = 1;
      });

      final selectedReg = (result.region != null && result.region != 'All')
          ? result.region!
          : 'All';
      final selectedRoute = (result.route != null && result.route != 'All')
          ? result.route!
          : 'Route';
      final selectedCustType = (result.customerType != null &&
              result.customerType != 'All' &&
              result.customerType!.isNotEmpty)
          ? result.customerType!
          : 'Customer Type';

      adminPro.setSelectedCityForUpdate(selectedReg);
      adminPro.setSelectedRouteForUpdate(selectedRoute);
      adminPro.setSelectedCustomerTypeForUpdate(selectedCustType);

      adminPro.updatedCustomersPageSize = rowsPerPage;
      adminPro.fetchInitialUpdatedCustomersReport(
        queryText: adminPro.searchUpdatedCustomerController.text,
        regionQuery: selectedReg == 'All' ? null : selectedReg,
        routeNumber: selectedRoute == 'Route' ? null : selectedRoute,
        customerTypeQuery:
            selectedCustType == 'Customer Type' ? null : selectedCustType,
      );
    }
  }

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
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: cl000000.withOpacity(0.06),
                      spreadRadius: 0,
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text_Widget(
                          text: "Update Agreement",
                          fontweight: FontWeight.w600,
                          fontSize: 20,
                        ),
                        const Spacer(),
                        CustomSearchFieldForReports(
                          controller:
                              adminPro.searchUpdatedCustomerController,
                          width: 250,
                          hintText: 'Search here',
                          onChanged: (_) {
                            _performSearch(adminPro);
                          },
                          onSubmitted: (_) {
                            _performSearch(adminPro);
                          },
                        ),
                        const SizedBox(width: 10),
                        ReportFilterButton(
                          onTap: () =>
                              _openFilterDialog(context, adminPro),
                          hasActiveFilters: _hasActiveFilters(adminPro),
                        ),
                        const SizedBox(width: 10),
                        ReportSearchButton(
                          onTap: () => _performSearch(adminPro),
                        ),
                        const SizedBox(width: 10),
                        ReportActionButton(
                          icon: Icons.refresh,
                          tooltip: 'Refresh',
                          onTap: () => _onRefresh(adminPro),
                        ),
                        const SizedBox(width: 10),
                        if (adminPro.isDownloadingUpdateAgreementExcel)
                          const SizedBox(
                            width: 35,
                            height: 35,
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        else
                          ReportActionButton(
                            icon: Icons.table_view_outlined,
                            tooltip: 'Export Excel',
                            onTap: () => _onExportExcel(adminPro),
                          ),
                        // const SizedBox(width: 10),
                        // PrimaryButton_Widget(
                        //   text: 'Update Agreement',
                        //   fontSize: 14,
                        //   fontweight: wt500,
                        //   height: 40,
                        //   onPressed: () {
                        //     adminPro.getAllProducts();
                        //     callNext(
                        //       const UpdateAgreementsListingScreen(),
                        //       context,
                        //     );
                        //   },
                        // ),
                      ],
                    ),
                    AdminAppliedFiltersWidget(
                        appliedFilters: appliedFilters),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              buildTableHeader(),
              const SizedBox(height: 16),
              Expanded(
                child: buildList(context, adminPro),
              ),
              const SizedBox(height: 16),
              Builder(
                builder: (context) {
                  final totalCount = adminPro.updatedCustomersDocCount;
                  final totalPages =
                      totalCount == 0 ? 1 : (totalCount / rowsPerPage).ceil();
                  final currentPg = currentPage.clamp(1, totalPages);

                  return ReportPaginationWidget(
                    currentPage: currentPg,
                    totalPages: totalPages,
                    rowsPerPage: rowsPerPage,
                    onPageChanged: (page) {
                      setState(() {
                        currentPage = page;
                      });
                      adminPro.updatedCustomersPageSize = rowsPerPage;
                      adminPro.fetchUpdatedCustomersDetailsAtPage(
                        page - 1,
                        routeNumber: adminPro.selectedRouteNoForUpdate,
                        regionQuery: adminPro.selectedCityForUpdate,
                        customerTypeQuery:
                            adminPro.selectedCustomerTypeForUpdate,
                        queryText:
                            adminPro.searchUpdatedCustomerController.text,
                      );
                    },
                    onRowsPerPageTap: (details) {
                      _showRowsPerPageMenu(context, details);
                    },
                  );
                },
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
