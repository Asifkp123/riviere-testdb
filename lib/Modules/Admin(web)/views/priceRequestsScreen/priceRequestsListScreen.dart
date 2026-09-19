import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';

class PriceRequestListScreen extends StatefulWidget {
  const PriceRequestListScreen({super.key});

  @override
  State<PriceRequestListScreen> createState() => _PriceRequestListScreenState();
}

class _PriceRequestListScreenState extends State<PriceRequestListScreen> {
  final List<String> statuses = ['Pending', 'Approved', 'Rejected'];
  final TextEditingController searchController = TextEditingController();
  AdminFilterModel? appliedFilters;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // ─── Helper: _hasActiveFilters ───
  bool _hasActiveFilters(
    AdminWebProvider adWeb,
    AdminProvider adminPro,
    CustomerCareWebMainProvider custCare,
  ) {
    return (appliedFilters != null && appliedFilters!.hasAnyFilter) ||
        (adWeb.selectedCityRegion.isNotEmpty &&
            adWeb.selectedCityRegion != 'All') ||
        (adWeb.routeController.text.isNotEmpty &&
            adWeb.routeController.text != 'All') ||
        (custCare.selectedProductName.value != null &&
            custCare.selectedProductName.value!.productName.isNotEmpty &&
            custCare.selectedProductName.value!.productName != 'All');
  }

  // ─── Helper: _onRefresh ───
  void _onRefresh(
    AdminWebProvider adWeb,
    AdminProvider adminPro,
    CustomerCareWebMainProvider custCare,
  ) {
    setState(() {
      appliedFilters = null;
    });
    searchController.clear();
    adWeb.setSelectedCity('');
    adWeb.setSelectedRoute('');
    adWeb.routeController.clear();
    custCare.selectedProductName.value = null;
  }

  // ─── Helper: _performSearch ───
  void _performSearch() {
    // Search handler
  }

  // ─── Helper: _openFilterDialog ───
  Future<void> _openFilterDialog(
    BuildContext context,
    AdminWebProvider adWeb,
    AdminProvider adminPro,
    CustomerCareWebMainProvider custCare,
  ) async {
    if (adminPro.allRegionsList.isEmpty) {
      await adminPro.fetchAllRegions();
    }
    if (adminPro.regionsList.isEmpty) {
      await adminPro.fetchRegions();
    }
    if (custCare.allProductNames.isEmpty) {
      await custCare.getAllProducts('', '');
    }
    if (adminPro.routeDetailsList.isEmpty &&
        adminPro.adminViewRoutesList.isEmpty) {
      await adminPro.getRouteDetails();
    }

    if (!mounted) return;

    final regions = [
      'All',
      ...{
        ...adminPro.allRegionsList.map((e) => e.regionName),
        ...adminPro.regionsList.map((e) => e.regionName),
      }.where((e) => e.isNotEmpty && e != 'All'),
    ];

    final products = [
      'All',
      ...custCare.allProductNames
          .map((e) => e.productName)
          .where((e) => e.isNotEmpty && e != 'All')
          .toSet(),
    ];

    final currentProduct = custCare.selectedProductName.value?.productName;

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          title: 'Filters',
          initialFilter: appliedFilters ??
              AdminFilterModel(
                region: (adWeb.selectedCityRegion.isEmpty ||
                        adWeb.selectedCityRegion == 'All')
                    ? null
                    : adWeb.selectedCityRegion,
                route: (adWeb.routeController.text.isEmpty ||
                        adWeb.routeController.text == 'All')
                    ? null
                    : adWeb.routeController.text,
                product: (currentProduct == null ||
                        currentProduct.isEmpty ||
                        currentProduct == 'All')
                    ? null
                    : currentProduct,
              ),
          showDate: false,
          showRegion: true,
          showRoute: true,
          showLocation: false,
          showBuildingDetails: false,
          showCustomerType: false,
          showStatus: false,
          showProduct: true,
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
              adWeb.selectedCityRegion.isEmpty
                  ? 'All'
                  : adWeb.selectedCityRegion,
            ),
          ],
          products: products,
          onGetRoutesByRegion: (region) {
            final sel = (region == null || region == 'All') ? 'All' : region;
            return [
              'All',
              ...adminPro.getRoutesByRegion(context, sel),
            ];
          },
          onRegionChanged: (region) {
            final sel = (region == null || region == 'All') ? 'All' : region;
            adWeb.setSelectedCity(sel == 'All' ? '' : sel);
          },
          onRouteChange: (route) {
            final sel = (route == null || route == 'All') ? '' : route;
            adWeb.setSelectedRoute(sel);
            adWeb.routeController.text = sel;
          },
        );
      },
    );

    if (result != null) {
      if (!mounted) return;
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });

      final selectedReg = (result.region != null && result.region != 'All')
          ? result.region!
          : '';
      final selectedRoute = (result.route != null && result.route != 'All')
          ? result.route!
          : '';
      final selectedProd = (result.product != null && result.product != 'All')
          ? result.product!
          : '';

      adWeb.setSelectedCity(selectedReg);
      adWeb.setSelectedRoute(selectedRoute);
      adWeb.routeController.text = selectedRoute;

      if (selectedProd.isNotEmpty && selectedProd != 'All') {
        final match = custCare.allProductNames.where(
          (e) => e.productName == selectedProd,
        );
        custCare.selectedProductName.value = match.isNotEmpty ? match.first : null;
      } else {
        custCare.selectedProductName.value = null;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final adminController = Provider.of<AdminWebProvider>(context);
    final dateProvider = Provider.of<AdminProvider>(context);
    final custCare = Provider.of<CustomerCareWebMainProvider>(context);

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                      text: 'Price Requests',
                      fontSize: 20,
                      fontweight: FontWeight.w600,
                      color: black1111,
                    ),
                    const Spacer(),
                    CustomSearchFieldForReports(
                      controller: searchController,
                      width: 250,
                      hintText: 'Search here',
                      onChanged: (_) => _performSearch(),
                      onSubmitted: (_) => _performSearch(),
                    ),
                    const SizedBox(width: 10),
                    ReportFilterButton(
                      onTap: () => _openFilterDialog(
                        context,
                        adminController,
                        dateProvider,
                        custCare,
                      ),
                      hasActiveFilters: _hasActiveFilters(
                        adminController,
                        dateProvider,
                        custCare,
                      ),
                    ),
                    const SizedBox(width: 10),
                    ReportSearchButton(
                      onTap: _performSearch,
                    ),
                    const SizedBox(width: 10),
                    ReportActionButton(
                      icon: Icons.refresh,
                      tooltip: 'Refresh',
                      onTap: () => _onRefresh(
                        adminController,
                        dateProvider,
                        custCare,
                      ),
                    ),
                  ],
                ),
                AdminAppliedFiltersWidget(appliedFilters: appliedFilters),
              ],
            ),
          ),
          sizedBoxHT20,

          // Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Consumer<AdminProvider>(
              builder: (context, adminPro, child) {
                final selectedStatus = adminPro.selectedPriceRequestStatus;
                return Row(
                  children: statuses.map((status) {
                    bool isSelected = selectedStatus == status;
                    return GestureDetector(
                      onTap: () {
                        adminPro.setSelectedPriceRequestStatus(status);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 15),
                        height: 41,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: isSelected ? blue3F9D : whiteF3F3,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: isSelected ? blue3F9D : Colors.transparent,
                            width: 1,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x1A000000),
                              offset: Offset(0, 4),
                              blurRadius: 10,
                              spreadRadius: -2,
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            status,
                            style: TextStyle(
                              color: isSelected ? whiteFFFF : black0000,
                              fontWeight: FontWeight.w400,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
          sizedBoxHT20,

          // List Body
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                // border: Border.all(color: greyEBEB),
              ),
              child: Consumer<AdminProvider>(
                builder: (context, adminPro, child) {
                  final selectedStatus = adminPro.selectedPriceRequestStatus;
                  return ListView.separated(
                    itemCount: 5, // Placeholder count
                    separatorBuilder: (context, index){
                      return sizedBoxHT15;
                    },
                    itemBuilder: (context, index) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 12),
                        decoration: BoxDecoration(
                          color: clFFFFFF,
                          // boxShadow: [
                          //   BoxShadow(
                          //     color: cl000000.withOpacity(0.02),
                          //     offset: const Offset(0, 2),
                          //     blurRadius: 5,
                          //     spreadRadius: 12,
                          //   )
                          // ],
                          border: Border.all(color: greyEBEB),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Image.asset('assets/web/icons/personWithCircle.png',
                                    width: MediaQuery.of(context).size.width / 67.36),
                                sizedBoxWT10,
                                 Text('Francis',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),
                              ],
                            ),
                            sizedBoxHT5,
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text('ID: CT3435453423434',
                                  style: GoogleFonts.poppins(
                                      textStyle: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: black0000))),
                            ),

                            sizedBoxHT5,
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text('Phone: 574636220',
                                  style: GoogleFonts.poppins(
                                      textStyle: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: black0000))),
                            ),
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Building Name: Test Building Name',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),

                                Text('Building Number: 123456',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),
                              ],
                            ),
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text('Floor: 001',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),
                                sizedBoxWT10,
                                Text('Room: 122',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),
                              ],
                            ),
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Added Staff: SalesMan',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),

                                Text('Added Date: 12,11,2024',
                                    style: GoogleFonts.poppins(
                                        textStyle: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: black0000))),
                              ],
                            ),

                            sizedBoxHT5,
                            // const Divider(color: greyEBEB),
                            sizedBoxHT5,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Text('Product Name',
                                      style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: black0000))),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text('Qty',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: black0000))),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Text('Price',
                                      textAlign: TextAlign.right,
                                      style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: black0000))),
                                ),
                              ],
                            ),
                            sizedBoxHT5,
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 2, // Dummy count
                              itemBuilder: (context, productIndex) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        flex: 3,
                                        child: Text('5 Gallon Water Bottle',
                                            style: GoogleFonts.poppins(
                                                textStyle: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                    color: grey5454))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Text('${productIndex + 1}',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.poppins(
                                                textStyle: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                    color: grey5454))),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: selectedStatus == 'Pending'
                                            ? Container(
                                                height: 30,
                                                padding: const EdgeInsets.only(left: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                  border: Border.all(color: greyB2B2,width: 1)
                                                ),
                                                child: TextFormField(
                                                  initialValue: '10.00',
                                                  keyboardType: TextInputType.number,
                                                  textAlign: TextAlign.right,
                                                  style: GoogleFonts.poppins(
                                                      textStyle: const TextStyle(
                                                          fontSize: 13,
                                                          fontWeight: FontWeight.w500,
                                                          color: grey5454)),
                                                  decoration: const InputDecoration(
                                                    contentPadding: EdgeInsets.only(bottom: 12),
                                                    border: UnderlineInputBorder(
                                                        borderSide: BorderSide.none),
                                                    enabledBorder: UnderlineInputBorder(
                                                        borderSide: BorderSide.none),
                                                    focusedBorder: UnderlineInputBorder(
                                                        borderSide: BorderSide.none),
                                                  ),
                                                ),
                                              )
                                            : Text('10.00',
                                                textAlign: TextAlign.right,
                                                style: GoogleFonts.poppins(
                                                    textStyle: const TextStyle(
                                                        fontSize: 13,
                                                        fontWeight: FontWeight.w500,
                                                        color: grey5454))),
                                      ),

                                    ],
                                  ),
                                );
                              },
                            ),
                            if (selectedStatus == 'Pending') ...[
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {},
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        border: Border.all(color: Colors.red),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        'Reject',
                                        style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                            color: Colors.red,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT10,
                                  InkWell(
                                    onTap: () {},
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: green34C7,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        'Approve',
                                        style: GoogleFonts.poppins(
                                          textStyle: const TextStyle(
                                            color: whiteFFFF,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),


                      );
                    },
                  );
                },
              ),
            ),
          ),
          sizedBoxHT20,
        ],
      ),
    );
  }
}
